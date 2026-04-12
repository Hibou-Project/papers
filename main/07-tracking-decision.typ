#import "@preview/lilaq:0.6.0" as lq
#import "@preview/suiji:0.5.1"
#pagebreak()


#show table.cell.where(y: 0): strong
#set table(
  stroke: 0.1em,
  gutter: 0em,
  fill: (x, y) => if x == 0 or y == 0 { white },
  inset: (right: 1.5em),
)

#show table.cell: it => {
  if it.x < 2 and it.y == 0 {
    strong(it)
  } else if it.body == [] {
    // Replace empty cells with 'N/A'
    pad(..it.inset)[_N/A_]
  } else {
    it
  }
}


= Tracking & Decision making

== Audio data input

The first step of the audio analysis is to have our AI model infer on the data. For this purpose, we use a rolling
window of 0.5 seconds, which is the same as the window used for training the model. The inference result, confidence
score, timestamp, audio data, and channel, are pushed to a strategy class. The strategy class is responsible for
determining the angle of arrival (AoA) of the sound source. It may also apply smoothing techniques and filtering on the
input data before outputting the final AoA estimation. The strategy class can be implemented in various ways. It is
important to note that all the implemented strategies focus on providing at most one source, which can introduce noise
and inaccuracy in the angle estimation when multiple sources are present. The strategies and methods implemented are the
following:

#box()[

  *Power:* \
  The first implementation to determine the angle of arrival was the use of the sound level of the different channels.
  The audio buffer is divided into 50 equal time slices, and for each slice the RMS (root mean square) energy is
  computed per microphone. These RMS values are normalized to sum to 1, then used to compute a weighted vector sum over
  the known 2D orientations of the microphones. The angle of that resultant vector gives the estimated AoA for the
  slice. All 50 per-slice angles and their magnitudes are then aggregated using a weighted circular mean as the final
  measured angle. \
]

#box()[

  *GCC-PHAT:* \
  The Generalized Cross-Correlation with Phase Transform (GCC-PHAT) strategy estimates the angle of arrival by computing
  the Time Difference of Arrival (TDOA) between microphone pairs using cross-correlation in the frequency domain. Each
  microphone signal is cross-correlated with a reference microphone signal (mic 0), with phase transform (PHAT)
  whitening applied to sharpen the peak and improve robustness to reverberation. The TDOA for each pair is identified as
  the lag at the peak of the GCC-PHAT function. \
]

#box()[

  *TDOA:* \
  The TDOA strategy converts the time delay between a pair of microphones into a physical angle. Using the standard
  far-field model, the angle θ is derived from sin(θ) = (c · τ) / d, where c is the speed of sound (343 m/s), τ is the
  measured time delay in seconds, and d is the spacing between microphones. The result is clipped to the valid arcsin
  domain before conversion to degrees. This implementation uses pyroomacoustics' tdoa function with PHAT weighting and
  only considers the first two microphones, treating mic 0 as the reference. \
]

#box()[

  *MUSIC:* \
  The Multiple Signal Classification (MUSIC) strategy uses the NormMUSIC algorithm from pyroomacoustics to estimate the
  AoA. The audio signals from all microphones are transformed into the frequency domain via STFT. A windowed subset of
  frames around the central frame is passed to the NormMUSIC algorithm, which performs eigen decomposition of the
  spatial covariance matrix to separate the signal subspace from the noise subspace. The number of sources searched is
  determined dynamically by the count of microphones reporting a positive drone inference. \
]

#box()[

  *Wrapped Alpha-Beta Filter:* \
  The alpha-beta filter is a lightweight, Kalman-inspired tracker for the measured angle. It maintains a state
  consisting of an estimated angle and an estimated angular velocity. At each step it predicts the next angle using the
  velocity, then corrects both the angle and velocity using the residual between the prediction and the new measurement.
  Angular wrap-around is handled by computing differences modulo 360° and keeping the result in the [−180°, 180°] range.
  Tunable parameters alpha (measurement trust, set to 0.65) and beta (velocity correction gain, set to 0.25) control the
  trade-off between responsiveness and smoothness. \
]

#box()[

  *Unscented Wrapped Kalman Filter:* \
  The UKF strategy replaces the alpha-beta filter with a more principled Bayesian estimator. The state is a scalar angle
  (in degrees), and both the process model (constant bearing, random walk) and the observation model are applied via the
  Merwe scaled sigma-point transform to correctly propagate uncertainty through the circular geometry. All mean
  computations use circular averaging via arctan2, and all differences are wrapped to [−180°, 180°] to avoid
  discontinuities. The Joseph-form covariance update is used for numerical stability, with an eigen value clamp as a
  fallback. Process noise q_angle (2°) and measurement noise r_angle (20°) are the primary tuning parameters. The
  per-call weighted circular mean of the 50-slice power estimates is fed as the measurement. \
]

