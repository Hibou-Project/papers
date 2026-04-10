#import "@preview/lilaq:0.6.0" as lq
#pagebreak()

= Web Interface

At the beginning of the project, it has been decided that the primary usage of the system would be on buildings or areas
that need strict controls and that face drone visits. It is important to have a system that can be easily used by
operators, and that can be used on the field. For this reason, we decided to create a web interface that can be used on
any in a web browser, and designed to be simple and intuitive, with a focus on the core features of the system. It
allows the operator to see the direction of the detected drones on a map, and to see the details of each detection. We
present the direction in which the camera is pointing, and the direction of the detected drone with the audio system.
Some few other features are present, such as the system's state and detection state per microphone. Another but
important feature is the live video feed of the camera, and a second one with the anotations of the detections, which
can be used to visually confirm the presence of a drone.

// #align(center)[
//   #image("../resources/img/wb_interface.png")
// ]
