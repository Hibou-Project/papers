#import "@preview/hei-synd-report:0.1.1": *
#import "/metadata.typ": *
#import "work/template.typ": work
#show link: underline
#pagebreak()


= Work Status

This section shows the work that has been achieved or is in progress since the beginning of the year. Status written as
"Done" means that the feature has been developed/added successfully and only minor changes could occur. Otherwise it's
written "WIP", Work in Progress, the feature is under heavy development.

#set table(
  stroke: 0.1em,
  gutter: 0em,
  fill: (x, y) => if x == 0 or y == 0 { white },
  inset: (right: 1.5em),
)

#show table.cell: it => {
  if it.x < 2 and it.y == 0 {
    strong(it)
  } else if it.body == [] {
    // Replace empty cells with 'N/A'
    pad(..it.inset)[_N/A_]
  } else {
    it
  }
}

#let done = table.cell(
  fill: green.lighten(60%),
)[Done]
#let wip = table.cell(
  fill: orange.lighten(60%),
)[WIP]
#let later = table.cell(
  fill: red.lighten(60%),
)[Later]

#table(
  columns: (3fr, 1fr),
  [Task], [Status],
  [Set up #link("https://github.com/PST4Hibou")[Github] repositaaaory for the Hibou Project], done,
  [Set up #link("https://bw.esiea.fr")[Bitwarden] vault], done,
  [Set up #link("https://huggingface.co/Hibou-Foundation")[Hugging Face] profile], done,
  [Set up Documentation: #link("https://pst4hibou.github.io/documentation/")[Hibou-Documentation] ], done,
  [Write main code base structure (server part)], done,
  [Integration of AVIO-I2 Dante], done,
  [Read audio stream over ethernet with GStreamer], done,
  [Set up debug environment for development], done,
  [Added CLI to the Hibou-Server], done,
  [Integration of Hikvision PTZ camera into the project], done,
  [Audio drone recognition AI], wip,
  [Computer vision], wip,
  [Drone tracking by camera], wip,
  [Dataset creation for computer vision], wip,
  [Dataset for audio AI], wip,
)


#show: work.with(
  title: "Write main code base structure",
  description: "Made the thing hard",
  status: "wip",
)

#show: work.with(
  title: "Write main code base structure",
  description: "Made the thing hard",
  status: "done",
)
