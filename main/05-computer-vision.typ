#pagebreak()

= Computer Vision

// https://datasetsearch.research.google.com/

// https://docs.ultralytics.com/guides/steps-of-a-cv-project/#step-15-selecting-the-right-model-and-training-approach


// https://docs.ultralytics.com/guides/defining-project-goals/#introduction
// DEfine goal and contraints
// - Identify the Core Issue: Pinpoint the specific challenge your computer vision project aims to solve.
// - Consider End Users and Stakeholders: Identify who will be affected by the solution.
// -Analyze Project Requirements and Constraints: Assess available resources (time, budget, personnel) and identify any technical or regulatory constraints.
//

//Step 1.5: Selecting the Right Model and Training Approach

// 2 Computer vision task, (classification, segmentatation)


// Pretraine model and freeze layer


// Final target deployment edge device, cloud server.



// Dataset, split

// Model training

// Model evaluation


// Model deployment

// IBVSx


// Camera PTZ OVINF protocol



// Conclusion
//
// Progresse: https://cdn.jsdelivr.net/gh/ultralytics/assets@main/docs/five-stages-of-ml-development-lifecycle.avif

#image("/resources/img/images_classification.png")


#show table.cell.where(y: 0): strong
#set table(
  stroke: (x, y) => if y == 0 {
    (bottom: 0.7pt + black)
  },
)

#table(
  columns: 4,
  align: center,
  table.header([RGB], [Gray], [Sobel], [Canny]),
  [
    #box(
      clip: true,
      radius: 5%,
    )[
      #image("/resources/img/computer_vision/drone_rgb.png", height: 20%, fit: "cover")
    ]
  ],
  [
    #box(
      clip: true,
      radius: 5%,
    )[
      #image("/resources/img/computer_vision/drone_gray.png", height: 20%, fit: "cover")
    ]
  ],
  [
    #box(
      clip: true,
      radius: 5%,
    )[
      #image("/resources/img/computer_vision/drone_sobel.png", height: 20%, fit: "cover")
    ]
  ],
  [
    #box(
      clip: true,
      radius: 5%,
    )[
      #image("/resources/img/computer_vision/drone_canny.png", height: 20%, fit: "cover")
    ]
  ],
)


== Conclusions

#image("/resources/img/computer_vision/progress.png")
