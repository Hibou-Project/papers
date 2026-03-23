#pagebreak()

= Computer Vision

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
  [#image("/resources/img/computer_vision/drone_rgb.png", height: 20%, fit: "cover")],
  [#image("/resources/img/computer_vision/drone_gray.png", height: 20%)],
  [#image("/resources/img/computer_vision/drone_sobel.png", height: 20%)],
  [#image("/resources/img/computer_vision/drone_canny.png", height: 20%)],
)