#box()[

  *Particle Filter:* \
  The particle filter strategy replaces the UKF with a Monte Carlo estimator using 500 particles. Each particle
  represents a hypothesis for the current bearing. At each step, a random walk process noise (std = 2°) is applied to
  all particles during the prediction step. The update step weights each particle by a Gaussian likelihood computed from
  its wrapped angular distance to the new measurement, then performs systematic resampling to concentrate particles near
  the most probable bearing. The final estimate is the circular mean of the resampled particle set. The circular
  standard deviation of the 50-slice power measurements is used dynamically as the measurement noise standard deviation,
  allowing the filter to automatically trust measurements less when the power spread across microphones is ambiguous. \
]

#box()[

  *SRP-PHAT with Ambiguity Resolution:* \
  The Steered Response Power with Phase Transform (SRP-PHAT) strategy uses pyroomacoustics' SRP beamformer to scan a
  grid of candidate directions and select the one maximising the steered response power. The microphone signals are
  first transformed via STFT, and frequency bins 20–70 are passed to the source location method of SRP. Since SRP can
  suffer from front-back ambiguity in certain array geometries, a post-processing step resolves the ambiguity by
  comparing the two candidate angles (the raw estimate and its 180° mirror) against the orientation of the microphone
  with the highest RMS energy: the candidate closest to that microphone's facing direction is selected. The resolved
  angle is then appended to a history buffer and the final output is the circular mean over the full history, providing
  progressive smoothing as more frames are accumulated. \
]

=== A quick comparison

To see how the localisation algorithms perform, we recorded data in a real environment, with a drone flying around the
microphones. Multiple types of drones were used, with different scenarios. The three first are a stationary drone in
front of a given parabola. Two other scenarios are a drone flying from left to right (tracé0) and right to left (tracé1)
of microphone array. The microphone 0 is the reference (0°) on the left, the microphone 2 is on the right (60°), and the
microphone 1 is in the middle (30°). The environment was not noisy, it was done on the school grounds in the
afternoon-evening, with no other main sources of sound than the drone.

