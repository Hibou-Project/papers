#import "@preview/lilaq:0.6.0" as lq
#pagebreak()


#show table.cell.where(y: 0): strong
#set table(
  stroke: (x, y) => if y == 0 {
    (bottom: 0.7pt + black)
  },
)

= Computer Vision

Contect and motivations. Problem.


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
_How can we reliably track, through camera motion, a wide range of fast-moving drones in a noisy environment using a
resource-constrained system?_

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

#image("/resources/img/computer_vision/images_classification.png")

Since object location and count are sufficient to guide camera movement, object detection offers the best trade-off
between performance and efficiency. For this reason, we chose *object detection* as the foundation of our computer
vision pipeline.

=== Dataset Source and Labeling Tools

Now know what knind of image we want we can start looking for pre-existing datasets. For that we can use tools like
#link("https://datasetsearch.research.google.com/")[Dataset Search] or Kaggle. Even if pre-made online dataset are
rougly goods it doen't always match our expectations. Too small, pricture of drone in the dark (not suitable)... To
solve those issue we made our own
#link("https://huggingface.co/datasets/Hibou-Foundation/computer-vision")[dataset]
with images that has been checked. We have 64k images of drones and others.

To label our images we used #link("https://ai.meta.com/research/sam3/")[SAM3] and
#link("https://github.com/asd65241/yolo-labelling-tool")[YOLO Labelling Tool]
(not maintained anymore, self hosted only), tools like #link("https://github.com/wkentaro/labelme")[labelme] or #link(
  "https://github.com/cvat-ai/cvat",
)[CVAT] are now recommended.

=== One label or two labels? That is the question

During training, we can choose how many labels the model should learn to distinguish. For our case this can be limited
to a single class (e.g., “drone”) or extended to two classes and more (e.g., “drone”, "other").

#columns(2, gutter: 15pt)[

  The graph on the right shows that the model trained with a single label achieves higher accuracy
  (mAP50–95#footnote[sds]) compared to the model trained with two labels (“drone” and “other”). In addition, during
  real-time video processing, the single-label model provides more stable predictions and does not switch between
  classes. This stability simplifies object tracking and improves the consistency of tracking IDs.

  #lq.diagram(
    title: [Model Accuracy : 1 vs 2 Labels],
    ylabel: [map50_95],
    xlabel: [Models],
    height: 1.3cm,
    xaxis: (
      ticks: ("One Label", "Two Label").enumerate(),
      subticks: none,
    ),
    ylim: (0.6, 1),
    lq.bar(
      range(2),
      (0.8, 0.75),
    ),
  )

  #colbreak()


]
=== Data Preprocessing

After training the first models, it’s always beneficial to experiment with different image preprocessing techniques by
applying filters and other transformations. For instance, converting the image to grayscale reduces the input from three
color channels to just one, potentially simplifying the model's task and improving efficiency. Additionally, applying
edge detection filters like Sobel or Canny can enhance the model's ability to focus on object boundaries, which might be
especially useful for detecting smaller or faster-moving objects.

These preprocessing steps are not handled directly by YOLO, so they must be applied prior to training or inference to
prepare the data in a way that best supports the detection task.

#table(
  columns: 4,
  align: center,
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

== Model Strategy

=== Selecting the Right Model and Training Approach

Once we hase defined our project's goals let's choose our model selection strategy.

We can ever choose training from scratch or transfert learning.

Yolo 1,23,3


== PTZ Camera Control

=== System Overview

Before diving into technical details and AI strategy let's get a look at our current tracking pipeline.

#image("/resources/img/computer_vision/process.png")

First we retreive videos frames from the PTZ camera, we apply image tranformation, like sobel, graysacle, canny filter,
image croping. Once it's done we send it for Yolo processing. IBVS algorrithm. then camera motion.

The overall process:

=== Control Strategy
IBVS

=== Simulation with Unity

Testing new control strategies or tuning parameters can be challenging when it is not feasible to fly a drone every few
minutes to validate changes. To improve efficiency and accelerate development, we simulate the PTZ camera and apply our
motion control strategy in a virtual environment.

We used Unity to reproduce the camera behavior. As shown in the graph below, the virtual camera closely matches the
motion of the real camera. It is important to note that the cameras are controlled using velocity rather than absolute
angles, which means there is no strict time synchronization between the two systems!

#image("../resources/img/computer_vision/DS_2DY9250IAX_A.png")


=== Communication Protocol

OVINF

== Conclusions

#image("/resources/img/computer_vision/progress.png")

