#let conf(
  ref: [],
  description: [],
  home_page_url: [],
  datasheet_url: [],
  img_path: [],
  doc,
) = {
  // Set and show rules from before.
  text(size: 0pt)[
    #heading(level: 2, outlined: true)[
      #ref
    ]
  ]
  // par()[sdsds]

  grid(
    columns: (60pt, 1fr),
    // stroke: 0.1em,
    rows: auto,
    // inset: (0pt, 8pt),
    // stroke: 0.1em,
    gutter: 0.2em,
    grid.cell(
      box(
        clip: true,
        radius: 15%,
        width: 60pt,
        height: 60pt,
        stroke: 0.01em,
      )[
        #image(img_path, width: 100%, height: 100%)
      ],
    ),
    grid.cell(
      grid(
        columns: 1fr,
        // stroke: 0.05em,
        rows: auto,
        inset: 3pt,
        grid.cell(
          text(size: 1.5em, weight: 700)[ #ref ],
        ),
        grid.cell(
          text()[ #emph[#description] ],
        ),
        grid.cell(
          // par()[
          //   // #link(home_page_url)[Product Page]

          // ],
          list(
            [#link(home_page_url)[Product Page]],
            [#link(home_page_url)[ Datasheet]],
          ),
        ),
      ),
    ),
  )
  pad(
    top: 0em,
  )[
    #doc
  ]
}
