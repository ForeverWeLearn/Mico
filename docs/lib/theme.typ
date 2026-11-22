#import "themes.typ": default-theme


#let themed(t: default-theme, doc) = {
  set page(
    width: t.unit.x * 88,
    height: auto,
    margin: (x: t.unit.x * 8, y: t.unit.y * 2),
    fill: t.color.bg,
  )

  set text(
    font: t.font.family.text,
    size: t.font.size.md,
    weight: t.font.weight.normal,
    fill: t.color.fg,
  )
  show strong: set text(weight: t.font.weight.bold)
  set strike(stroke: t.thickness.stroke, extent: t.unit.x / 4)

  set par(leading: t.leading.md, spacing: t.leading.md * 3)

  set table(
    stroke: (x, y) => if y == 0 { 1pt + t.color.fg } else if y == 1 { (top: 1pt + t.color.fg) },
    fill: (x, y) => if y == 0 { t.color.fg } else { t.color.bg },
    align: (x, y) => center + horizon,
    inset: t.unit.x,
  )
  show table: it => block(
    breakable: false,
    radius: t.radius.base,
    stroke: t.thickness.stroke + t.color.stroke,
    clip: true,
    it,
  )
  show table.cell.where(y: 0): set text(fill: t.color.bg, weight: t.font.weight.bold)

  doc
}

