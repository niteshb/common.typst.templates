
#import "@preview/umbra:0.1.1": shadow-path
#import "vyt-fs-layout.typ": *

#let bg-stroke = (
  thickness: 5pt,
  paint: color.hsv(0deg, 0%, 100%),
)
#let bg-stroke-punch-circles = (
  thickness: 4pt,
  paint: color.hsv(0deg, 0%, 100%),
)
#let bg-stroke-dashed = (
  thickness: 4pt,
  paint: color.hsv(0deg, 0%, 100%),
  dash: (20pt, 11pt, "dot", 11pt)
)
//#let bg-stroke = 1pt + color.hsv(0deg, 100%, 95%)



#let bg-punch-circles-shadow = (
  paint: gradient.radial(
    (gray.transparentize(100%), 0%),
    (gray.transparentize(100%), 40%),
    (gray.transparentize(0%), 67%),
    (gray.transparentize(100%), 95%),
    (gray.transparentize(100%), 100%),
  ),
  dr: 10pt,
)

#let bg-graphics = [
  #place( // background image
    image(
      "assets/a2.png",
      height: page-height,
      width: 30%,
      fit: "stretch",
      scaling: "smooth",
    ),
  )
  #place( // top punch circle shadow
    circle(
      radius: bg-punch-circles-radius + bg-punch-circles-shadow.dr,
      fill: bg-punch-circles-shadow.paint,
    ),
    dy: page-mid-y - bg-punch-circles-half-gap - bg-punch-circles-shadow.dr,
    dx: bg-punch-circles-x - bg-punch-circles-shadow.dr
  )
  #place( // top punch circle
    circle(
      radius: bg-punch-circles-radius,
      stroke: bg-stroke-punch-circles,
      //stroke: 0.1pt+white,
    ),
    dy: page-mid-y - bg-punch-circles-half-gap,
    dx: bg-punch-circles-x
  )
  #place( // bottom punch circle shadow
    circle(
      radius: bg-punch-circles-radius + bg-punch-circles-shadow.dr,
      fill: bg-punch-circles-shadow.paint,
    ),
    dy: page-mid-y + bg-punch-circles-half-gap - 2 * bg-punch-circles-radius - bg-punch-circles-shadow.dr,
    dx: bg-punch-circles-x - bg-punch-circles-shadow.dr,
  )
  #place( // bottom punch circle
    circle(
      radius: bg-punch-circles-radius,
      stroke: bg-stroke-punch-circles,//1pt + color.hsv(130deg, 100%, 90%),
    ),
    dy: page-mid-y + bg-punch-circles-half-gap - 2 * bg-punch-circles-radius,
    dx: bg-punch-circles-x,
  )
  #place( // mid y line in punch hole margin
    line(
      length: bg-punch-margin-width,
      stroke: bg-stroke-dashed,
    ),
    dy: page-mid-y,
  )
  #place( // top punch hole margin vertical line
    line(
      length: page-mid-y,
      angle: 90deg,
      stroke: bg-stroke-dashed,//1pt + color.hsv(300deg, 100%, 95%),
    ),
    dx: bg-punch-margin-width,
  )
  #place( // bottom punch hole margin vertical line
    line(
      length: page-mid-y,
      angle: 90deg,
      stroke: bg-stroke-dashed,//1pt + color.hsv(130deg, 100%, 90%),
    ),
    dx: bg-punch-margin-width,
    dy: page-mid-y,
  )
  #place( // Big Content Rectangle Outer Shadow
    shadow-path(
      (bg-big-rect-shadow-start, bg-big-rect-shadow-start),
      (bg-big-rect-shadow-start, bg-big-rect-shadow-end-y),
      (bg-big-rect-shadow-end-x, bg-big-rect-shadow-end-y),
      (bg-big-rect-shadow-end-x, bg-big-rect-shadow-start), 
      closed: true,
      shadow-color: black,
      transparency: 80%,
      shadow-radius: 7pt,
    ),
    dx: bg-big-rect-x,
    dy: bg-big-rect-y,
  )
  #place( // Big Content Rectangle Inner Shadow
    shadow-path(
      (bg-big-rect-shadow-end-x, bg-big-rect-shadow-start),
      (bg-big-rect-shadow-end-x, bg-big-rect-shadow-end-y),
      (bg-big-rect-shadow-start, bg-big-rect-shadow-end-y),
      (bg-big-rect-shadow-start, bg-big-rect-shadow-start),
      closed: true,
      shadow-color: black,
      transparency: 80%,
      shadow-radius: 7pt,
    ),
    dx: bg-big-rect-x,
    dy: bg-big-rect-y,
  )
  #place( // Big Content Rectangle
    rect(
      width: bg-big-rect-width,
      height: bg-big-rect-height,
      stroke: bg-stroke,
    ),
    dx: bg-big-rect-x,
    dy: bg-big-rect-y,
  )
  #place( // Content Rectangle
    rect(
      width: bg-content-width,
      height: bg-content-height,
      stroke: 0pt + color.hsv(300deg, 100%, 95%),
    ),
    dx: bg-content-x,
    dy: bg-content-y,
  )
]