#box()[

  Here are graphs showing the results of the different algorithms for the different scenarios.

  #show table.cell: strong
  #table(
    columns: (0.1fr, 0.4fr),
    align: left,
    stroke: 0.2pt,
    [#line(start: (0% + 0pt, 0% + 4pt), length: 100%, stroke: 2pt + blue)], [Alpha/Beta Filter],
    [#line(start: (0% + 0pt, 0% + 4pt), length: 100%, stroke: 2pt + yellow)], [Power],
    [#line(start: (0% + 0pt, 0% + 4pt), length: 100%, stroke: 2pt + red)], [Particle Filter],
    [#line(start: (0% + 0pt, 0% + 4pt), length: 100%, stroke: 2pt + gray)], [Wrapped Unscented Kalman Filter],
  )

  #columns(2, gutter: 20pt)[

    #align(center)[
      #let (stronger_x, stronger_y) = lq.load-txt(read("../resources/csv/mics/left/stronger.left.csv"))

      #let (power_x, power_y) = lq.load-txt(read("../resources/csv/mics/left/power.left.csv"))
      #let (temanu_x, temanu_y) = lq.load-txt(read("../resources/csv/mics/left/temanu.left.csv"))
      #let (uwkf_x, uwkf_y) = lq.load-txt(read("../resources/csv/mics/left/uwkf.left.csv"))

      #lq.diagram(
        title: "Test data: left",
        ylabel: "Angle (°)",
        xlabel: "Normalized time " + $[0 -> 1]$,
        // legend: (position: center, dy: -100%),
        lq.plot(stronger_x, stronger_y, mark: none),
        lq.plot(power_x, power_y, mark: none),
        lq.plot(temanu_x, temanu_y, mark: none),
        lq.plot(uwkf_x, uwkf_y, mark: none),
      )
    ]

    #pad(top: 1em)[]

    #align(center)[
      #let (stronger_x, stronger_y) = lq.load-txt(read("../resources/csv/mics/right/stronger.right.csv"))

      #let (power_x, power_y) = lq.load-txt(read("../resources/csv/mics/right/power.right.csv"))
      #let (temanu_x, temanu_y) = lq.load-txt(read("../resources/csv/mics/right/temanu.right.csv"))
      #let (uwkf_x, uwkf_y) = lq.load-txt(read("../resources/csv/mics/right/uwkf.right.csv"))

      #lq.diagram(
        title: "Test data: right",
        ylabel: "Angle (°)",
        xlabel: "Normalized time " + $[0 -> 1]$,
        lq.plot(stronger_x, stronger_y, mark: none),
        lq.plot(power_x, power_y, mark: none),
        lq.plot(temanu_x, temanu_y, mark: none),
        lq.plot(uwkf_x, uwkf_y, mark: none),
      )
    ]

    #colbreak()

    #align(center)[
      #align(center)[
        #let (stronger_x, stronger_y) = lq.load-txt(read("../resources/csv/mics/mid/stronger.mid.csv"))

        #let (power_x, power_y) = lq.load-txt(read("../resources/csv/mics/mid/power.mid.csv"))
        #let (temanu_x, temanu_y) = lq.load-txt(read("../resources/csv/mics/mid/temanu.mid.csv"))
        #let (uwkf_x, uwkf_y) = lq.load-txt(read("../resources/csv/mics/mid/uwkf.mid.csv"))

        #lq.diagram(
          title: "Test data: mid",
          ylabel: "Angle (°)",
          xlabel: "Normalized time " + $[0 -> 1]$,
          lq.plot(stronger_x, stronger_y, mark: none),
          lq.plot(power_x, power_y, mark: none),
          lq.plot(temanu_x, temanu_y, mark: none),
          lq.plot(uwkf_x, uwkf_y, mark: none),
        )
      ]
    ]

    #pad(top: 1em)[]

    #align(center)[
      #align(center)[
        #align(center)[
          #let (stronger_x, stronger_y) = lq.load-txt(read("../resources/csv/mics/drawing_0/stronger.draw0.csv"))

          #let (power_x, power_y) = lq.load-txt(read("../resources/csv/mics/drawing_0/power.draw0.csv"))
          #let (temanu_x, temanu_y) = lq.load-txt(read("../resources/csv/mics/drawing_0/temanu.draw0.csv"))
          #let (uwkf_x, uwkf_y) = lq.load-txt(read("../resources/csv/mics/drawing_0/uwkf.draw0.csv"))

          #lq.diagram(
            title: "Test data: Draw 0",
            ylabel: "Angle (°)",
            xlabel: "Normalized time " + $[0 -> 1]$,
            lq.plot(stronger_x, stronger_y, mark: none),
            lq.plot(power_x, power_y, mark: none),
            lq.plot(temanu_x, temanu_y, mark: none),
            lq.plot(uwkf_x, uwkf_y, mark: none),
          )
        ]
      ]
    ]
  ]

  #align(center)[
    #align(center)[
      #align(center)[
        #align(center)[
          #let (stronger_x, stronger_y) = lq.load-txt(read("../resources/csv/mics/drawing_1/stronger.draw1.csv"))

          #let (power_x, power_y) = lq.load-txt(read("../resources/csv/mics/drawing_1/power.draw1.csv"))
          #let (temanu_x, temanu_y) = lq.load-txt(read("../resources/csv/mics/drawing_1/temanu.draw1.csv"))
          #let (uwkf_x, uwkf_y) = lq.load-txt(read("../resources/csv/mics/drawing_1/uwkf.draw1.csv"))

          #lq.diagram(
            title: "Test data: Draw 1",
            ylabel: "Angle (°)",
            xlabel: "Normalized time " + $[0 -> 1]$,
            width: 100%,
            lq.plot(stronger_x, stronger_y, mark: none),
            lq.plot(power_x, power_y, mark: none),
            lq.plot(temanu_x, temanu_y, mark: none),
            lq.plot(uwkf_x, uwkf_y, mark: none),
          )
        ]
      ]
    ]
  ]
]

What we can observe is that there are big "jumps" in the angle estimation. It is important to remember that this is the
output of the algorithms, meaning that it may already be smoothed. Having such big jumps in the angle estimation can
mean two things. The first is that the algorithm is not robust enough, and it is giving us a lot of false positives. The
second is that the input data for the algorithm, the first angle estimations (on which smoothing may be applied or none
at all) were too noisy or imprecise. In fact, while taking a look at the inputs it happens to see high angle differences
such as 34° then 200° in 0.01 s, which is too much for a drone, even more in the scenarios we established as the drones
were not flying rapidly. We can however see that there is a form of consistency in the direction estimation. In the
scenario for the center, it stays close to 30°, for the left scenario it is not close to 0 at all, but stays within
12-17°. The scenario that displays the worst outputs is the right scenario. The angle should be near 60°, but
considering the data of left scenario, one could think that the angle could be around 45° instead. Nonetheless, the
angle estimation is near 35°.

=== Issues

