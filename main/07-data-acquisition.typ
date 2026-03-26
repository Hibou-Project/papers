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
and frame rates. It is also possible to enabe a laser to iluminate the scene, and the video stream can be put in black
and white scale instead of RGB.

=== Microphones

The hardware that has been used for the audio acquisition is a set of parabolas with 4 microphones at the center. The
model is Mono EVO, from Hi-Sound, and the microphones bundled with it are the AOM-5024.

#align(center)[
  #image("../resources/img/tio1608-d.webp", width: 50%)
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

The response of the microphones is the following, as per the datasheet:

#align(center)[
  #image("../resources/img/AOM-5024L-HD-R_Output_Response.png", width: 70%)
]

The microphones are connected via XLR to the Yamaha Yamaha-TIO1608-D, which performs the analog-digital conversion, and
then broadcasts the audio stream over ethernet. We use the AES67 protocol to acquire the audio stream, which is a
standard for high-performance audio-over-IP networks, not the proprietary Dante protocol for ease of use. Due to the use
of the AES67 protocol, we are limited to a maximum sampling rate of 96 kHz. It can also provide Phantom Power on-demand,
and has a total of 16 input channels.

#align(center)[
  #image("../resources/img/tio1608-d.webp", width: 50%)
]

The 

== Software

Software-side, the video and audio are acquired using GStreamer pipelines. GStreamer is a multimedia framework that
allows us to build complex media processing pipelines with ease. It provides a wide range of plugins and tools for
handling various media formats and protocols, making it an ideal choice for our project. All the processing is done
through the pipelines, once it reached the application code, the data is ready to use, not requiring more tranformation.
Some additional processing may be required as part of the exploitation of the data, but the acquisition pipelines are
designed to provide the data directly fit for these uses.

=== Audio pipelines

The audio acquisition pipeline serve two purposes in our project: the first is obviously to perform the detection and
angle estimation, but the second is to save the audio for later use, but in the same format as our AI would have
received it, so that we can check the audios and the model later if required. Its purpose is solely for "debugging".
The obtained data is float 32, in low endian.

#align(center)[
  #image("../resources/svg/Audio_Gst_Pipeline.svg", width: 100%)
]

In case we need to investigate a specific audio, we can easily find it in the storage, and check if the model would have
detected it or not, with this pipeline:

#align(center)[
  #image("../resources/svg/Audio_Replay_Gst_Pipeline.svg", width: 100%)
]

=== Video pipelines

The video acquisition pipeline is used to get the video stream from the camera for the only purpose of processing it for
the detection and tracking. The obtained data is a whole RGB frame each time a buffer is obtained application-side.
It is as follows:

#align(center)[
  #image("../resources/svg/Video_Gst_Pipeline.svg", width: 100%)
]

To save the video, we use a separate pipeline that processes only the save, and nothing more. It is relatively simple,
because the stream is already encoded with the right format, meaning that we just need to re-order the received data to
save it in a media container format (i.e.: MP4). The video is recorded to a file when we detect a drone.
#align(center)[
  #image("../resources/svg/Video_Record_Gst_Pipeline.svg", width: 100%)
]
