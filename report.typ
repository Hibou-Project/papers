#import "@preview/hei-synd-report:0.1.1": *
#import "/metadata.typ": *
#import "/tail/bibliography.typ": *
#import "/tail/glossary.typ": *
#show: make-glossary
#register-glossary(entry-list)

//-------------------------------------
// Template config
//
#show: report.with(
  option: option,
  doc: doc,
  date: date,
  tableof: tableof,
)

//-------------------------------------
// Global style
//-------------------------------------
#set par(
  justify: true,
)

//-------------------------------------
// Content
//

#include "/head/summary.typ"

#toc()

#include "/main/01-intro.typ"
#include "/main/02-team-organisation.typ"
#include "/main/03-project-structure.typ"
#include "/main/04-work-status.typ"
#include "/main/05-computer-vision.typ"
#include "/main/06-audio-ai.typ"
#include "/main/07-data-acquisition.typ"
#include "/main/08-tracking-decision.typ"
#include "/main/09-future-work.typ"
#include "/main/10-conclusion.typ"
#include "/main/hardware/main.typ"
#include "/main/members/01-Nicolas-Badin.typ"
#include "/main/members/02-Adrien-Derache.typ"
#include "/main/members/03-Timothé-Durand.typ"
#include "/main/members/04-Pierre-Goubaud.typ"

#heading(numbering: none, outlined: false)[] <sec:end>

//-------------------------------------
// Glossary
//
// #make_glossary(gloss: gloss, title: i18n("gloss-title"))

//-------------------------------------
// Bibliography
//
// #make_bibliography(bib: bib, title: i18n("bib-title"))

//-------------------------------------
// Annexes
//
#if appendix == true {
  [
    #pagebreak()
    #counter(heading).update(0)
    #set heading(numbering: "A")
    = #i18n("annex-title") <sec:appendix>
    //#include "/tail/a-annex.typ"
  ]
}

//-------------------------------------
// Appendices
//
#if appendix == true {
  [
    #pagebreak()
    #counter(heading).update(0)
    #set heading(numbering: "A")
    = #i18n("appendix-title") <sec:appendix>
    //#include "/tail/a-appendix.typ"
  ]
}
