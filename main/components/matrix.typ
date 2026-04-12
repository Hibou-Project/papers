#import "@preview/cetz:0.4.2": canvas, draw


#let matrix_conf(
  title: [],
  values: [],
) = {
  let size = 5
  let gap = 0 // gap between squares
  let axes-extend = 0

  canvas({
    // Draw axes
    draw.line((-size / 2, 0), (size / 2 + axes-extend, 0), mark: (end: "stealth", fill: black), name: "x-axis")
    draw.line((0, -size / 2), (0, size / 2 + axes-extend), mark: (end: "stealth", fill: black), name: "y-axis")

    // Title
    draw.content((rel: (0, 0.3), to: "y-axis.end"), title)

    // Add axis labels
    draw.content((rel: (-0.3, 1.11), to: "x-axis.start"), "other", angle: 90deg)
    draw.content((rel: (-0.3, -1.11), to: "x-axis.start"), "drone", angle: 90deg)
    draw.content((rel: (-0.7, 0), to: "x-axis.start"), "True", angle: 90deg)

    draw.content((rel: (1.11, -0.3), to: "y-axis.start"), "drone")
    draw.content((rel: (-1.11, -0.3), to: "y-axis.start"), "other")
    draw.content((rel: (0, -0.7), to: "y-axis.start"), "Predicted")

    for (s1, s2, num) in (
      (1, 1, values.at(1)),
      (-1, 1, values.at(0)),
      (1, -1, values.at(3)),
      (-1, -1, values.at(2)),
    ) {
      // Draw squares with gap
      draw.rect(
        (gap * 1, gap * s2),
        (s1 * size / 2, s2 * size / 2),
        fill: rgb("#C7A624").lighten((1 - num) * 100%),
        stroke: rgb("#C7A624").darken(0%),
      )
      // Add labels
      draw.content((size / 4 * s1, size / 4 * s2), $num$)
    }
  })
}
