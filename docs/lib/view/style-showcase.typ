#import "../appearance.typ": current-style, current-theme, inspect-mode
#import "../consts.typ": PANGRAM
#import "../styled.typ": styled
#import "../components.typ": *
#import "../utils.typ": *


#let text-showcase() = stack-contained(
  align(center, large("Monospace")),
  align(center, strong[Modern & Minimalistic]),
  align(center, [#subtext(strike("My")) Your Image Collection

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
    button(name: "Normal"),
    button(name: "Focus", focus: true),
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

#let style-showcase() = context {
  let style = current-style.get()
  let theme = current-theme.get()
  let insp = inspect-mode.get()

  let appearance-table = table(
    columns: (1fr,) * 2,
    align: (horizon, center + horizon),
    table.header("Appearance"),
    "style", style.name,
    "theme", theme.name,
  )

  let scale-table = table(
    columns: (1fr,) * 2,
    align: (horizon, center + horizon, center),
    table.header("Scale"),
    ..for (key, value) in style.scale { (key, repr(value)) },
  )

  let unit-table = table(
    columns: (auto, 1fr, 1fr),
    align: (left + horizon, right + horizon, center + horizon),
    table.header("Unit"),
    "block", repr(style.unit.block), square(style.unit.block),
    "spacing", repr(style.unit.spacing), square(style.unit.spacing),
    "radius", repr(style.unit.radius), circle(style.unit.radius * 2),

    "stroke",
    repr(style.unit.stroke),
    block(width: style.unit.block, height: style.unit.stroke, fill: theme.color.text),
  )

  let font-table = table(
    columns: (auto, 1fr),
    align: (horizon, center + horizon, center),
    table.header("Font"),
    ..for (key, value) in style.font { (key, value) },
  )

  let weight-table = table(
    columns: (1fr, auto),
    align: (left + horizon, right),
    table.header("Weight"),
    ..for (key, value) in style.weight { (text(key, weight: value), text(str(value), weight: value)) },
  )

  let text-table = table(
    columns: (1fr, auto, auto),
    align: (horizon, center + horizon, center + horizon, center),
    table.header("Text"),
    "heading", repr(style.text.heading), repr(style.leading.heading),
    "body", repr(style.text.body), repr(style.leading.body),
  )

  let appearance-card(icon-name: "", name: "") = container(width: 100%, align(horizon + center, stack(
    dir: ltr,
    spacing: style.unit.spacing * (style.text.heading / style.text.body),
    large(icon-raw(icon-name)),
    large(name),
  )))

  grid(
    columns: (1fr,) * 12,
    rows: if insp { (style.unit.block * 5, style.unit.block * 5, style.unit.block * 20, style.unit.block * 10) } else {
      auto
    },
    column-gutter: if not insp { style.unit.spacing } else { 0pt },
    row-gutter: if not insp { style.unit.spacing } else { 0pt },
    stroke: if insp { theme.color.stroke },
    inset: if not insp { 0pt } else { style.unit.spacing },
    grid.cell(colspan: 6, appearance-card(icon-name: "interests", name: style.name)),
    grid.cell(colspan: 6, appearance-card(icon-name: "palette", name: theme.name)),
    grid.cell(colspan: 5, font-table),
    grid.cell(colspan: 3, weight-table),
    grid.cell(colspan: 4, text-table),
    grid.cell(colspan: 8, color-table(theme.color)),
    grid.cell(
      colspan: 4,
      vertical(
        unit-table,
        scale-table,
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
