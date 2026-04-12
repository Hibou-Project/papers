#import "@preview/lilaq:0.6.0" as lq
#pagebreak()

#show table.cell.where(y: 0): strong

= Computer Vision

Computer vision is a key part of our drone detection system. It allows us to get a visual confirmation of the first
detection made by the microphones and have an estimation of the number of drones. To achieve this task, our vision
system should detect and locate drones in the video frame with a high accuracy.

== Goals definitions

Before starting an AI project, it is essential to clearly define the expected results and the system boundaries. This
step ensures that all design choices remain aligned with the final application and its constraints.

Our drone detection system is designed to first estimate the direction of a drone using parabolic microphones, and then
visually track it using a PTZ camera. For the AI component to be reliable, it must be capable of detecting a wide
variety of drone types with high precision, even when they are moving at high speed and operating in visually noisy
environments.

In addition, to reduce costs and enable large-scale deployment, the solution must run efficiently on low-cost hardware.
This constraint has a direct impact on model selection, optimization strategies, and overall system architecture.

Based on these requirements, the core problem can be formulated as follows:
_How can we reliably track, through camera motion, a wide range of fast-moving, low altitude drones in a noisy, dark
environment using a resource-constrained system?_

*Camera motion*: We are using a PTZ camera with up to 50× optical zoom and a full 360° continuous rotation range. The
camera was not specifically selected for this project but was the only available option at the time, which means it may
not fully meet our requirements. For more details, please refer to the hardware section.

*Wide-range*: Our system is not designed to detect large, high-altitude drones such as Shahed models. Instead, it
focuses on identifying smaller FPV drones that operate within public and lower-altitude environments.

#figure(
  align(center)[
    #table(
      columns: 3,
      align: center,
      stroke: (x, y) => if y == 0 {
        (bottom: 0.7pt + black)
      },
      table.header([Large], [Normal], [Tiny]),
      [
        #box(
          clip: true,
          radius: 5%,
        )[
          #image("/resources/img/computer_vision/image_large.jpg", height: 20%)

        ]
      ],
      [
        #box(
          clip: true,
          radius: 5%,
        )[
          #image("/resources/img/computer_vision/image_medium.jpg", height: 20%)
        ]
      ],
      [
        #box(
          clip: true,
          radius: 5%,
        )[
          #image("/resources/img/computer_vision/drone_tiny.jpg", height: 20%)
        ]
      ],
    )
  ],
)

*Noisy, dark environment*: The drone should be continuously tracked, even when it passes in front of or behind obstacles
such as trees, without being confused with other objects like airplanes, branches, or similar elements. The system must
not be blind during the night or when raining.

*Resource-constrained system*: The target system has not yet been fully defined. However, it is expected to run on
low-cost hardware while maintaining a processing rate of 30 FPS. A Raspberry Pi paired with an external TPU could serve
as a suitable starting point (Not tested).

== Data Pipeline

=== Data Annotation

The next step in designing our detection pipeline is choosing the appropriate type of image annotation. In computer
vision, there are three main categories of model outputs:

- Classification: Determines whether a specific object is present in an image (Yes/No).
- Object Detection: Identifies whether objects are present, how many there are, and their locations in the image (via
  bounding boxes).
- Segmentation: Provides detailed information about objects, including their count, precise location, and pixel-level
  shape.

Selecting the correct approach at this stage is critical, as it directly influences both the dataset structure and the
overall system design.

In our case, the objective is to detect drones in a video stream and control a PTZ camera accordingly. This requires
knowing: Whether a drone is present, how many drones are in the frame, and where they are located.

Image classification is not suitable, as it does not provide spatial information about object positions. While
segmentation methods (semantic or instance segmentation) could deliver more detailed shape information, this level of
precision is unnecessary for our application and would introduce additional computational overhead.

#figure(
  image("/resources/img/computer_vision/images_classification.png"),
  caption: "Types of Image Annotation - Freely inspired from "
    + link(
      "https://docs.ultralytics.com/guides/steps-of-a-cv-project/#step-3-data-augmentation-and-splitting-your-dataset",
    )[Ultralytics],
)


Since object location and count are sufficient to guide camera movement, object detection offers the best trade-off
between performance and efficiency. For this reason, we chose *object detection* as the foundation of our computer
vision pipeline.

=== Dataset Source and Labeling Tools

Now, we know what kind of image so we want we can start looking for pre-existing datasets. For that we can use tools
like #link("https://datasetsearch.research.google.com/")[Dataset Search] or Kaggle. Even if pre-made online datasets are
rougly good, it doesn't always match our expectations. Too small, picture of drone in the dark (not suitable)... To
solve those issues we made our own #link("https://huggingface.co/datasets/Hibou-Foundation/computer-vision")[dataset]
with images that has been checked. We have 64k images of drones and others.