The whole point of Sound Event Localisation and Detection (SELD) is to be able to detect and localise a source in a wide
variety of environments. However, most of the SELD techniques miss an important and practical aspect of the problem,
which is the the presence of a particular source. Common SELD techniques do not discriminate the type of source, and
that is a problem in our case. The system maybe set up in a lot of different environments, with many different types of
sources that can be present concurrently, and will give us a lot of false positives due to the missing classification.
It is possible to integrate a sound event detection (SED) model to perform the classification, but that is not a trivial
task. Another possibility is to directly "integrate" the mathematical model of the source we want to detect into the
localisation process, but that is also not trivial, and it will most likely lead to a lot of misses. The approaches
proposed previously are easy to implement, but are not the most robust for our use case. Considering this, we came to
the conclusion that the best approach would be to train an AI/ML model to perform the localisation, as it can learn to
discriminate the source we want to detect, and it can also learn to be robust to the different environments. This
approach has been tried by other researchers, and has showed to be effective in many cases. The main challenge of this
approach is to have enough data to train the model and a good model architecture that can learn the localisation task.
Currently, we do not have the corresponding data to train such a model, but it is something more than worth looking into
in the future, as it can potentially give us a much better accuracy than the traditional approaches.

#box()[

  Concerning the data discrepancy observed in the angle estimations, a few measurements on the recorded data has been
  performed. The discrepancies in angle estimation can be due to a hardware issue, or the exploitation of the data does
  not work properly with the algorithms used. Here are the measurements:

  #let primary = rgb("#C7A624")
  #let secondary = rgb("#E6CF75")
  #let tertiary = rgb("#635312")

  #let x = (0.008, 0.0085, 0.009, 0.012, 0.015, 0.021, 0.0225, 0.031, 0.08)
  #let y = (0.008, 0.0085, 0.009, 0.012, 0.015, 0.021, 0.0225, 0.031, 0.08)
  #let colors = (primary, secondary, primary, tertiary, tertiary, secondary, secondary, tertiary, primary)

  // fill: (rgb("#C7A624"), rgb("#E6CF75"), rgb("#635312")),

  #columns(2, gutter: 20pt)[

    #align(center)[
      #lq.diagram(
        title: "RMS vs Std per Mic",
        lq.scatter(
          x,
          y,
          color: colors,
          map: color.map.magma,
        ),
      )
    ]

    #pad(top: 1em)[]

    #align(center)[
      #lq.diagram(
        title: [Average RMS per Mic],
        ylabel: [Average RMS],

        xaxis: (
          ticks: ("Left", "Mid", "Right").enumerate(),
          subticks: none,
        ),
        ylim: (0.01, 0.04),
        lq.bar(
          fill: (primary, secondary, tertiary),
          range(3),
          (0.032, 0.016, 0.018),
        ),
      )

    ]

    #colbreak()

    #align(center)[
      #lq.diagram(
        title: [Average Std per Mic],
        ylabel: [Average Std],
        xaxis: (
          ticks: ("Left", "Mid", "Right").enumerate(),
          subticks: none,
        ),
        ylim: (0.01, 0.04),
        lq.bar(
          fill: (primary, secondary, tertiary),
          range(3),
          (0.032, 0.016, 0.018),
        ),
      )
    ]

    #pad(top: 1em)[]

    #align(center)[
      #lq.diagram(
        title: [Max Peak per Mic],
        ylabel: [Max Peak],
        xaxis: (
          ticks: ("Left", "Mid", "Right").enumerate(),
          subticks: none,
        ),
        ylim: (0, 0.7),
        lq.bar(
          fill: (primary, secondary, tertiary),
          range(3),
          (0.62, 0.1, 0.45),
        ),
      )
    ]
  ]
]

The distance between the target microphone has not been the same for all the recordings, but it does not explain the
fact that the values have this much scattered. During the recordings, the same configuration has been used, the only
difference is the microphones themselves. This requires that the hardware be checked upon continuing the project.
Although we have this major discrepancy, there is still a an issue with the angle estimation when the source is on the
edge parabolas, at least before checking the hardware.

== Video data input

Currently, the camera module just listens to the decision making module's angle, and overrides the command if it detects
one in its view to track it instead. This means that currently, the data from the camera module is never sent to the
decision-making module, thus not providing any direct input at all.

#box()[

  == Decision making

  Once the audio localisation system has enough data, the new angle information is sent through IPC to be exploited by
  the decision making worker. The decision making module performs additional processing, following the same design as
  for the audio. Currently, two strategies for the received angle are implemented:

  #table(
    columns: (1.5fr, 2fr),
    [Strategy Name], [Description],
    [Consecutive True], [We use consecutive inference values to state if we can output the mic's angle.],
    [Consecutive Opening],
    [We use consecutive inference values and angle data with openings to estimate if a value can be deemed to be good as
      an angle estimation. It does not require strictly consecutive matches with the inferences.],
  )

]

Once an angle has been made available, the camera module receives the angle through IPC. If the camera module does not
already track a drone, then it goes toward the angle, otherwise it just continues to track the drone. The currently
implemented strategies are very simple, and some additions could be made, like telling which tilt angles we would like,
if there are reliable ways to estimate one in the future.
