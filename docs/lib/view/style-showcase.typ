#import "../consts.typ": PANGRAM
#import "../components.typ": *
#import "../styles.typ": *
#import "../utils.typ": *


#let style-showcase(s: STYLES.default) = styled(s: s)[
  #table(
    columns: 2,
    align: (left + horizon, right + horizon),
    table.header("Unit"),
    "spacing", repr(s.unit.spacing),
    "radius", repr(s.unit.radius),
    "stroke", repr(s.unit.stroke),
  )

  #table(
    columns: 3,
    align: (horizon, center + horizon, center),
    table.header([*Font*]),
    "text", s.font.text, PANGRAM,
    "icon",
    s.font.icon,
    stack(
      dir: ltr,
      spacing: s.unit.spacing,
      icon("interests"),
      icon("favorite"),
      icon("imagesmode"),
      icon("camera"),
      icon("palette"),
      icon("aspect_ratio"),
      icon("contrast"),
      icon("compare"),
      icon("tonality"),
      icon("filter_center_focus"),
      icon("transition_slide"),
      icon("transition_chop"),
      icon("category_search"),
    ),
  )

  #table(
    columns: 3,
    align: (left, right, left),
    table.header([*Weight*]),
    ..for (key, value) in s.weight { (key, str(value), text(PANGRAM, weight: value)) },
  )

  #table(
    columns: (auto, auto, auto, s.unit.spacing * 16),
    align: (horizon, center + horizon, center + horizon, center),
    table.header([*Text*]),
    "heading", repr(s.text.heading), repr(s.leading.heading), large(lorem(4)),
    "body", repr(s.text.body), repr(s.leading.body), lorem(8),
  )
  #table(
    columns: (s.unit.block, s.text.body * 8, auto, auto, auto),
    align: left + horizon,
    table.header("Palette"),
    ..for (key, value) in PALETTES.default { color-row(key, value) },
  )

  #table(
    columns: (s.unit.block, s.text.body * 8, auto, auto, auto),
    align: left + horizon,
    table.header("Color"),
    ..for (key, value) in s.color { color-row(key, value) },
  )

  #v(s.unit.spacing * 3)

  #pagebreak()

  #let text-showcase() = component-card(
    title-text: strong("Text"),
    components: (
      align(center, large("Monospace")),
      align(center, strong[Modern & Minimalistic]),
      align(center, [#subtext(strike("My")) Your Image Collection

        #subtext(lorem(8))]),
    ),
  );

  #let button-showcase() = component-card(
    title-text: strong("Button"),
    components: (
      align(center, stack(
        dir: ltr,
        spacing: s.unit.spacing,
        button(icon-name: "favorite", name: ""),
        button(icon-name: "favorite", name: "", focus: true),
      )),
      grid(
        columns: 2,
        gutter: s.unit.spacing,
        button(name: "Normal", width: 100%), button(name: "Focus", width: 100%, focus: true),
      ),
      stack(
        dir: ttb,
        spacing: s.unit.spacing,
        button(icon-name: "palette", name: "Palette", width: 100%),
        button(icon-name: "palette", name: "Palette", width: 100%, focus: true),
      ),
    ),
  )

  #let toggle-showcase() = component-card(
    title-text: strong("Toggle"),
    components: (
      align(center, stack(
        dir: ltr,
        spacing: s.unit.spacing,
        toggle(),
        toggle(on: true),
      )),
    ),
  )

  #let slider-showcase() = component-card(
    title-text: strong("Slider"),
    components: (
      align(center, stack(
        dir: ttb,
        spacing: s.unit.spacing,
        slider(value: 33%),
      )),
    ),
  )

  #grid(
    columns: (21 * s.unit.spacing, 19 * s.unit.spacing, auto),
    column-gutter: s.unit.spacing,
    grid.cell(text-showcase()),
    grid.cell(button-showcase()),
    grid.cell(stack(dir: ttb, spacing: s.unit.spacing, toggle-showcase(), slider-showcase())),
  )

  #v(s.unit.spacing * 3)
]
