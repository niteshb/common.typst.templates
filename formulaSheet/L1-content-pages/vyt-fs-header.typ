#import "../vyt-fs-page-dimesions.typ": *
#import "../vyt-fs-background-graphics.typ": *
#import "../vyt-fs-heading-titles.typ": *

#let bg-header-info = (
  chapter-rect: (
    // Size Parameters
    width: 340mm, 
    height: 0mm,
    font-size: 30pt,
    font: "Cambria",
    //font: "libertinus serif",
    weight: 650,
    inset: 5mm,
    // Shape Parameters
    radius: 3mm,
    // Position Parameters
    dx: -bg-content-margin,
    dy: 1mm,
    // Style Parameters
    stroke: 0pt + color.hsv(10deg, 0%, 0%),
    text-fill: color.hsl(180deg, 100%, 20%),
    shape-fill: none,//color.orange,
  ),
  title-rect: (
    // Size Parameters
    width: bg-big-rect-width, 
    height: 28mm,
    font-size: 62pt,
    inset: 4mm,
    // Shape Parameters
    radius: 3mm,
    // Position Parameters
    dx: -bg-content-margin,
    dy: 12mm,
    // Style Parameters
    stroke: 0pt + color.hsv(10deg, 0%, 0%),
    text-fill: color.hsl(180deg, 100%, 20%),
    shape-fill: none,//color.hsv(320deg, 100%, 100%),
  ),
)

#let content-page-header() = {
  let unit = current-unit-title()
  let chapter = current-level-title-before(chapter-level)
  let section = current-level-title-after(section-level)

  let chapter-rect-obj = rect(
    fill: bg-header-info.chapter-rect.shape-fill,
    inset: bg-header-info.chapter-rect.inset,
    radius: bg-header-info.chapter-rect.radius,
    width: bg-header-info.chapter-rect.width,
    stroke: bg-header-info.chapter-rect.stroke,
    align(left, 
      text(
        [#chapter], 
        font: bg-header-info.chapter-rect.font,
        size: bg-header-info.chapter-rect.font-size,
        weight: bg-header-info.chapter-rect.weight,
        bg-header-info.chapter-rect.text-fill,
      )
    ),
  )
  let chapter-rect-height = measure(chapter-rect-obj).height
  place(
    chapter-rect-obj,
    dx: bg-header-info.chapter-rect.dx,
    dy: bg-header-info.chapter-rect.dy,
  )

  let title-rect-obj = rect(
    fill: bg-header-info.title-rect.shape-fill,
    inset: bg-header-info.title-rect.inset,
    radius: bg-header-info.title-rect.radius,
    width: bg-header-info.title-rect.width,
    height: bg-header-info.title-rect.height,
    stroke: bg-header-info.title-rect.stroke,
    align(center + horizon, 
      text(
        [*#section*], 
        size: bg-header-info.title-rect.font-size,
        bg-header-info.title-rect.text-fill,
      )
    ),
  )
  let title-rect-width = measure(title-rect-obj).width

  place(
    title-rect-obj,
    dx: bg-content-width - bg-header-info.title-rect.width + bg-content-margin,
    dy: bg-header-info.title-rect.dy,
  )
}

