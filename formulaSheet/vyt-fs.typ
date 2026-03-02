#import "@preview/shadowed:0.3.0": shadow
#import "@preview/umbra:0.1.1": shadow-path
#import "vyt-fs-states.typ": *
#import "vyt-fs-page-dimesions.typ": *
#import "vyt-fs-layout.typ": *
#import "vyt-fs-background-graphics.typ": *
#import "vyt-fs-page-number.typ": *
#import "L1-content-pages/vyt-fs-header.typ": *
#import "L1-content-pages/vyt-fs-footer.typ": *

#let vy-template-formulaSheet(doc, domain: none, unit: none) = {
  vyt-fs-domain.update(domain)
  vyt-fs-unit.update(unit)
  set page(
    height: page-height, 
    width: page-width, 
    margin: (
      left: bg-content-left-margin-wrt-page,
      right: bg-content-right-margin-wrt-page,
      top: bg-content-top-margin-wrt-page,
      bottom: bg-content-bottom-margin-wrt-page,
    ),
    background: bg-graphics,
    footer-descent: 0mm,
  )
  set text(
    size: 28pt,
    //font: "Cambria",
    fill: color.hsl(0deg, 0%, 50%),
  )
  
  show math.equation: set text(
    fill: color.hsl(220deg, 100%, 18%)
  )

  show heading.where(level: 1): it => { // Level 1: Chapters
    set align(center)
    set text(size: 44pt, fill: color.red)
    if(counter(page).get().first() > 1) {
      pagebreak()
    }
    is-chapter-title-page.update(true)
    set page(
      //background: none,
      header: page-header-page-numbering(),
      footer: [],
    )
    place(
      rect(
        align(center + horizon,
          text(
            it,
            size: 60pt,
            fill: color.hsl(0deg, 100%, 100%, 100%)
          ),
        ),
        width: 100%, 
        height: 10%, 
        stroke: 1pt + color.black,
        radius: 15pt,
        fill: color.hsl(194.21deg, 96.61%, 23.14%)
      ),
      dy: 12cm,
    )
    //pagebreak()
    //is-chapter-title-page.update(false)
  }

  show heading.where(level: 2): it => { // Level 2: Section
    //set align(center)
    //set text(size: 40pt, fill: color.green)
    pagebreak()
    is-chapter-title-page.update(false)
  }

  show heading.where(level: 3): it => { // Level 3: SubSection
    set text(
      size: 32pt, 
      fill: color.hsl(0deg, 100%, 40%), 
      weight: "bold"
    )
    it
  }

  show heading.where(level: 4): it => { // Level 4: SubSubSection
    set text(
      size: 30pt, 
      fill: color.hsl(180deg, 100%, 20%)
    )
    it
  }

  show heading.where(level: 5): it => { // Level 5: SubSubSubSection
    set text(
      size: 28pt, 
      fill: color.hsl(270deg, 100%, 30%)
    )
    it
  }

  show heading.where(level: 6): it => { // Level 5: SubSubSubSection
    set text(
      size: 28pt, 
      fill: color.hsl(270deg, 100%, 30%)
    )
    it
  }

  set par(justify: true)
  set page(
    header: context {
      page-header-page-numbering()
      //if(is-chapter-title-page.get() != true) {
        content-page-header()
      //}
      //[==== is-chapter-title-page:  #is-chapter-title-page.get()]
    },
    footer: context {
      content-page-footer()
    },
  )
  doc
}