To label our images we used #link("https://ai.meta.com/research/sam3/")[SAM3] and
#link("https://github.com/asd65241/yolo-labelling-tool")[YOLO Labelling Tool]
(not maintained anymore, self-hosted only), tools like #link("https://github.com/wkentaro/labelme")[labelme] or #link(
  "https://github.com/cvat-ai/cvat",
)[CVAT] are now recommended.

=== One label or two labels? That is the question

During training, we can choose how many labels the model should learn to distinguish. For our case this can be limited
to a single class (e.g., “drone”) or extended to two classes and more (e.g., “drone”, "other").

#columns(2, gutter: 15pt)[

  The graph on the right shows that the model trained with a single label achieves higher accuracy (mAP50–95#footnote[A
    metric that measures the model’s ability to correctly locate the drone in an image across different intersections
    over unions (IoU) thresholds (0.50–0.95),]) compared to the model trained with two labels (“drone” and “other”). In
  addition, during real-time video processing, the single-label model provides more stable predictions and does not
  switch between classes. This stability simplifies object tracking and improves the consistency of tracking IDs.
  #colbreak()

  #lq.diagram(
    title: [Model Accuracy : 1 vs 2 Labels],
    ylabel: [map50_95],
    xlabel: [Models],
    // height: 0,
    xaxis: (
      ticks: ("One Label", "Two Label").enumerate(),
      subticks: none,
    ),
    ylim: (0.6, 1),
    lq.bar(
      range(2),
      (0.8, 0.75),
      fill: (rgb("#E6CF75")),
    ),
  )

]

=== Data Preprocessing

After training the first models, it’s always beneficial to experiment with different image preprocessing techniques by
applying filters and other transformations. For instance, converting the image to grayscale reduces the input from three
color channels to just one, potentially simplifying the model's task and improving efficiency. Additionally, applying
edge detection filters like Sobel or Canny can enhance the model's ability to focus on object boundaries, which might be
especially useful for detecting smaller or faster-moving objects. Graysacle is also interesting since it will prepare
the model for drone recognition in a dark environment with a camera that supports night vision.

These preprocessing steps are not handled directly by YOLO, so they must be applied prior to training or inference to
prepare the data in a way that best supports the detection task.

#table(
  columns: 4,
  align: center,
  stroke: (x, y) => if y == 0 {
    (bottom: 0.7pt + black)
  },
  table.header([RGB], [Gray], [Sobel], [Canny]),
  [
    #box(
      clip: true,
      radius: 5%,
    )[
      #image("/resources/img/computer_vision/drone_rgb.png", height: 20%)
    ]
  ],
  [
    #box(
      clip: true,
      radius: 5%,
    )[
      #image("/resources/img/computer_vision/drone_gray.png", height: 20%)
    ]
  ],
  [
    #box(
      clip: true,
      radius: 5%,
    )[
      #image("/resources/img/computer_vision/drone_sobel.png", height: 20%)
    ]
  ],
  [
    #box(
      clip: true,
      radius: 5%,
    )[
      #image("/resources/img/computer_vision/drone_canny.png", height: 20%)
    ]
  ],
)




#columns(2, gutter: 10pt)[

  The bar plot shows that applying image preprocessing filters prior to inference does not lead to significant
  performance differences overall. An exception is the Canny filter, which yields notably poorer results. However, this
  degradation may be due to a bad threshold setting; improved performance could potentially be achieved with
  better-tuned or automatically selected thresholds. Additionally, no meaningful difference is observed between RGB and
  grayscale images. Given this, grayscale is preferred for the night vision use case.

  #colbreak()

  #lq.diagram(
    title: [Image pre-process compared],
    ylabel: [map50_95],
    xlabel: [Image Type],
    xaxis: (
      ticks: ("RGB", "Gray", "Sobel", "Canny").enumerate(),
      subticks: none,
    ),
    ylim: (0.6, 1),
    lq.bar(
      range(4),
      (0.82, 0.80, 0.8, 0.67),
      fill: (rgb("#E6CF75")),
    ),
  )
]

== Model Strategy

=== Selecting the Right Model and Training Approach

YOLO offers five model sizes, each representing a different trade-off between speed and accuracy.

#figure(
  table(
    columns: 3,
    align: left,
    table.header([Size], [Description], [Ideal Use Case]),
    [nano], [Smallest, fastest, lowest accuracy], [Resource-constrained devices, high FPS requirements],
    [small], [Good balance for most use cases], [Laptops, edge devices with moderate compute power],
    [medium], [Better accuracy, moderate speed], [Desktop systems, accuracy-focused applications],
    [large], [High accuracy, lower speed], [High-end systems, accuracy-critical applications],
    [extra], [Maximum accuracy, slowest], [Server/workstation deployment, offline processing],
  ),
  caption: "Source: "
    + link("https://deepwiki.com/niconielsen32/YOLO-3D/4.2-model-size-selection")[Model Size Selection],
)

