#import "appearance.typ": STYLE, current-style, current-theme, design-mode
#import "consts.typ": PX
#import "utils.typ": *


#let large(doc) = context {
  let style = current-style.get()
  let theme = current-theme.get()

  set text(size: style.text.heading.size, weight: style.weight.bold)
  set underline(offset: style.text.heading.size * 0.25, stroke: style.unit.stroke * 2 + theme.color.text)
  (style.text.heading.case)(doc)
}

#let subtext(doc) = context {
  let theme = current-theme.get()
  set text(fill: theme.color.subtext)
  doc
}

#let icon-raw(name, invert: false) = context {
  let style = current-style.get()
  let theme = current-theme.get()

  text(name, font: style.font.icon, variations: (FILL: style.icon.fill), fill: if invert {
    theme.color.background
  } else {
    theme.color.text
  })
}

#let icon(name, invert: false) = context {
  let style = current-style.get()
  let theme = current-theme.get()

  block(
    width: style.text.body.size,
    height: style.text.body.size,
    scale(x: style.icon.scale, y: style.icon.scale)[#icon-raw(name, invert: invert)],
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
  block(width: size, height: size, stroke: theme.color.primary)
}

#let circle(size) = context {
  let theme = current-theme.get()
  block(width: size, height: size, stroke: theme.color.primary, radius: size)
}
#let spacing(value) = context {
  let theme = current-theme.get()
  block(width: value, height: value, stroke: (
    left: theme.color.primary + 1pt,
    right: theme.color.primary + 1pt,
  ))
}

#let corner-radius(size) = context {
  let theme = current-theme.get()
  block(
    width: size * 2,
    height: size * 2,
    stroke: (left: theme.color.primary, top: theme.color.primary),
    radius: (top-left: size),
  )
}

#let inspect(doc) = context {
  let theme = current-theme.get()

  if not design-mode.get() {
    doc
  } else {
    block(
      inset: 0.5pt,
      stroke: (thickness: 1pt, paint: theme.color.primary.transparentize(50%), dash: "dashed"),
      doc,
    )
  }
}

#let container(
  width: auto,
  doc,
) = {
  let style = current-style.get()
  let theme = current-theme.get()

  block(
    width: width,
    inset: style.unit.spacing,
    spacing: style.unit.spacing,
    radius: style.unit.radius,
    stroke: (thickness: style.unit.stroke, paint: theme.color.stroke),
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
    table.header(table.cell(colspan: 2)[#header], "hex", "rgb", "oklch"),
    ..for (key, c) in color-dict {
      (
        color-node(c),
        key,
        highlight(c.to-hex(), fill: none, stroke: c + style.unit.stroke),
        highlight(to-rgb(c), fill: none, stroke: c + style.unit.stroke),
        highlight(to-oklch(c), fill: none, stroke: c + style.unit.stroke),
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

  let has-icon = icon-name != ""
  let has-name = name != ""

  inspect(block(
    width: if has-icon and not has-name { style.unit.block } else { width },
    height: style.unit.block,
    radius: style.unit.radius-widget,
    fill: if focus { theme.color.primary } else { theme.color.background },
    inset: style.unit.spacing,
    align(center, stack(
      dir: ltr,
      if has-icon { block(width: style.unit.block, align(horizon, icon(icon-name, invert: focus))) },
      if has-name {
        align(horizon, (style.text.body.case)(text(
          name,
          fill: if focus { theme.color.background } else { theme.color.text },
        )))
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
    fill: if on { theme.color.primary } else { theme.color.surface },
    radius: style.unit.radius-widget * 0.75,
    inset: p,
    align(if on { right } else { left } + horizon, inspect(block(
      width: node_sz,
      height: node_sz,
      fill: if on { theme.color.surface } else { theme.color.text.transparentize(50%) },
      radius: style.unit.radius-widget * 0.5,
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
    radius: style.unit.radius-widget * 0.75,
    fill: theme.color.surface,
    inset: p,
    align(left + horizon, block(
      width: value,
      height: node_h,
      fill: theme.color.primary,
      radius: style.unit.radius-widget * 0.5,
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
    radius: style.unit.radius-widget,
    fill: if focus { theme.color.primary } else { theme.color.surface },
    grid(
      columns: (style.unit.block, 1fr),
      align: (center + horizon, left),
      block(align(horizon + center, icon(icon-name, invert: focus))),
      inspect(block(
        width: 100%,
        height: 100%,
        radius: style.unit.radius-widget * 0.7,
        align(horizon, (style.text.body.case)(text(
          placeholder,
          fill: text-color,
        ))),
      )),
    ),
  ))
}
