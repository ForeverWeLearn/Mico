#import "appearance.typ": STYLE, current-style, current-theme, inspect-mode
#import "components.typ": *


#let styled(doc) = context {
  let style = current-style.get()
  let theme = current-theme.get()
  let insp = inspect-mode.get()

  set page(
    width: style.unit.block * 30,
    height: auto,
    margin: (x: style.unit.block * 3, y: style.unit.block * 3),
    fill: theme.color.background,
    background: if insp {
      grid(
        columns: (style.unit.block,) * 30,
        rows: (style.unit.block,) * 60,
        stroke: 0.5pt + theme.color.text.transparentize(95%),
      )
    },
  )

  set text(
    font: style.font.text,
    size: style.text.body,
    weight: style.weight.base,
    fill: theme.color.text,
  )
  show strong: set text(weight: style.weight.bold)
  set strike(stroke: style.unit.stroke, extent: style.unit.spacing / 4)
  set highlight(radius: style.unit.radius * 0.5, extent: style.unit.spacing * 0.2)

  set par(leading: style.leading.body, spacing: style.leading.body * style.paragraph-spacing-multiple)

  set table(
    rows: (style.unit.block, auto),
    stroke: (x, y) => if y == 0 { 1pt + theme.color.table-header } else if y == 1 {
      (top: 1pt + theme.color.table-header)
    },
    fill: (x, y) => if y == 0 { theme.color.table-header } else { theme.color.background },
    align: (x, y) => center + horizon,
    inset: style.unit.spacing,
  )
  show table: it => block(
    breakable: false,
    radius: style.unit.radius,
    stroke: style.unit.stroke + theme.color.stroke,
    clip: true,
    it,
  )
  show table.cell.where(y: 0): set text(fill: theme.color.background, weight: style.weight.bold)

  doc
}
