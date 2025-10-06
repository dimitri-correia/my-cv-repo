#import "theme.typ": theme
#import "@preview/fontawesome:0.5.0": fa-icon, fa-stack

#let fa-icon-factory() = {
  return (icon, solid: false, size: 14pt) => {
    let icon-args = (icon, (solid: solid, fill: theme.at("primary-accent-color"), size: size))
    fa-stack(icon-args) + text(" ", size: size)
  }
}

#let make-pill(body) = {
  let inner = box(body, ..theme.at("aside-pill-box-inner"))
  let outer = pad(inner, ..theme.at("aside-pill-pad"))
  box(outer)
}

#let make-aside-grid(columns: none, align: (center + horizon, left + horizon), ..contents) = {
  if columns == none or columns == 2 {
    columns = (auto, 2fr)
  } else if columns == 3 {
    columns = (theme.at("aside-grid-first-column-width"), auto, 1fr)
  }
  grid(columns: columns, column-gutter: 0.6em, row-gutter: 0.7em, align: align, ..contents)
}

#let make-main-content-block(title, body, supplement: none) = {
  title = heading(title, level: 3)

  let rhs-top = grid(
    columns: (auto, 1fr),
    align: (left, right + horizon),
    title,
    [
      #set text(size: 9pt, weight: "medium", fill: theme.at("faint-text-color"))
      #supplement
    ],
  )
  return [
    #rhs-top
    #v(-0.6em)
    #set par(justify: true)
    #body
  ]
}

#let make-main-content-block-with-timeline(
  start-date,
  end-date,
  title,
  body,
  supplement: none,
  timeline-width: 0.3cm,
  timeline-line-gap: 9pt,
  timeline-stroke: (thickness: 0.5pt, cap: "butt", dash: "solid"),
) = {
  body = make-main-content-block(title, body, supplement: supplement)
  let cells = (
    grid.cell(start-date, colspan: 3, align: top),
    grid.cell(body, rowspan: 4),
    [],
    grid.cell([], stroke: timeline-stroke),
    [],
    grid.cell(end-date, colspan: 3, align: top),
    [],
  )
  grid(
    columns: (timeline-width / 2, 0pt, timeline-width / 2, 1fr),
    rows: (1em, auto, 1em),
    column-gutter: 1em,
    row-gutter: (timeline-line-gap, timeline-line-gap, 0em),
    align: (center, center, center, left),
    ..cells
  )
}

#let make-aside-content-block-with-timeline(
  enddate,
  body,
) = {
  set par(justify: true, spacing: 0.5em, leading: 0.3em)
  let cells = (
    // 1 row => 3 for timeline + 2 for content = 6 cells
    grid.cell([#enddate], colspan: 3, align: center),
    grid.cell([], colspan: 2),
  )
  let currdate = enddate
  for el in body {
    currdate = currdate - 1
    let when = el.at(0)
    let where = el.at(1)
    let what = el.at(2)
    cells += (
      // timeline cells
      grid.cell([]),
      grid.cell([], stroke: (thickness: 0.5pt, cap: "butt", dash: "solid")),
      grid.cell([]),
      // content cells
      grid.cell(when),
      grid.cell(where),
    )
    for el in what {
      cells += (
        // timeline cells
        grid.cell([]),
        grid.cell([], stroke: (thickness: 0.5pt, cap: "butt", dash: "solid")),
        grid.cell([]),
        // content cells
        grid.cell(el, colspan: 2, breakable: true),
      )
    }
    cells += (
      grid.cell([#currdate], colspan: 3, align: center),
      grid.cell([], colspan: 2),
    )
  }
  grid(
    columns: (2pt, 0pt, 2pt, 1fr, 1fr),
    rows: 1.2em,
    column-gutter: 0.5em,
    align: (center, center, center, left),
    ..cells
  )
}
