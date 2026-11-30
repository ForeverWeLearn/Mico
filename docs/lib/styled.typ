#import "styles.typ": STYLES, current-style
#import "components.typ": *


#let styled(doc) = {
  let s = current-style.get()

  set page(
    width: s.text.body * 100,
    height: auto,
    margin: (x: s.text.body * 8, y: s.text.body * 8),
    fill: s.color.background,
  )

  set text(
    font: s.font.text,
    size: s.text.body,
    weight: s.weight.base,
    fill: s.color.text,
  )
  show strong: set text(weight: s.weight.bold)
  set strike(stroke: s.unit.stroke, extent: s.unit.spacing / 4)

  set par(leading: s.leading.body, spacing: s.leading.body * 3)

  set table(
    stroke: (x, y) => if y == 0 { 1pt + s.color.table-header } else if y == 1 { (top: 1pt + s.color.table-header) },
    fill: (x, y) => if y == 0 { s.color.table-header } else { s.color.background },
    align: (x, y) => center + horizon,
    inset: s.unit.spacing,
  )
  show table: it => block(
    breakable: false,
    radius: s.unit.radius,
    stroke: s.unit.stroke + s.color.stroke,
    clip: true,
    it,
  )
  show table.cell.where(y: 0): set text(fill: s.color.background, weight: s.weight.bold)

  // show container: it => container(style: s)

  doc
}
