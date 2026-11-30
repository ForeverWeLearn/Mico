#import "../styles.typ": PALETTES, STYLES, current-style
#import "../consts.typ": PANGRAM
#import "../styled.typ": styled
#import "../components.typ": *
#import "../utils.typ": *


#let style-showcase() = context {
  let s = current-style.get()

  styled()[
    #large(s.name)

    #table(
      columns: 3,
      align: (left + horizon, right + horizon, center + horizon),
      table.header("Unit"),
      "block", repr(s.unit.block), unit-block(s.unit.block),
      "spacing", repr(s.unit.spacing), unit-block(s.unit.spacing),
      "radius",
      repr(s.unit.radius),
      block(width: s.unit.radius * 2, height: s.unit.radius * 2, stroke: s.color.text, radius: s.unit.radius),

      "stroke", repr(s.unit.stroke), block(width: s.unit.block, height: s.unit.stroke, fill: s.color.text),
    )

    #stack(
      dir: ltr,
      spacing: s.unit.spacing,
      table(
        columns: 2,
        align: (horizon, center + horizon, center),
        table.header([*Font*]),
        ..for (key, value) in s.font { (key, value) },
      ),

      table(
        columns: 2,
        align: (left, right),
        table.header([*Weight*]),
        ..for (key, value) in s.weight { (text(key, weight: value), text(str(value), weight: value)) },
      ),
    )

    #table(
      columns: (auto, auto, auto, s.unit.spacing * 28),
      align: (horizon, center + horizon, center + horizon, center),
      table.header([*Text*]),
      "heading", repr(s.text.heading), repr(s.leading.heading), large(PANGRAM),
      "body", repr(s.text.body), repr(s.leading.body), lorem(20),
    )
    #table(
      columns: (s.unit.block, s.text.body * 12, s.text.body * 8, s.text.body * 14, s.text.body * 20),
      align: left + horizon,
      table.header("Palette"),
      ..for (key, value) in s.palette { color-row(key, value) },
    )

    #table(
      columns: (s.unit.block, s.text.body * 12, s.text.body * 8, s.text.body * 14, s.text.body * 20),
      align: left + horizon,
      table.header("Color"),
      ..for (key, value) in s.color { color-row(key, value) },
    )

    #let text-showcase() = stack-contained(
      components: (
        align(center, large("Monospace")),
        align(center, strong[Modern & Minimalistic]),
        align(center, [#subtext(strike("My")) Your Image Collection

          #subtext(lorem(8))]),
        align(center, grid(
          columns: 6,
          column-gutter: s.unit.spacing,
          row-gutter: s.unit.spacing,
          icon("interests"),
          icon("favorite"),
          icon("imagesmode"),
          icon("camera"),
          icon("palette"),
          icon("aspect_ratio"),

          icon("contrast"),
          icon("compare"),
          icon("tonality"),
          icon("transition_slide"),
          icon("transition_chop"),
          icon("category_search"),
        )),
      ),
    );

    #let button-showcase() = stack-contained(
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

    #let toggle-showcase() = stack-contained(
      components: (
        align(center, stack(
          dir: ltr,
          spacing: s.unit.spacing,
          toggle(),
          toggle(on: true),
        )),
      ),
    )

    #let slider-showcase() = stack-contained(
      components: (
        align(center, stack(
          dir: ttb,
          spacing: s.unit.spacing,
          slider(value: 33%),
        )),
      ),
    )

    #grid(
      columns: (6 * s.unit.block, 6 * s.unit.block, 6 * s.unit.block),
      column-gutter: s.unit.spacing,
      grid.cell(text-showcase()),
      grid.cell(button-showcase()),
      grid.cell(stack(dir: ttb, spacing: s.unit.spacing, toggle-showcase(), slider-showcase())),
    )

    #v(s.unit.spacing * 3)
  ]
}
