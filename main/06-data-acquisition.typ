#import "@preview/lilaq:0.6.0" as lq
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


= Data Acquisition

== Hardware

=== Camera

The camera that is currently in use for the video acquisition is HikVision's DS-2DY9250IAX-A, a PTZ camera. It can be
controlled through various APIs, and broadcasts different video streams through RTSP, featuring different resolutions
and frame rates. It is also possible to enabe a laser to illuminate the scene, and the video stream can be put in black
and white scale instead of RGB.

#box()[

  === Microphones

  The hardware that has been used for the audio acquisition is a set of parabolas with 4 microphones at the center. The
  model is Mono EVO, from Hi-Sound, and the microphones bundled with it are the AOM-5024.

  #align(center)[
    #image("../resources/img/Hi-Sound-MONO-EVO2.png", width: 30%)
  ]
]

#table(
  columns: (1.5fr, 2fr),
  [Information type], [Data],
  [Bundle Model], [Hi-Sound - Mono EVO 2],
  [Outter Diameter], [53 cm],
  [Parabola Focus Depth], [12.5 mm],
  [MIC Model], [AOM-5024],
  [MIC Frequency Range], [100 Hz - 20 kHz],
)

#box()[

  The response of the microphones is the following, as per the datasheet:

  #align(center)[
    #image("../resources/img/AOM-5024L-HD-R_Output_Response.png", width: 70%)
  ]
]

#box()[

  The microphones are connected via XLR to the Yamaha Yamaha-TIO1608-D, which performs the analog-digital conversion,
  and then broadcasts the audio stream over Ethernet using AES67 or Dante protocols. It can also provide Phantom Power
  on-demand, and has a total of 16 input channels.

  #align(center)[
    #image("../resources/img/tio1608-d.webp", width: 50%)
  ]
]

We set the gain of the microphones to 25 dB, and we enable Phantom Power, which is required for the microphones to work.

== Software

Software-side, the video and audio are acquired using GStreamer pipelines. GStreamer is a multimedia framework that
allows us to build complex media processing pipelines with ease. It provides a wide range of plugins and tools for
handling various media formats and protocols, making it an ideal choice for our project. All the processing is done
through the pipelines, once it reached the application code, the data is ready to use, not requiring more tranformation.
Some additional processing may be required as part of the exploitation of the data, but the acquisition pipelines are
designed to provide the data directly fit for these uses.

#box()[

  === Audio pipelines

  The audio acquisition pipeline serves two purposes in our project: the first is obviously to perform the detection and
  angle estimation, but the second is to save the audio for later use, but in the same format as our AI would have
  received it, so that we can check the audios and the model later if required. Its purpose is solely for "debugging".
  The obtained data is encoded in F32LE format. We use the following pipeline for every device:

  #align(center)[
    #image("../resources/svg/Audio_Gst_Pipeline.svg", width: 100%)
  ]
]

#box()[

  In case we need to investigate a specific audio, we can easily find it in the storage, and check if the model would
  have detected it or not, with this pipeline (one per channel):

  #align(center)[
    #image("../resources/svg/Audio_Replay_Gst_Pipeline.svg", width: 100%)
  ]
]

To receive and setup the audio system, we use different protocols, each with its own purpose: \
*Dante Protocol:* \
#link("https://en.wikipedia.org/wiki/Dante_(networking)")[Dante protocol] allows the delivery of uncompressed,
multi-channel, low-latency digital audio over a standard Ethernet network using layer 3 IP packets. The maximum sample
rate it can transport is 192 kHz. Today the protocol is maintained by Audinate Pty. Ltd.. The Dante protocol is probably
a great protocol for professionals, but things are getting so much harder for custom usage since it's a proprietary one.
Using this protocol is not an easy task, especially on Linux, which has no official support from any major audio
software brands. There are some open-source projects that try to reverse-engineer the protocol, but they are not very
mature. In the project, we used #link(
  "https://github.com/chris-ritsen/network-audio-controller",
)[network-audio-controller] for auto-discovery of the devices (the use is limited to the discovery using mDNS). A more
advanced library is #link("https://github.com/teodly/inferno")[inferno], but that is no used in the project. \

*Yamaha Remote Control Protocol (RCP):* \
This protocol is an open standard, and is simple to use, it is text-based. Commands and queries are sent to the device
which replies to the message. It can be used for controlling the device, and discover its state and capabilities. We use
it to set the stream protocol, setup Phantom Power, and audio gains. \

*AES67 protocol:* \
For the audio streaming, we use AES67. AES67 is an open standard for audio-over-IP and audio-over-Ethernet
interoperability. It provides a common set of rules and guidelines for the transport of audio over IP networks, allowing
different devices and systems to communicate with each other seamlessly. It can transport audio with a maximum sample
rate of 96 kHz. As it is an open standard, a lot of devices support it out of the box. \

In the current state of the project, the Dante protocol is used for autodiscovery, Yamaha RCP is used for controlling
the device, and AES67 is used for the audio streaming.

#box()[

  === Video pipelines

  The video acquisition pipeline is used to get the video stream from the camera for the only purpose of processing it
  for the detection and tracking. The obtained data is a whole RGB frame each time a buffer is obtained
  application-side. The currently used camera offers different video streams, with different resolutions and frame
  rates. The one we use for the processing is the channel 1, which has a low resolution (640×480) and frame rate (30
  fps). The stream is broadcast in RTSP, and encoded in H.264. The pipeline is responsible for receiving the stream,
  decoding it, and giving us the raw frames. It is as follows:

  #align(center)[
    #image("../resources/svg/Video_Gst_Pipeline.svg", width: 100%)
  ]
]

#box()[

  To save the video, we use a separate pipeline that processes only the save, and nothing more. It is relatively simple,
  because the stream is already encoded with the right format, meaning that we just need to re-order the received data
  to save it in a media container format (i.e.: MP4). The video is recorded to a file when we detect a drone.

  #align(center)[
    #image("../resources/svg/Video_Record_Gst_Pipeline.svg", width: 100%)
  ]
]
