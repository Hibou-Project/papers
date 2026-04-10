#let work(
  title: [],
  description: [],
  status: [],
  doc,
) = {
  // Check arguments
  assert(
    status in ("p0", "p1", "p2", "optional"),
    message: "status must be either 'wip' or 'done' or 'improving'",
  )

  let color = if status == "p0" {
    red
  } else if status == "p1" {
    orange
  } else if status == "p2" {
    yellow
  } else if status == "optional" {
    purple
  }

  let status_text = if status == "p0" {
    text(size: 10pt)[*P0*]
  } else if status == "p1" {
    text(size: 10pt)[*P1*]
  } else if status == "p2" {
    text()[*P2*]
  } else if status == "optional" {
    text()[*Optional*]
  }

  [
    #list(
      [
        #text(weight: "bold")[
          #title
          #h(0.7em)
          #box(
            fill: color.lighten(60%),
            stroke: none,
            radius: 5pt,
            outset: (x: 8pt, y: 5pt),
          )[
            #status_text
          ]
        ]
      ],
    )

    #description

    #v(0.6em)

    #pad()[
      #doc
    ]
  ]
}