As mentioned earlier, our goal is to run the AI on low-cost hardware. Therefore, we have excluded larger and more
computationally intensive models, focusing instead on nano, small, and medium variants. At this stage, no decision has
been made regarding the target hardware for deploying the model. Consequently, no benchmark (inference time) comparisons
between different model sizes have been done.

== PTZ Camera Control

=== System Overview

Before we dive into the technical details and AI strategy, let’s start with a warm-up on the global decision pipeline
for computer vision.

#image("/resources/img/computer_vision/process.png")

First, video frames are captured from the PTZ camera. These frames then undergo a series of image preprocessing steps,
including transformations such as Sobel filtering, grayscale conversion, Canny edge detection, and image cropping.

Once preprocessing is complete, the frames are passed to the YOLO model for object detection. The detected features are
then used by the IBVS (Image-Based Visual Servoing) algorithm to compute the required control signals, which ultimately
drive the camera motion.

=== Vision Control

The goal of vision-based control is to keep the drone centered in the image. To achieve this, an error must be computed,
which represents how far the drone is from the center of the image. In addition, zoom control must be managed to improve
tracking performance, especially when the drone is far away.

Based on this information, motion and zoom commands are sent to the camera to maintain continuous tracking. So far, we
have tested two control approaches: the widely used PID controller and Image-Based Visual Servoing (IBVS).

*PID*

The PID controller is widely used in industry because of its simplicity and ease of implementation. One of its main
advantages is that it does not require precise knowledge of the environment, such as the drone’s speed or exact
distance. Instead, it relies solely on the relationship between input and output.

In our project, the PID controller was our initial approach for controlling the camera to track the drone. However, its
output was a relative angle, causing the camera to move and then stop repeatedly. This behavior made it almost
impossible to continuously track the drone while it was in motion.

*IBVS*

IBVS is almost working like PID in the way it doesn't need to the environment. Instead of given a new angle we give a
new camera velocity, which is defined that way:

$
  "Velocities" =
  cases(
    "V"_"x" = epsilon_"x" * alpha"," alpha in RR,
    "V"_"y" = epsilon_"y" * beta"," beta in RR,
  )
$

Where:

$
  "Errors" =
  cases(
    epsilon_"x" = (Beta_"x" - 0.5),
    epsilon_"y" = (Beta_"y" - 0.5),
  )
$

with $Beta_i$ the output box given by the vision AI model (relative position). $alpha$ and $beta$ are only coefficients.
In order to get something smoother we apply a low pass filter. By using IBVS instead of direct PID we significantly
improved our tracking system. It's not perfect since the zoom and position estimation has not been implemented yet.


=== Simulation with Unity

Testing new control strategies or tuning parameters can be challenging when it is not feasible to fly a drone every few
minutes to validate changes. To improve efficiency and accelerate development, we simulate the PTZ camera and apply our
motion control strategy in a virtual environment.

We used Unity to reproduce the camera behavior. As shown in the graph below, the virtual camera closely matches the
motion of the real camera. It is important to note that the cameras are controlled using velocity rather than absolute
angles, which means there is no strict time synchronization between the two systems!

#figure(
  image("../resources/img/computer_vision/DS_2DY9250IAX_A.png"),
  caption: "Virtual Camera vs Real",
)

=== Communication Protocol

Currently, the camera is controlled using basic HTTP POST requests, similar to the commands sent by a web browser. While
this approach works, a significant improvement would be to adopt the ONVIF (Open Network Video Interface Forum)
protocol.

ONVIF is a global open industry standard founded by companies such as Axis Communications, Bosch, and Sony, and is also
supported by open-source projects like #link("https://frigate.video/")[Frigate]. It enables interoperability between
devices from different manufacturers. In other words, an ONVIF-compliant IP camera can connect to a network video
recorder (NVR) or video management system (VMS) from another vendor without requiring custom drivers or proprietary
software.

Although the current camera supports the ONVIF protocol, it has not been developed to take full advantage of it.
Integrating ONVIF more thoroughly would simplify camera management, improve compatibility, and enhance overall system
scalability.

== Summary

Significant progress has been achieved on the vision AI model, even though it is not yet fully operational. The global
AI strategy has been defined, the dataset is now ready for full model training, and trained models are functioning and
integrated into the main code base.

#figure(
  image("/resources/img/computer_vision/progress.png"),
  caption: "Model training overall process status",
)

However, there is currently a lack of real-world logs, which limits our ability to further improve the model. One
potential game changer for enhancing drone detection would be the use of a bi-spectrum camera that combines thermal and
traditional imaging.

Regarding the vision control system, additional work is required. While the basic servoing functionality is operational,
it is not yet suitable for real-world deployment. Specifically:

- The zoom functionality has not been integrated, which makes drone detection nearly impossible beyond a range of
  30meters.
- High drone speeds present a challenge, as the camera struggles to track fast-moving drones. An algorithmic layer for
  speed prediction will be necessary to resolve this issue.
