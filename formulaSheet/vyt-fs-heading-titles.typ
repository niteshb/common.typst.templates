
#import "vyt-fs-states.typ": *

#let current-level-title(lvl) = context {
  let hBefore = "B:"
  let hAfter = "A:"
  let headings = query(heading.where(level: lvl).after(here()))
  if headings == () {
    hAfter += "[]"
  } else {
    hAfter += headings.first().body
  }

  headings = query(heading.where(level: lvl).before(here()))
  if headings == () {
    hBefore += "[]"
  } else {
    hBefore += headings.last().body
  }
  return hBefore + " " + hAfter
}

#let current-level-title1(lvl) = context {
  let hAfter = ""
  let headings = query(heading.where(level: lvl).after(here()))
  if headings == () {
    hAfter = "A:[]"
    headings = query(heading.where(level: lvl).before(here()))
    if headings == () {
      return "ERROR: No 'Level "+ [#lvl] +"' heading found"
    }
    return headings.last().body
  }
  headings.first().body
}

// use this in footer
#let current-level-title-before(lvl) = context {
  let headings = query(heading.where(level: lvl).before(here()))
  if headings == () {
    return "ERROR: No 'Level "+ [#lvl] +"' heading found before this point."
  }
  return headings.last().body
}

// use this in header
#let current-level-title-after(lvl) = context {
  let headings = query(heading.where(level: lvl).after(here()))
  if headings == () {
    return "ERROR: No 'Level "+ [#lvl] +"' heading found after this point."
  }
  return headings.first().body
}

#let domain-level = -1
#let unit-level = 0
#let chapter-level = 1
#let section-level = 2
#let subsection-level = 3
#let subsubsection-level = 4

#let current-domain-title() = context vyt-fs-domain.get()
#let current-unit-title() = context vyt-fs-unit.get()
