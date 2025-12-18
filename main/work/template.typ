#let work(
  title: [],
  description: [],
  status: [],
  doc,
) = {
  let color = if status == "Done" {
    green
  } else if status == "WIP" {
    orange
  } else {
    blue
  }

  [
    #align(left)[
      #text(weight: "bold")[#title]
      #h(0.6em)
      #box(
        fill: color.lighten(60%),
        stroke: color,
        radius: 3pt,
        inset: (x: 6pt, y: 2pt),
      )[
        #text(size: 9pt)[status]
      ]
    ]

    #v(0.4em)

    #description

    #v(0.6em)

    #pad()[
      #doc
    ]
  ]
}
