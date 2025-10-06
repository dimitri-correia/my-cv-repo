#let _primary-accent-color = rgb("#20037f")
#let _secondary-accent-color = rgb("#115484")
#let _primary-text-color = rgb("#000000")
#let _secondary-text-color = rgb("#333333")
#let _faint-text-color = rgb("#666666")
#let _aside-background-color = rgb("#e7e7e7")

#let theme = (
  margin: 0.5cm,
  main-text: (size: 10pt, style: "normal", weight: "regular", fill: _primary-text-color),
  base-text: (size: 10pt, style: "normal", weight: "medium", fill: _primary-text-color),
  main-heading-text: (size: 12pt, weight: "semibold", fill: _primary-accent-color),
  main-subheading-text: (size: 10.5pt, weight: "semibold", fill: _primary-text-color),
  aside-side: "left",
  primary-accent-color: _primary-accent-color,
  secondary-accent-color: _secondary-accent-color,
  primary-text-color: _primary-text-color,
  secondary-text-color: _secondary-text-color,
  faint-text-color: _faint-text-color,
  aside-width: 7cm,
  aside-background-color: _aside-background-color,
  aside-name-text: (weight: "semibold", size: 20pt, style: "normal", fill: _secondary-accent-color),
  aside-text: (weight: "medium", size: 10pt, style: "normal", fill: _secondary-text-color),
  aside-grid-first-column-width: 20pt,
  aside-short-description-text: (weight: "semibold", size: 12pt, style: "normal", fill: _secondary-text-color),
  aside-heading-text: (weight: "semibold", size: 13pt, style: "normal", fill: _secondary-accent-color),
  aside-heading-line-gap: 10pt,
  aside-heading-line-thickness: 2pt,
  aside-pill-box-inner: (
    fill: _aside-background-color.lighten(75%),
    outset: 3.5pt,
    radius: 4pt,
    stroke: 0.75pt + _aside-background-color.darken(25%),
  ),
  aside-pill-pad: (x: 5pt, y: 3pt),
  gutter-stroke: none,
  gutter-margin: 0.5cm,
)
