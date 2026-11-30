#import "styles.typ": STYLES
#import "consts.typ": PX
#import "utils.typ": *


#let large(s: STYLES.default, doc) = {
  set text(size: s.text.heading, weight: s.weight.bold)
  set par(leading: s.leading.heading, spacing: s.leading.heading * 2)
  set underline(offset: s.text.heading * 0.25, stroke: s.unit.stroke * 2 + s.color.text)
  doc
}

#let subtext(s: STYLES.default, doc) = {
  set text(fill: s.color.subtext)
  doc
}

#let icon(name, s: STYLES.default, fill: STYLES.default.color.text) = box(
  width: s.text.body,
  height: s.text.body,
  scale(x: s.scale.icon, y: s.scale.icon)[#text(name, font: s.font.icon, fill: fill)],
)

#let color-node(s: STYLES.default, c) = box(
  width: s.unit.block * 0.5,
  height: s.unit.block * 0.5,
  fill: c,
  radius: s.unit.radius * 0.75,
  stroke: s.unit.stroke + s.color.text,
)

#let unit-block(s: STYLES.default, size) = block(
  width: size,
  height: size,
  fill: s.color.text,
)

#let inherit(sth) = sym.arrow.r.curve + " " + sth

#let container(
  s: STYLES.default,
  width: auto,
  dash: "solid",
  doc,
) = block(
  width: width,
  inset: s.unit.spacing,
  spacing: s.unit.spacing,
  radius: s.unit.radius,
  stroke: (thickness: s.unit.stroke, paint: if dash != "" { s.color.stroke }, dash: dash),
  doc,
)

#let button(s: STYLES.default, icon-name: "", name: "Button", focus: false, width: auto) = {
  let background = if focus { s.color.button } else { s.color.background }
  let foreground = if focus { s.color.background } else { s.color.text }
  let has-icon = icon-name != ""
  let has-name = name != ""

  block(
    width: width,
    radius: s.unit.radius,
    fill: background,
    inset: s.unit.spacing,
    align(center, stack(
      dir: ltr,
      spacing: if has-icon and has-name { s.unit.spacing } else { 0pt },
      if has-icon { align(horizon + center, icon(icon-name, s: s, fill: foreground)) },
      if has-name { align(horizon, text(name, fill: foreground, weight: s.weight.base + if focus { 100 })) },
    )),
  )
}

#let toggle(s: STYLES.default, on: false) = {
  let node_sz = s.unit.block * 0.3
  let p = s.unit.block * 0.1
  let w = node_sz * 2 + p * 2;
  let h = node_sz + p * 2;

  block(
    width: w,
    height: h,
    fill: if on { s.color.toggle } else { s.color.surface },
    radius: s.unit.radius * 0.75,
    inset: p,
    align(if on { right } else { left } + horizon, block(
      width: node_sz,
      height: node_sz,
      fill: if on { s.color.text } else { s.color.text.transparentize(50%) },
      radius: s.unit.radius * 0.5,
    )),
  )
}

#let slider(s: STYLES.default, value: 50%) = {
  let node_h = s.unit.block * 0.3
  let p = s.unit.block * 0.1

  block(
    width: 100%,
    height: node_h + p * 2,
    radius: s.unit.radius * 0.75,
    fill: s.color.surface,
    inset: p,
    align(left + horizon, block(
      width: value,
      height: node_h,
      fill: s.color.slider,
      radius: s.unit.radius * 0.5,
    )),
  )
}

#let component-card(s: STYLES.default, width: auto, title-text: str, components: array) = container(
  width: width,
  dash: none,
  stack(
    dir: ttb,
    spacing: s.unit.spacing,
    align(center, block(inset: s.unit.spacing, large(title-text))),
    components.map(element => container(width: 100%, element)).join(),
  ),
)

#let color-row(color-name, c) = (
  color-node(c),
  color-name,
  c.to-hex(),
  to-rgb(c),
  to-oklch(c),
)

#let grid-template(s: STYLES.default, rows, cols) = grid(
  columns: cols,
  ..for cell in range(rows * cols) {
    (
      block(width: s.unit.spacing, height: s.unit.spacing, fill: if calc.odd(
        calc.rem(cell, cols) + calc.div-euclid(cell, cols),
      ) {
        s.color.text
      }),
    )
  },
)
