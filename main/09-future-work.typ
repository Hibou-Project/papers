#import "@preview/lilaq:0.6.0" as lq
#import "work/template.typ": work
#pagebreak()

= Future work

The project has made some great advancements, but there are still parts that need work, due to time constraints, late
discoveries or purely due to choices made from us. These span accross the whole project and their purpose is essentially
to enhance it. To make things easier, the to-do list has been split into different sections, and each task has been
assigned a priority level with the following meanings:

#let color = rgb("#C7A624")

- #text(fill: color.lighten(0%), weight: "bold")[P0]: Priority 0 – This is the highest priority and must be addressed
  first. These tasks are critical to the project's success and may impact core functionality or scalability.
- #text(fill: color.lighten(40%), weight: "bold")[P1]: Priority 1 – This is a high priority. While not as urgent as
  Priority 0 tasks, they are still very important to ensure reliability.
- #text(fill: color.lighten(60%), weight: "bold")[P2]: Priority 2 – These tasks are medium priority and should be
  addressed after the higher priority items are completed.
- #text(fill: color.lighten(60%), weight: "bold")[Optional]: Optional – These are non-critical tasks that can be done
  later. They are nice-to-have features or improvements that will add value, but they do not need to be completed
  immediately.

== Audio

#show: work.with(
  title: "Angle Estimation",
  description: "To do so, we firmly believe that the training of an AI/ML model dedicated to this task will be the best solution. We did not find many datasets dedicated to this task. Data collection can be done using GPS data and other elements present on the drone. Research on the smoothing and angle aberrations also needs further work, as the current algorithms are not perfect and can be improved.",
  status: "p0",
)

#show: work.with(
  title: "Drone Detection",
  description: "The audio detection of drones works, but it is not perfect at all. The false positives are still too present, and false negatives as well. To improve the detection, we can train with better datasets with more variety of sounds.",
  status: "p0",
)

#show: work.with(
  title: "Audio Segmentation",
  description: "The sources segmentation needs to be worked on, as we currently consider that at most only one source is present at all times, which can also mean that the algorithms' inputs are noisy and incosistent. Concerning the audio training dataset, we believe that adding sounds of motors such as cars, or mower to lessen the false positives on cyclic motor sounds.",
  status: "p1",
)

#show: work.with(
  title: "Deeper Dante integration",
  description: "Add more Dante features by contributing to the used lib: https://github.com/chris-ritsen/network-audio-controller. Add ability to restart Dante server, configure inputs as Dante with the right parameters. For now it has been configured through Dante controller by using Windows",
  status: "p2",
)


== Computer Vision

#show: work.with(
  title: "Yolo Model",
  description: "Enhance the performance and accuracy of the AI model by optimizing its architecture and training process. Additionally, investigate deployment on low-cost hardware platforms, such as Raspberry Pi, to evaluate real-time capabilities and resource constraints.",
  status: "p0",
)

#show: work.with(
  title: "Improve IBVS",
  description: "Improve camera motion control by introducing features such as zoom functionality and dynamic adjustment of control parameters (α and β). Incorporate position estimation techniques to achieve more robust and precise tracking. To facilitate development and testing, utilize the simulated environment on Unity.",
  status: "p0",
)

#show: work.with(
  title: "Use the OVINF protocol and websocket",
  description: "Implement the ONVIF protocol to control the camera. It will improve the overall system scalability by using the same protocol, which is supported by most PTZ cameras. Websocket would be used to get the camera postion in real time. For now we fetch this formation by using HTTP/POST request which is not ideal.",
  status: "p2",
)

#show: work.with(
  title: "Thermal Imaging Integration",
  description: "Integrate a thermal camera into the system to extend sensing capabilities, enabling operation in low-visibility conditions and enhancing detection robustness.",
  status: "optional",
)

== Decision

#show: work.with(
  title: "Decision strategy",
  description: "For now, the decision making is simple, we use the one audio source as target, and nothing more. What can be done in the future is that if we have, let's say a point set (with particle filter or anything else), we can use the video to enhance the decision making and go to the nearest point first. The decision making system needs to see work done for the data fusion part and make it more reliable.",
  status: "p0",
)

== Interface

#show: work.with(
  title: "Continue web client",
  description: "The web client has been created during the last week of the project, and features the core needs to visualise and use the project from an operator stand point. Improving the UI and its features, such as adding settings should be done in the future.",
  status: "p2",
)

== Hardware

#show: work.with(
  title: "Microphones state",
  description: "After tests on real-world audio some disparities have been found between the microphones, which can be due to a hardware issue. To solve this problem, the microphones need to be tested and see if they need to be replaced.",
  status: "p0",
)

#show: work.with(
  title: "Parabolic Micro",
  description: "Considering that the parabolas generate reverberations, it makes the audio detection harder and less accurate. Even if we decide to use an AI/ML model to enhance the angle estimation, the reverberations will still be present and will make the training of the model harder. To avoid this problem, research for using a different type of reflector must be done. A solution could be to even simply use a hard material instead of the current plastic one.",
  status: "p2",
)

#show: work.with(
  title: "Integrate on Jetson Orin Nano or Raspberry Pi",
  description: "The current system is running on a user computer, which is not ideal for a real world application. The system needs to be integrated on a low cost and low power hardware such as the Jetson Orin Nano or the Raspberry Pi.",
  status: "p2",
)
