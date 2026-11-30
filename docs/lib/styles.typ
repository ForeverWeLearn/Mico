#let PALETTES = (
  default: (
    black: oklch(16%, 0, 0deg),
    obsidian: oklch(24%, 0, 0deg),
    carbon: oklch(32%, 0, 0deg),
    silver: oklch(65%, 0, 0deg),
    white: oklch(95%, 0, 0deg),
    red: oklch(69%, 0.19, 28deg),
    flame: oklch(71%, 0.18, 35deg),
    orange: oklch(72%, 0.15, 61deg),
    honey: oklch(78%, 0.14, 75deg),
    yellow: oklch(80%, 0.15, 86deg),
    lime: oklch(78%, 0.19, 127deg),
    green: oklch(76%, 0.19, 143deg),
    cyan: oklch(78%, 0.12, 210deg),
    blue: oklch(72%, 0.14, 250deg),
    violet: oklch(67%, 0.18, 288deg),
    purple: oklch(72%, 0.21, 314deg),
    pink: oklch(71%, 0.2, 0deg),
  ),
);

#let STYLES = (
  default: (
    unit: (
      block: 48pt,
      spacing: 16pt,
      radius: 8pt,
      stroke: 1.5pt,
    ),
    scale: (
      icon: 125%,
      cursor: 100%,
    ),
    font: (
      text: "JetBrains Mono",
      icon: "Material Symbols Outlined",
    ),
    weight: (
      base: 600,
      bold: 900,
    ),
    text: (
      body: 14pt,
      heading: 28pt,
    ),
    leading: (
      body: 1.0em,
      heading: 0.5em,
    ),
    color: (
      background: PALETTES.default.black,
      surface: PALETTES.default.obsidian,
      subtext: PALETTES.default.silver,
      text: PALETTES.default.white,
      stroke: PALETTES.default.carbon,
      button: PALETTES.default.flame,
      slider: PALETTES.default.violet,
      toggle: PALETTES.default.lime,
    ),
  ),
)

#let styled(s: STYLES.default, doc) = {
  set page(
    width: s.text.body * 100,
    height: auto,
    margin: (x: s.text.body * 8, y: s.text.body * 8),
    fill: s.color.background,
  )

  set text(
    font: s.font.text,
    size: s.text.body,
    weight: s.weight.base,
    fill: s.color.text,
  )
  show strong: set text(weight: s.weight.bold)
  set strike(stroke: s.unit.stroke, extent: s.unit.spacing / 4)

  set par(leading: s.leading.body, spacing: s.leading.body * 3)

  set table(
    stroke: (x, y) => if y == 0 { 1pt + s.color.text } else if y == 1 { (top: 1pt + s.color.text) },
    fill: (x, y) => if y == 0 { s.color.text } else { s.color.background },
    align: (x, y) => center + horizon,
    inset: s.unit.spacing,
  )
  show table: it => block(
    breakable: false,
    radius: s.unit.radius,
    stroke: s.unit.stroke + s.color.stroke,
    clip: true,
    it,
  )
  show table.cell.where(y: 0): set text(fill: s.color.background, weight: s.weight.bold)

  doc
}
