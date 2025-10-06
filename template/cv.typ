#import "theme.typ": theme

#let dimdim-cv(pages-content: ()) = {
  set page(paper: "a4", margin: 0pt)
  set text(..theme.at("base-text"))

  let _aside-heading(it) = {
    if it.level == 1 {
      set align(center)
      set text(..theme.at("aside-name-text"))
      it
    } else if it.level == 2 {
      set text(..theme.at("aside-heading-text"))
      (
        box(it)
          + box(
            context {
              let size = measure(it)
              let a = here().position()
              let start = a.x + size.width
              let left-over-space = theme.at("aside-width") - theme.at("margin") - size.width
              let gap = theme.at("aside-heading-line-gap")
              let stroke-line = (
                paint: theme.at("aside-heading-text").fill,
                thickness: theme.at("aside-heading-line-thickness"),
                cap: "butt",
              )
              let stroke-line-end = (
                paint: theme.at("aside-heading-text").fill,
                thickness: theme.at("aside-heading-line-thickness"),
                cap: "round",
              )
              let _line = line(start: (gap, 0%), length: left-over-space - gap, stroke: stroke-line)
              let _boxed-line = box(_line, height: size.height)
              let _line2 = line(start: (gap, 0%), length: 0pt, stroke: stroke-line-end)
              let _boxed-line2 = box(_line2, height: size.height)
              align(_boxed-line + _boxed-line2, horizon)
            },
            width: 0pt,
          )
      )
    } else {
      alert("Invalid heading level: " + it.level)
    }
  }

  let _main-heading(it) = {
    if it.level == 2 {
      set text(..theme.at("main-heading-text"))
      (
        box(it)
          + box(
            context {
              let size = measure(it)
              let a = here().position()
              let start = a.x + size.width
              let left-over-space = page.width - theme.at("aside-width") - theme.at("margin") - size.width
              let gap = theme.at("aside-heading-line-gap")
              let stroke-line = (
                paint: theme.at("aside-heading-text").fill,
                thickness: theme.at("aside-heading-line-thickness"),
                cap: "butt",
              )
              let stroke-line-end = (
                paint: theme.at("aside-heading-text").fill,
                thickness: theme.at("aside-heading-line-thickness"),
                cap: "round",
              )
              let _line = line(start: (gap, 0%), length: left-over-space - gap, stroke: stroke-line)
              let _boxed-line = box(_line, height: size.height)
              let _line2 = line(start: (gap, 0%), length: 0pt, stroke: stroke-line-end)
              let _boxed-line2 = box(_line2, height: size.height)
              align(_boxed-line + _boxed-line2, horizon)
            },
            width: 0pt,
          )
      )
    } else if it.level == 3 {
      set text(..theme.at("main-subheading-text"))
      it
    } else {
      alert("Invalid heading level: " + it.level)
    }
  }

  let wrap-aside(aside, side) = {
    let _aside-inset = (top: theme.at("margin"), bottom: theme.at("margin"))
    if side == "right" {
      _aside-inset.right = theme.at("margin")
      _aside-inset.left = theme.at("gutter-margin")
    } else if side == "left" {
      _aside-inset.right = theme.at("gutter-margin")
      _aside-inset.left = theme.at("margin")
    } else {
      alert("Side not left nor right")
    }
    let _aside = [
      #set text(..theme.at("aside-text"))
      #show heading: _aside-heading
      #aside
    ]
    block(
      inset: _aside-inset,
      width: theme.at("aside-width"),
      height: 100%,
      fill: theme.at("aside-background-color"),
      _aside,
    )
  }

  let wrap-main(main, aside-side) = {
    let _main-inset = (top: theme.at("margin"), bottom: theme.at("margin"))
    if aside-side == "right" {
      _main-inset.left = theme.at("margin")
      _main-inset.right = theme.at("gutter-margin")
    } else if aside-side == "left" {
      _main-inset.left = theme.at("gutter-margin")
      _main-inset.right = theme.at("margin")
    } else if aside-side == none {
      _main-inset.left = theme.at("margin")
      _main-inset.right = theme.at("margin")
    }
    let _main = [
      #set text(..theme.at("main-text"))
      #show heading: set block(above: 1em)
      #show heading: _main-heading
      #main
    ]
    block(inset: _main-inset, width: 100%, height: 100%, fill: none, _main)
  }

  let final-contents = ()
  for (index, entry) in pages-content.enumerate() {
    let grid-contents = ()
    if type(entry) == dictionary {
      assert(entry.at("main", default: none) != none, message: "Main content must be provided in the dictionary entry")
    }
    if type(entry) == content {
      grid-contents.push(grid.cell(wrap-main(entry, none), rowspan: 2))
    } else if type(entry) == dictionary and entry.len() == 1 {
      grid-contents.push(grid.cell(wrap-main(entry.at("main"), none), rowspan: 2))
    } else if type(entry) == dictionary {
      if entry.at("left", default: none) != none {
        grid-contents += (
          wrap-aside(entry.at("left"), "left"),
          grid.vline(stroke: theme.at("gutter-stroke")),
          wrap-main(entry.at("main"), "left"),
        )
      } else if entry.at("right", default: none) != none {
        grid-contents += (
          wrap-main(entry.at("main"), "right"),
          grid.vline(stroke: theme.at("gutter-stroke")),
          wrap-aside(entry.at("right"), "right"),
        )
      } else {
        panic("No aside (right/left) found in page " + (index + 1))
      }
    } else {
      panic("Invalid entry type in pages-content: " + type(entry))
    }
    if index != 0 {
      final-contents.push(pagebreak())
    }
    final-contents.push(grid(columns: 2, ..grid-contents))
  }

  [
    #set text(..theme.at("base-text"))
    #final-contents.join()
  ]
}
