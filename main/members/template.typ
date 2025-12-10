#let conf(
  name: [],
  short_description: [],
  email: [],
  img_path: [],
  doc,
) = {
  // Set and show rules from before.
  text(size: 0pt)[
    #heading(level: 2, outlined: true)[
      #name
    ]
  ]

  grid(
    columns: (100pt, 1fr),
    // stroke: 0.1em,
    rows: auto,
    // inset: (0pt, 8pt),
    // stroke: 0.1em,
    gutter: 0.5em,
    grid.cell(
      box(
        clip: true,
        radius: 15%,
        width: 100pt,
        height: 100pt,
        stroke: 0.1em,
      )[
        #image(img_path, width: 100%, height: 100%)
      ],
    ),
    grid.cell(
      grid(
        columns: 1fr,
        // stroke: 0.05em,
        rows: auto,
        inset: 8pt,
        grid.cell(
          text(size: 2em, weight: 700)[ #name ],
        ),
        grid.cell(
          par()[ *Email*: #link("mailto:" + email)[#email] ],
        ),
        grid.cell(
          par()[ #emph(short_description) ],
        ),
      ),
    ),
  )
  pad(
    top: 1.5em,
  )[
    #doc
  ]
}
