#import "appearance.typ": STYLE, current-style, current-theme, design-mode
#import "widgets.typ": *


#let template(doc) = context {
  let style = current-style.get()
  let theme = current-theme.get()
  let design = design-mode.get()

  set page(
    width: style.unit.block * 32,
    height: auto,
    margin: (x: style.unit.block * 3, y: style.unit.block * 3),
    fill: theme.color.background,
    background: if design {
      grid(
        columns: (style.unit.block,) * 30,
        rows: (style.unit.block,) * 60,
        stroke: 0.5pt + theme.color.text.transparentize(95%),
      )
    },
  )

  set text(
    font: style.font.text,
    size: style.text.body.size,
    weight: style.weight.base,
    fill: theme.color.text,
  )
  // show text: it => (style.text.body.case)(it)
  show strong: set text(weight: style.weight.bold)
  set strike(stroke: style.unit.stroke, extent: style.text.body.size * 0.25)
  set highlight(
    radius: style.unit.radius * 0.5,
    extent: style.text.body.size * 0.25,
    fill: theme.color.primary.transparentize(40%),
  )
  set underline(offset: style.text.body.size * 0.5, stroke: style.unit.stroke * 1.5 + theme.color.primary)

  set par(leading: style.text.body.leading, spacing: style.text.body.spacing)

  show heading: set text(size: style.text.heading.size, weight: style.weight.bold)
  show heading: set block(below: style.unit.block)
  show heading: set underline(
    offset: style.text.heading.size * 0.25,
    stroke: style.unit.stroke * 2 + theme.color.primary,
  )
  show heading: it => (style.text.heading.case)(it)

  set table(
    rows: (style.unit.block, auto),
    stroke: (x, y) => if y == 0 { 1pt + theme.color.primary } else if y == 1 {
      (top: 1pt + theme.color.primary)
    },
    fill: (x, y) => if y == 0 { theme.color.primary } else { theme.color.background },
    align: (x, y) => center + horizon,
    inset: style.unit.spacing,
  )
  show table: it => block(
    breakable: false,
    radius: style.unit.radius + style.unit.stroke,
    stroke: style.unit.stroke + theme.color.stroke,
    clip: true,
    it,
  )
  show table.cell.where(y: 0): set text(fill: theme.color.background, weight: style.weight.bold)
  show table.cell.where(y: 0): it => (style.text.heading.case)(it)

  doc
}
