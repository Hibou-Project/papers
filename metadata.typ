//-------------------------------------
// Document options
//
#let option = (
  type: "Final",
  lang: "en",
)
//-------------------------------------
// Optional generate titlepage image
//
#import "@preview/fractusist:0.1.1": * // only for the generated images

//-------------------------------------
// Metadata of the document
//
#let doc = (
  title: [*Hibou Project*],
  subtitle: [_Detect, Locate, Identify UAV Drones_],
  logos: (
    tp_topleft: image("resources/img/Esiea_noir.png", height: 2.5cm),
    tp_main: image("resources/img/hibou.png", width: 69%),
    header: image("resources/img/Esiea_noir.png", width: 2.5cm),
  ),
  authors: (
    (
      name: "N. BADIN",
      abbr: "N.B",
      email: "nbadin@et.esiea.fr",
    ),
    (
      name: "A. DERACHE",
      abbr: "A.D",
      email: "aderache@et.esiea.fr",
    ),
    (
      name: "P. GOUBAUD",
      abbr: "P.G",
      email: "pgoubaud@et.esiea.fr",
    ),
    (
      name: "T. DURAND",
      abbr: "T.D",
      email: "tidurand@et.esiea.fr",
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
    url: "https://www.linkedin.com/in/rexy74/",
    prof: "REY Richard",
    class: [4A],
    semester: "Spring Semester 2026",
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
