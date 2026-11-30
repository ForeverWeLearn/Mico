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

#let primary-colors(primary: PALETTES.default.white) = (
  background: PALETTES.default.black.mix((primary, 5%)),
  surface: PALETTES.default.black.mix((primary, 15%)),
  subtext: PALETTES.default.silver.mix((primary, 30%)),
  text: PALETTES.default.white.mix((primary, 15%)),
  stroke: primary.transparentize(85%),
  table-header: primary,
  button: primary,
  slider: primary,
  toggle: primary,
)

#let MICO = (
  name: "Mico",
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
  palette: PALETTES.default,
  color: (
    background: PALETTES.default.black,
    surface: PALETTES.default.obsidian,
    subtext: PALETTES.default.silver,
    text: PALETTES.default.white,
    stroke: PALETTES.default.carbon,
    table-header: PALETTES.default.white,
    button: PALETTES.default.white,
    slider: PALETTES.default.white,
    toggle: PALETTES.default.white,
  ),
)

#let STYLES = (
  mico: MICO,
  solid-white: (
    ..MICO,
    name: "Mico Mono",
    color: (
      background: black,
      ..primary-colors(primary: PALETTES.default.white),
    ),
  ),
  default-violet: (
    ..MICO,
    name: "Mico Violet",
    color: (
      background: black,
      ..primary-colors(primary: PALETTES.default.violet),
    ),
  ),
  default-lime: (
    ..MICO,
    name: "Mico Lime",
    color: (
      background: black,
      ..primary-colors(primary: PALETTES.default.lime),
    ),
  ),
)

#let current-style = state("style", STYLES.mico)
