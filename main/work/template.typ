#let work(
  title: [],
  description: [],
  status: [],
  doc,
) = {
  // Check arguments
  assert(
    status in ("wip", "done", "improving"),
    message: "status must be either 'wip' or 'done' or 'improving'",
  )

  let color = if status == "done" {
    green
  } else if status == "wip" {
    orange
  } else if status == "improving" {
    purple
  }

  let status_text = if status == "done" {
    text()[Done]
  } else if status == "wip" {
    text()[WIP]
  } else if status == "improving" {
    text()[Improving]
  }

  [
    #align(left)[
      #text(weight: "bold")[#title]
      #h(0.6em)
      #box(
        fill: color.lighten(60%),
        stroke: none,
        radius: 5pt,
        inset: (x: 10pt, y: 5pt),
        baseline: 30%,
      )[
        #status_text
      ]
    ]

    #description

    #v(0.6em)

    #pad()[
      #doc
    ]
  ]
}
