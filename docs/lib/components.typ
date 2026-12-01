#import "appearance.typ": STYLE, current-style, current-theme, inspect-mode
#import "consts.typ": PX
#import "utils.typ": *


#let large(doc) = context {
  let style = current-style.get()
  let theme = current-theme.get()

  set text(size: style.text.heading, weight: style.weight.bold)
  set par(leading: style.leading.heading, spacing: style.leading.heading * 2)
  set underline(offset: style.text.heading * 0.25, stroke: style.unit.stroke * 2 + theme.color.text)
  doc
}

#let subtext(doc) = context {
  let theme = current-theme.get()
  set text(fill: theme.color.subtext)
  doc
}

#let icon-raw(name, invert: false) = context {
  let style = current-style.get()
  let theme = current-theme.get()

  text(name, font: style.font.icon, fill: if invert {
    theme.color.background
  } else {
    theme.color.text
  })
}

#let icon(name, invert: false) = context {
  let style = current-style.get()
  let theme = current-theme.get()

  block(
    width: style.text.body,
    height: style.text.body,
    scale(x: style.scale.icon, y: style.scale.icon)[#icon-raw(name, invert: invert)],
  )
}

#let color-node(c) = context {
  let theme = current-theme.get()
  let style = current-style.get()

  block(
    width: style.unit.block * 0.5,
    height: style.unit.block * 0.5,
    fill: c,
    radius: style.unit.radius * 0.75,
    stroke: style.unit.stroke + theme.color.text,
  )
}

#let square(size) = context {
  let theme = current-theme.get()
  block(width: size, height: size, stroke: theme.color.text)
}

#let circle(size) = context {
  let theme = current-theme.get()
  block(width: size, height: size, stroke: theme.color.text, radius: size)
}

#let inspect(doc) = context {
  let theme = current-theme.get()

  if not inspect-mode.get() {
    doc
  } else {
    block(
      inset: 0.5pt,
      stroke: (thickness: 1pt, paint: theme.color.inspect, dash: "dashed"),
      doc,
    )
  }
}

#let container(
  width: auto,
  dash: "solid",
  doc,
) = {
  let style = current-style.get()
  let theme = current-theme.get()

  block(
    width: width,
    inset: style.unit.spacing,
    spacing: style.unit.spacing,
    radius: style.unit.radius,
    stroke: (thickness: style.unit.stroke, paint: if dash != "" { theme.color.stroke }, dash: dash),
    doc,
  )
}

#let horizontal(..items) = context {
  let style = current-style.get()
  stack(dir: ltr, spacing: style.unit.spacing, ..items)
}

#let vertical(..items) = context {
  let style = current-style.get()
  stack(dir: ttb, spacing: style.unit.spacing, ..items)
}

#let color-table(header: "Color", color-dict) = context {
  let style = current-style.get()

  table(
    columns: (
      style.unit.block * 0.5 + style.unit.spacing,
      1fr,
      auto,
      auto,
      auto,
    ),
    align: left + horizon,
    table.header(table.cell(colspan: 2)[#header], "#", "rgb", "oklch"),
    ..for (key, c) in color-dict {
      (
        color-node(c),
        key,
        highlight(c.to-hex(), fill: none, stroke: c + style.unit.stroke),
        to-rgb(c),
        to-oklch(c),
      )
    },
  )
}

#let stack-contained(width: auto, ..items) = context {
  let style = current-style.get()
  let theme = current-theme.get()

  stack(
    dir: ttb,
    spacing: style.unit.spacing,
    items.pos().map(element => container(width: 100%, align(center, element))).join(),
  )
}

#let button(icon-name: "", name: "Button", focus: false, width: auto) = context {
  let style = current-style.get()
  let theme = current-theme.get()

  let background = if focus { theme.color.button } else { theme.color.background }
  let foreground = if focus { theme.color.background } else { theme.color.text }
  let has-icon = icon-name != ""
  let has-name = name != ""

  inspect(block(
    width: if has-icon and not has-name { style.unit.block } else { width },
    height: style.unit.block,
    radius: style.unit.radius,
    fill: background,
    inset: style.unit.spacing,
    align(center, stack(
      dir: ltr,
      spacing: if has-icon and has-name { style.unit.spacing } else { 0pt },
      if has-icon { align(horizon, icon(icon-name, invert: focus)) },
      if has-name {
        align(horizon, text(name, fill: foreground, weight: style.weight.base + if focus { 100 }))
      },
    )),
  ))
}

#let toggle(on: false) = context {
  let theme = current-theme.get()
  let style = current-style.get()

  let node_sz = style.unit.block * 0.3
  let p = style.unit.block * 0.1
  let w = node_sz * 2 + p * 2
  let h = node_sz + p * 2

  inspect(block(
    width: w,
    height: h,
    fill: if on { theme.color.toggle } else { theme.color.surface },
    radius: style.unit.radius * 0.75,
    inset: p,
    align(if on { right } else { left } + horizon, inspect(block(
      width: node_sz,
      height: node_sz,
      fill: if on { theme.color.surface } else { theme.color.text.transparentize(50%) },
      radius: style.unit.radius * 0.5,
    ))),
  ))
}

#let slider(value: 50%) = context {
  let style = current-style.get()
  let theme = current-theme.get()

  let node_h = style.unit.block * 0.3
  let p = style.unit.block * 0.1

  inspect(block(
    width: 100%,
    height: node_h + p * 2,
    radius: style.unit.radius * 0.75,
    fill: theme.color.surface,
    inset: p,
    align(left + horizon, block(
      width: value,
      height: node_h,
      fill: theme.color.slider,
      radius: style.unit.radius * 0.5,
    )),
  ))
}

#let text-input(icon-name: "search", placeholder: "Search", focus: false, width: auto) = context {
  let style = current-style.get()
  let theme = current-theme.get()

  let text-color = if focus { theme.color.background } else { theme.color.subtext }

  inspect(block(
    width: width,
    height: style.unit.block,
    radius: style.unit.radius,
    fill: if focus { theme.color.button } else { theme.color.surface },
    inset: style.unit.block * 0.1,
    grid(
      columns: (style.unit.block * 0.8, 1fr),
      align: (center + horizon, left),
      block(
        align(horizon + center, icon(icon-name, invert: focus)),
      ),
      inspect(block(
        width: 100%,
        height: 100%,
        radius: style.unit.radius * 0.7,
        inset: style.unit.block * 0.2,
        align(horizon, text(placeholder, fill: text-color, weight: style.weight.base + if focus { 100 })),
      )),
    ),
  ))
}
