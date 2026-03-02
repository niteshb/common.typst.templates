#import "../vyt-fs-page-dimesions.typ": *
#import "../vyt-fs-background-graphics.typ": *
#import "../vyt-fs-heading-titles.typ": *

#let content-page-footer() = {
  let domain = current-domain-title()
  let unit = current-unit-title()
  let chapter = current-level-title-before(chapter-level)
  let section = current-level-title-before(section-level)
  let footer-text = [#domain | #unit | #chapter | #section]
  let footer-rect = rect(
    fill: gradient.linear(
        (color.hsl(180deg, 80%, 90%), 0%),
        (color.hsl(180deg, 0%, 100%), 10%),
        (color.hsl(180deg, 0%, 100%), 15%),
        (color.hsl(180deg, 0%, 90%), 20%),
        (color.hsl(180deg, 0%, 100%), 40%),
        (color.hsl(180deg, 0%, 100%), 100%),
      angle: 90deg,
    ),
    //fill: white,
    inset: 5mm,
    radius: 3mm,
    width: bg-big-rect-width,
    //inset: 0% + 5pt,
    stroke: 1pt + color.hsv(10deg, 0%, 50%),
    align(left, 
      text(
        footer-text, 
        size: bg-footer-font-size,
        color.hsv(10deg, 0%, 20%),
      )
    ),
  )
  let footer-rect-size = measure(footer-rect)
  place(
    footer-rect,
    dx: -bg-content-margin,
    dy: bg-content-bottom-margin-wrt-page - footer-rect-size.height - bg-footer-bottom-margin,
  )
}

#let bg-footer-rect-size = (height: 0mm, width: 0mm)
context {
  bg-footer-rect-size = measure(footer-box("Check"))
}
#let bg-footer-dy = bg-content-bottom-margin-wrt-page - bg-footer-rect-size.height - bg-footer-bottom-margin

