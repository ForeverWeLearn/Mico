#import "utils.typ": *
#import "const.typ": PX
#import "theme.typ": default-theme


#let small(t: default-theme, doc) = {
  set text(size: t.font.size.sm)
  set par(leading: t.leading.sm, spacing: t.leading.sm * 3)
  doc
}

#let large(t: default-theme, doc) = {
  set text(size: t.font.size.lg)
  set par(leading: t.leading.lg, spacing: t.leading.lg * 2)
  set underline(offset: 8pt * PX, stroke: 4pt * PX + t.color.fg)
  doc
}

#let muted(t: default-theme, doc) = {
  set text(fill: t.color.fg-2)
  doc
}

#let icon(t: default-theme, fill: default-theme.color.fg, name) = box(
  width: t.unit.x,
  height: t.unit.x,
  scale(x: t.ratio.icon, y: t.ratio.icon)[#text(name, font: t.font.family.icon, fill: fill)],
)

#let color-node(t: default-theme, c) = box(
  width: t.unit.x,
  height: t.unit.x,
  fill: c,
  radius: t.unit.x,
  stroke: t.thickness.stroke + t.color.fg,
)

#let unit-block(t: default-theme, size) = block(
  width: size,
  height: size,
  fill: t.color.fg,
)

#let inherit(sth) = sym.arrow.r.curve + " " + sth

#let container(
  t: default-theme,
  width: auto,
  dash: "solid",
  doc,
) = block(
  width: width,
  inset: t.unit.x,
  spacing: t.unit.x,
  radius: t.radius.base,
  stroke: (thickness: t.thickness.stroke, paint: if dash != "" { t.color.stroke }, dash: dash),
  doc,
)

#let button(t: default-theme, icon-name: "", name: "Button", muted: false, hover: false, focus: false, width: auto) = {
  let bg = if focus { t.color.fg } else if hover { t.color.bg-1 } else { t.color.bg }
  let fg = if focus { t.color.bg } else if muted { t.color.fg-2 } else { t.color.fg }
  let has-icon = icon-name != ""
  let has-name = name != ""

  block(
    width: width,
    height: t.unit.y,
    radius: t.radius.button,
    fill: bg,
    inset: t.unit.x,
    align(center, stack(
      dir: ltr,
      spacing: if has-icon and has-name { t.unit.x } else { 0pt },
      if has-icon { align(horizon + center, icon(icon-name, t: t, fill: fg)) },
      if has-name { align(horizon, text(name, fill: fg)) },
    )),
  )
}

#let toggle(t: default-theme, on: false, muted: false, focus: false) = {
  let padding = 0.125 * t.unit.x

  block(
    width: 2 * t.unit.x,
    height: t.unit.x + 2 * padding,
    fill: if focus { t.color.fg } else if on { t.color.fg.darken(50%) } else { t.color.bg-1 },
    radius: t.radius.toggle,
    inset: padding,
    align(if on { right } else { left } + horizon, block(
      width: t.unit.x,
      height: t.unit.x,
      fill: if muted { t.color.fg-2 } else if focus { t.color.bg-2 } else { t.color.fg },
      radius: t.radius.toggle - padding,
    )),
  )
}

#let slider(t: default-theme, value: 50%, focus: false) = {
  let padding = 0.125 * t.unit.x
  let thickness = t.unit.x * if focus { 1 } else { 0.4 }

  block(
    width: 100%,
    height: thickness + 2 * padding,
    radius: t.radius.toggle,
    fill: t.color.bg-1,
    inset: padding,
    align(left + horizon, block(
      width: value,
      height: thickness,
      fill: t.color.fg,
      radius: t.radius.toggle - padding,
    )),
  )
}

#let component-card(t: default-theme, width: auto, title-text: str, components: array) = container(
  width: width,
  dash: none,
  stack(
    dir: ttb,
    spacing: t.unit.x,
    align(center, block(inset: t.unit.y, large(title-text))),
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

#let grid-template(t: default-theme, rows, cols) = grid(
  columns: cols,
  ..for cell in range(rows * cols) {
    (
      block(width: t.unit.x, height: t.unit.y, fill: if calc.odd(
        calc.rem(cell, cols) + calc.div-euclid(cell, cols),
      ) {
        t.color.fg
      }),
    )
  },
)
