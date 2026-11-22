#import "const.typ": PANGRAM
#import "theme.typ": themed
#import "components.typ": *
#import "utils.typ": *


#let theme-showcase(t) = themed(t: t)[
  #let token-col-width = 12em;
  #let value-col-width = 6em;

  #large([*Typography*])

  #table(
    columns: 3,
    align: (horizon, center + horizon, center),
    table.header([*Font*]),
    "text", t.font.family.text, PANGRAM,
    "icon",
    t.font.family.icon,
    stack(
      dir: ltr,
      spacing: t.unit.x,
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
    ..for (key, value) in t.font.weight { (key, str(value), text(PANGRAM, weight: value)) },
  )

  #table(
    columns: (auto, auto, auto, t.unit.x * 16),
    align: (horizon, center + horizon, center + horizon, center),
    table.header([*Size*]),
    "sm", pt-to-px(t.font.size.sm), repr(t.leading.sm), small(lorem(8)),
    "md", pt-to-px(t.font.size.md), repr(t.leading.md), lorem(6),
    "lg", pt-to-px(t.font.size.lg), repr(t.leading.lg), large(lorem(5)),
  )

  #v(t.unit.y)

  #large([*Palette*])

  #table(
    columns: (2 * t.unit.x, auto, auto, auto, auto),
    align: left + horizon,
    table.header("Color"),
    ..for (key, value) in t.color { color-row(key, value) },
  )

  #v(t.unit.y)

  #large([*Measurement*])

  #table(
    columns: 4,
    align: (left + horizon, right + horizon),
    table.header("Unit"),
    "x", pt-to-px(t.unit.x), unit-block(t.unit.x), table.cell(rowspan: 2, grid-template(2, 6)),
    "y", pt-to-px(t.unit.y), unit-block(t.unit.y),
  )

  #table(
    columns: 2,
    align: (left, right),
    table.header("Radius"),
    ..for (key, value) in t.radius { (key, pt-to-px(value)) },
  )

  #table(
    columns: 2,
    align: (left, right),
    table.header("Thickness"),
    ..for (key, value) in t.thickness { (key, pt-to-px(value)) },
  )

  #table(
    columns: 2,
    align: (left, right),
    table.header("Ratio"),
    ..for (key, value) in t.ratio { (key, repr(value)) },
  )

  #v(t.unit.y)

  #pagebreak()

  #let text-showcase() = component-card(
    title-text: strong("Text"),
    components: (
      align(center, large(strong("Monospace"))),
      align(center, strong("Modern & Minimalistic")),
      [#muted(strike("My")) Your Image Collection

        I am obsessed with organizing images even when I rarely open them.],
      [#small([
        #lorem(14)

        #lorem(18)
      ])],
    ),
  );

  #let button-showcase() = component-card(
    title-text: strong("Button"),
    components: (
      align(center, stack(
        dir: ltr,
        spacing: t.unit.x,
        button(icon-name: "favorite", name: ""),
        button(icon-name: "favorite", name: "", hover: true),
        button(icon-name: "favorite", name: "", focus: true),
      )),
      grid(
        columns: 2,
        gutter: t.unit.x,
        button(name: "Hover", width: 100%, hover: true),
        button(name: "Focus", width: 100%, focus: true),
      ),
      stack(
        dir: ttb,
        spacing: t.unit.x,
        button(icon-name: "home", name: "Home", width: 100%),
        button(icon-name: "palette", name: "Theme", width: 100%, hover: true),
        button(icon-name: "search", name: "Search", focus: true, width: 100%),
      ),
    ),
  )

  #let toggle-showcase() = component-card(
    title-text: strong("Toggle"),
    components: (
      align(center, stack(
        dir: ttb,
        spacing: t.unit.x,
        toggle(),
        toggle(on: true),
        toggle(on: true, focus: true),
      )),
    ),
  )

  #let slider-showcase() = component-card(
    title-text: strong("Slider"),
    components: (
      align(center, stack(
        dir: ttb,
        spacing: t.unit.x,
        slider(value: 33%),
        slider(value: 66%, focus: true),
      )),
    ),
  )

  #grid(
    columns: (21 * t.unit.x, 19 * t.unit.x, 16 * t.unit.x, auto),
    column-gutter: t.unit.y,
    grid.cell(text-showcase()),
    grid.cell(button-showcase()),
    grid.cell(slider-showcase()),
    grid.cell(toggle-showcase()),
  )

  #v(t.unit.y)
]

