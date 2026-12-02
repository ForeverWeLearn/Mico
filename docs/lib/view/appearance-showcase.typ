#import "../appearance.typ": current-style, current-theme, design-mode
#import "../template.typ": template
#import "../consts.typ": PANGRAM
#import "../widgets.typ": *
#import "../utils.typ": *


#let text-showcase() = stack-contained(
  align(center, large("Monospace")),
  align(center, strong[Modern & Minimalistic]),
  align(center, [#subtext(strike("Your")) *My* _Image_ #underline("Collection") #highlight("v0")

    #subtext(lorem(8))]),
  align(center, vertical(
    horizontal(
      icon("interests"),
      icon("favorite"),
      icon("imagesmode"),
      icon("camera"),
      icon("palette"),
      icon("aspect_ratio"),
    ),
    horizontal(
      icon("contrast"),
      icon("compare"),
      icon("tonality"),
      icon("transition_slide"),
      icon("transition_chop"),
      icon("category_search"),
    ),
  )),
)

#let button-showcase() = stack-contained(
  horizontal(
    button(icon-name: "favorite", name: ""),
    button(icon-name: "favorite", name: "", focus: true),
  ),
  horizontal(
    button(name: "Love"),
    button(name: "Hate", focus: true),
  ),
  vertical(
    button(icon-name: "favorite", name: "Favorite", width: 100%),
    button(icon-name: "favorite", name: "Favorite", width: 100%, focus: true),
  ),
)

#let toggle-showcase() = stack-contained(
  horizontal(
    toggle(),
    toggle(on: true),
  ),
)

#let slider-showcase() = stack-contained(
  slider(value: 33%),
)

#let input-showcase() = stack-contained(
  vertical(
    text-input(width: 100%),
    text-input(width: 100%, focus: true, placeholder: "Something"),
  ),
)

#let appearance-showcase(header: "") = context {
  let style = current-style.get()
  let theme = current-theme.get()
  let design = design-mode.get()

  let unit-table = table(
    columns: (auto, 1fr, 1fr),
    align: (left + horizon, right + horizon, center + horizon),
    table.header(table.cell(colspan: 3, align(center + horizon, "Unit"))),
    "block", repr(style.unit.block), square(style.unit.block),
    "spacing",
    repr(style.unit.spacing),
    block(width: style.unit.spacing, height: style.unit.spacing, stroke: (
      left: theme.color.primary + 1pt,
      right: theme.color.primary + 1pt,
    )),

    "radius", repr(style.unit.radius), corner-radius(style.unit.radius),
    "radius-widget", repr(style.unit.radius-widget), corner-radius(style.unit.radius),
    "stroke",
    repr(style.unit.stroke),
    block(width: style.unit.block, height: style.unit.stroke, fill: theme.color.primary),
  )

  let font-table = table(
    columns: (auto, 1fr),
    align: (left, center),
    table.header(table.cell(colspan: 2, align(center + horizon, "Font"))),
    ..for (key, value) in style.font { (key, value) },
  )

  let weight-table = table(
    columns: (1fr, auto),
    align: (left, right),
    table.header(table.cell(colspan: 2, align(center + horizon, "Weight"))),
    ..for (key, value) in style.weight { (text(key, weight: value), text(str(value), weight: value)) },
  )

  let text-table = table(
    columns: (1fr, auto, auto, auto, auto),
    align: (left, right, right, right, right),
    table.header(table.cell(colspan: 5, align(center + horizon, "Text"))),
    ..for (key, value) in style.text {
      (
        key,
        if repr(value.case) == "keep-case" { "" } else { (value.case)(repr(value.case)) },
        repr(value.size),
        repr(value.leading),
        repr(value.spacing),
      )
    },
  )

  let icon-table = table(
    columns: (1fr, auto),
    align: (left, right),
    table.header(table.cell(colspan: 2, align(center + horizon, "Icon"))),
    ..for (key, value) in style.icon { (key, repr(value)) },
  )

  let appearance-card(icon-name: "", name: "") = container(width: 100%, align(horizon + center, horizontal(
    large(icon-raw(icon-name)),
    large(name),
  )))

  grid(
    columns: (1fr,) * 12,
    rows: if design {
      (
        style.unit.block * 3,
        style.unit.block * 3,
        style.unit.block * 6,
        style.unit.block * 6,
        style.unit.block * 12,
        style.unit.block * 12,
      )
    } else {
      auto
    },
    column-gutter: if not design { style.unit.spacing } else { 0pt },
    row-gutter: if not design { style.unit.spacing } else { 0pt },
    stroke: if design { theme.color.stroke },
    inset: if not design { 0pt } else { style.unit.spacing },
    grid.cell(colspan: 12, container(width: 100%, align(horizon + center, horizontal(
      large(icon-raw("apparel")),
      heading(header),
    )))),
    grid.cell(colspan: 6, appearance-card(icon-name: "widgets", name: style.name)),
    grid.cell(colspan: 6, appearance-card(icon-name: "palette", name: theme.name)),
    grid.cell(colspan: 9, font-table),
    grid.cell(colspan: 3, weight-table),
    grid.cell(colspan: 4, icon-table),
    grid.cell(colspan: 8, text-table),
    grid.cell(colspan: 8, color-table(theme.color)),
    grid.cell(
      colspan: 4,
      vertical(
        unit-table,
      ),
    ),
    grid.cell(colspan: 4, text-showcase()),
    grid.cell(colspan: 4, button-showcase()),
    grid.cell(colspan: 4, vertical(
      toggle-showcase(),
      slider-showcase(),
      input-showcase(),
    )),
  )
}
