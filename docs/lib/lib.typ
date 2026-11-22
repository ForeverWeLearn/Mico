// Constants
#let PX = 0.75
#let pangram = "The quick brown fox jumps over the lazy dog"


// Typography
#let font = (
  text: "JetBrains Mono",
  icon: "Material Symbols Outlined",
)

#let weight = (
  normal: 600,
  bold: 900,
)

#let font-size = (
  sm: 12pt * PX,
  md: 16pt * PX,
  lg: 24pt * PX,
)

#let leading = (
  sm: 1.333em,
  md: 1.0em,
  lg: 0.5em,
)


// Palette
#let color = (
  transparent: oklch(0%, 0, 0deg, 0%),
  bg: oklch(16%, 0, 0deg),
  fg: oklch(95%, 0, 0deg),
  stroke: oklch(32%, 0, 0deg),
  fg-muted: oklch(62%, 0, 0deg),
  bg-subtle: oklch(28%, 0, 0deg),
)

// Measurement
#let unit = (
  x: 16pt * PX,
  y: 48pt * PX,
)

#let radius = (
  base: 0.125 * unit.y,
  button: 0.5 * unit.y,
)

#let thickness = (
  stroke: 1.5pt * PX,
)

#let ratio = (
  icon: 125%,
)


// Utils
#let to-rgb(c) = {
  let (r, g, b, a) = rgb(c).components()
  (
    "rgb("
      + repr(int(calc.round(r / 1% * 2.55)))
      + ", "
      + repr(int(calc.round(g / 1% * 2.55)))
      + ", "
      + repr(int(calc.round(b / 1% * 2.55)))
      + ")"
  )
}

#let to-oklch(c) = {
  let (l, chroma, h, alpha) = oklch(c).components()
  "oklch(" + repr(l) + ", " + str(calc.round(chroma, digits: 3)) + ", " + repr(h) + ")"
}

#let pt-to-px(p, truncate: true) = {
  let truncate = calc.trunc(p / PX / 1pt)
  let estimate = calc.round(p / PX / 1pt, digits: 1)
  repr(if calc.abs(truncate - estimate) < 0.01 { truncate } else { estimate }) + "px"
}


// Derived
#let default-stroke = thickness.stroke + color.stroke;


// Document Template
#let template(doc) = {
  set page(
    width: unit.x * 88,
    height: auto,
    margin: (x: unit.x * 8, y: unit.y * 2),
    fill: color.bg,
  )
  set text(
    font: font.text,
    size: font-size.md,
    weight: weight.normal,
    fill: color.fg,
  )
  show strong: set text(weight: weight.bold)
  set strike(stroke: thickness.stroke, extent: unit.x / 4)
  set par(leading: leading.md, spacing: leading.md * 3)
  show table: it => block(
    breakable: false,
    radius: radius.base,
    stroke: default-stroke,
    clip: true,
    it,
  )
  show table.cell.where(y: 0): set text(fill: color.bg, weight: weight.bold)
  set table(
    stroke: (x, y) => if y == 0 { 1pt + color.fg } else if y == 1 { (top: 1pt + color.fg) } else {
      color.transparent
    },
    fill: (x, y) => if y == 0 { color.fg } else { color.bg },
    align: (x, y) => left + horizon,
    inset: unit.x,
  )
  doc
}


// Primitive Components
#let small(doc) = {
  set text(size: font-size.sm)
  set par(leading: leading.sm, spacing: leading.sm * 3)
  doc
}

#let large(doc) = {
  set text(size: font-size.lg)
  set par(leading: leading.lg, spacing: leading.lg * 2)
  set underline(offset: 8pt * PX, stroke: 4pt * PX + color.fg)
  doc
}

#let muted(doc) = {
  set text(fill: color.fg-muted)
  doc
}

#let icon(name, fill: color.fg) = box(
  width: unit.x,
  height: unit.x,
  scale(x: ratio.icon, y: ratio.icon)[#text(name, font: font.icon, fill: fill)],
)

#let color-node(c) = box(
  width: unit.x,
  height: unit.x,
  fill: c,
  radius: unit.x,
  stroke: thickness.stroke + color.fg,
)

#let unit-block(size) = block(
  width: size,
  height: size,
  fill: color.fg,
)

#let inherit(sth) = sym.arrow.r.curve + " " + sth

#let container(
  width: auto,
  dash: "solid",
  doc,
) = block(
  width: width,
  inset: unit.x,
  radius: radius.base,
  stroke: (thickness: thickness.stroke, paint: if dash == none { color.transparent } else { color.stroke }, dash: dash),
  spacing: unit.x,
  doc,
)


// Components
#let button(icon-name: "", name: "Button", muted: false, hover: false, focus: false, width: auto) = {
  let bg = if focus { color.fg } else if hover { color.stroke } else { color.bg }
  let fg = if focus { color.bg } else if muted { color.fg-muted } else { color.fg }
  let has-icon = icon-name != ""
  let has-name = name != ""

  block(
    width: width,
    height: unit.y,
    radius: radius.base,
    fill: bg,
    stroke: if focus { thickness.stroke + color.fg } else if hover { default-stroke } else { none },
    inset: unit.x,
    align(center, stack(
      dir: ltr,
      spacing: if has-icon and has-name { unit.x } else { 0pt },
      if has-icon { align(horizon + center, icon(icon-name, fill: fg)) },
      if has-name { align(horizon, text(name, fill: fg)) },
    )),
  )
}

#let toggle(on: false, muted: false, focus: false) = {
  let padding = 0.125 * unit.x

  block(
    width: 2 * unit.x,
    height: unit.x + 2 * padding,
    fill: if focus { color.fg } else { color.bg-subtle },
    radius: radius.base,
    inset: padding,
    align(if on { right } else { left } + horizon, block(
      width: unit.x,
      height: unit.x,
      fill: if muted { color.fg-muted } else if focus { color.bg-subtle } else { color.fg },
      radius: radius.base - padding,
    )),
  )
}

#let component-card(width: auto, title-text: str, components: array) = container(
  width: width,
  dash: none,
  stack(
    dir: ttb,
    spacing: unit.x,
    align(center, block(inset: unit.y, large(title-text))),
    components.map(element => container(width: 100%, element)).join(),
  ),
)

#let color-row(color-name, c) = table.header(
  color-node(c),
  color-name,
  c.to-hex(),
  to-rgb(c),
  to-oklch(c),
)

#let grid-template(rows, cols) = {
  block(
    stroke: default-stroke,
    grid(
      columns: cols,
      ..for cell in range(rows * cols) {
        (
          block(width: unit.x, height: unit.y, fill: if calc.odd(calc.rem(cell, cols) + calc.div-euclid(cell, cols)) {
            color.fg
          }),
        )
      },
    ),
  )
}
