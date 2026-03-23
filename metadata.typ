//-------------------------------------
// Document options
//
#let option = (
  // type: "final",
  type: "Final",
  lang: "en",
  //lang : "de",
  //lang : "fr",
)
//-------------------------------------
// Optional generate titlepage image
//
#import "@preview/fractusist:0.1.1": * // only for the generated images

#let titlepage_logo = dragon-curve(
  12,
  step-size: 10,
  stroke-style: stroke(
    //paint: gradient.linear(..color.map.rocket, angle: 135deg),
    paint: gradient.radial(..color.map.rocket),
    thickness: 3pt,
    join: "round",
  ),
  height: 10cm,
)

//-------------------------------------
// Metadata of the document
//
#let doc = (
  title: [*Hibou Project*],
  subtitle: [_Detect, Locate, Identify UAV Drones_],
  url: "https://synd.hevs.io",
  logos: (
    tp_topleft: image("resources/img/Esiea_noir.png", height: 2.5cm),
    tp_main: image("resources/img/hibou.png", width: 69%),
    header: image("resources/img/Esiea_noir.png", width: 2.5cm),
  ),
  authors: (
    (
      name: "Nicolas BADIN",
      abbr: "N.B",
      email: "nbadin@et.esiea.fr",
      url: "https://synd.hevs.io",
    ),
    (
      name: "Adrien DERACHE",
      abbr: "A.D",
      email: "aderache@et.esiea.fr",
      url: "https://synd.hevs.io",
    ),
    (
      name: "Pierre GOUBAUD",
      abbr: "P.G",
      email: "pgoubaud@et.esiea.fr",
      url: "https://synd.hevs.io",
    ),
  ),
  school: (
    name: "ESIEA",
    major: "Cybersecurity Engineering",
    orientation: "LAVAL",
    url: "https://esiea.fr",
  ),
  course: (
    name: "PST",
    url: "https://course.hevs.io/did/eda-docs/",
    prof: "REY Richard",
    class: [4A],
    semester: "Spring Semester 2025",
  ),
  keywords: ("Typst", "ESIEA", "Cyber", "security", "drone Engineering", ""),
  version: "v1.0.0",
)

#let date = datetime.today()

//-------------------------------------
// Settings
//
#let tableof = (
  toc: false,
  tof: false,
  tot: false,
  tol: false,
  toe: false,
  maxdepth: 3,
)

#let gloss = true
#let annex = false
#let appendix = false
#let bib = (
  display: true,
  path: "/tail/bibliography.bib",
  style: "ieee", //"apa", "chicago-author-date", "chicago-notes", "mla"
)
