
#import "vyt-fs-layout.typ": *

#let page-number-rect = (
  // Size Parameters
  width: 33mm, 
  height: 0mm,
  font-size: 24pt,
  inset: 4mm,
  // Shape Parameters
  radius: 3mm,
  // Position Parameters
  dx: -bg-content-margin,
  dy: 1mm,
  // Style Parameters
  stroke: none,//1pt + color.hsv(10deg, 0%, 0%),
  text-fill: color.hsl(0deg, 0%, 40%),//(127, 255, 51)
  shape-fill: none,//color.hsv(320deg, 100%, 100%),
)

#let page-header-page-numbering() = {
  let page-number-current = counter(page).display()
  let page-number-total = counter(page).final().first()
  let page-number-rect-obj = rect(
    fill: page-number-rect.shape-fill,
    inset: page-number-rect.inset,
    radius: page-number-rect.radius,
    width: page-number-rect.width,
    stroke: page-number-rect.stroke,
    align(right, 
      text(
        [#page-number-current/#page-number-total], 
        size: page-number-rect.font-size,
        page-number-rect.text-fill,
      )
    ),
  )
  let page-number-rect-width = measure(page-number-rect-obj).width

  place(
    page-number-rect-obj,
    dx: bg-content-width - page-number-rect-width + bg-content-margin,
    dy: 1mm,
  )
}
