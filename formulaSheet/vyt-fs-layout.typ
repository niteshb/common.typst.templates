#import "vyt-fs-page-dimesions.typ": *

#let bg-punch-circles-radius = 20pt
#let bg-punch-circles-half-gap = 90mm
#let bg-punch-margin-width = 35mm
#let bg-punch-circles-x = bg-punch-margin-width/2 - bg-punch-circles-radius

#let bg-big-rect-x-margin = 7mm
#let bg-big-rect-top-margin = 44mm
#let bg-big-rect-bottom-margin = 28mm

#let bg-big-rect-width = page-width - bg-punch-margin-width - 2 * bg-big-rect-x-margin
#let bg-big-rect-height = page-height - bg-big-rect-top-margin - bg-big-rect-bottom-margin
#let bg-big-rect-x = bg-punch-margin-width + bg-big-rect-x-margin
#let bg-big-rect-y = bg-big-rect-top-margin

#let bg-content-margin = 10mm
#let bg-content-width = bg-big-rect-width - 2*bg-content-margin
#let bg-content-height = bg-big-rect-height - 2*bg-content-margin
#let bg-content-left-margin-wrt-page = bg-big-rect-x + bg-content-margin
#let bg-content-x = bg-content-left-margin-wrt-page
#let bg-content-top-margin-wrt-page = bg-big-rect-y + bg-content-margin
#let bg-content-y = bg-content-top-margin-wrt-page
#let bg-content-right-margin-wrt-page = page-width - bg-content-width - bg-content-x
#let bg-content-bottom-margin-wrt-page = page-height - bg-content-height - bg-content-y

#let bg-footer-bottom-margin = 7mm
#let bg-footer-font-size = 24pt

#let bg-big-rect-bottom-margin-wrt-footer = 5mm
#let bg-big-rect-bottom-margin = bg-big-rect-bottom-margin-wrt-footer

#let bg-big-rect-shadow-start = 0%
#let bg-big-rect-shadow-end-y = 87.85%
#let bg-big-rect-shadow-end-x = 88.32%