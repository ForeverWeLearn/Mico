#let PALETTE = (
  mico: (
    black: oklch(16%, 0, 0deg),
    obsidian: oklch(24%, 0, 0deg),
    carbon: oklch(32%, 0, 0deg),
    silver: oklch(72%, 0, 0deg),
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
  catppuccin-mocha: (
    black: oklch(18.3%, 0.020, 284.204deg), // Crust
    obsidian: oklch(24.3%, 0.030, 283.911deg), // Base
    carbon: oklch(40.4%, 0.032, 280.152deg), // Surface 1
    silver: oklch(75.1%, 0.040, 273.932deg), // Subtext 0
    white: oklch(87.9%, 0.043, 272.277deg), // Text

    red: oklch(75.6%, 0.130, 2.764deg), // Red
    flame: oklch(88.0%, 0.042, 17.975deg), // Flamingo
    orange: oklch(82.4%, 0.101, 52.629deg), // Peach
    honey: oklch(91.9%, 0.070, 86.528deg), // Yellow
    yellow: oklch(91.9%, 0.070, 86.528deg), // Yellow
    lime: oklch(85.8%, 0.109, 142.715deg), // Green
    green: oklch(85.8%, 0.109, 142.715deg), // Green
    cyan: oklch(84.7%, 0.083, 210.255deg), // Sky
    blue: oklch(76.6%, 0.111, 259.885deg), // Blue
    violet: oklch(81.7%, 0.091, 277.309deg), // Lavender
    purple: oklch(78.7%, 0.119, 304.769deg), // Mauve
    pink: oklch(87.0%, 0.075, 336.304deg), // Pink
  ),
);

#let mico-colors(primary: PALETTE.mico.white) = (
  background: PALETTE.mico.black.mix((primary, 5%)),
  surface: PALETTE.mico.black.mix((primary, 15%)),
  subtext: PALETTE.mico.silver.mix((primary, 30%)),
  text: PALETTE.mico.white.mix((primary, 15%)),
  stroke: PALETTE.mico.black.mix((primary, 30%)),
  inspect: PALETTE.mico.silver.mix((primary, 30%)),
  table-header: primary,
  button: primary,
  slider: primary,
  toggle: primary,
)

#let STYLE = (
  modern: (
    name: "Future",
    font: (
      text: "JetBrains Mono",
      icon: "Material Symbols Outlined",
    ),
    weight: (
      base: 600,
      bold: 800,
    ),
    text: (
      body: 14pt,
      heading: 28pt,
    ),
    leading: (
      body: 1.0em,
      heading: 0.5em,
    ),
    paragraph-spacing-multiple: 2.5,
    unit: (
      block: 48pt,
      spacing: 24pt,
      radius: 0pt,
      stroke: 1.5pt,
    ),
    scale: (
      icon: 150%,
    ),
  ),
  terminal: (
    name: "Terminal",
    font: (
      text: "JetBrains Mono",
      icon: "Material Symbols Outlined",
    ),
    weight: (
      base: 600,
      bold: 800,
    ),
    text: (
      body: 14pt,
      heading: 14pt,
    ),
    leading: (
      body: 1.0em,
      heading: 1.0em,
    ),
    paragraph-spacing-multiple: 3.0,
    unit: (
      block: 42pt,
      spacing: 16pt,
      radius: 6pt,
      stroke: 1.5pt,
    ),
    scale: (
      icon: 120%,
    ),
  ),
  mono: (
    name: "Mini",
    font: (
      text: "Space Mono",
      icon: "Material Symbols Outlined",
    ),
    weight: (
      base: 700,
      bold: 700,
    ),
    text: (
      body: 12pt,
      heading: 18pt,
    ),
    leading: (
      body: 1.0em,
      heading: 0.6em,
    ),
    paragraph-spacing-multiple: 2.4,
    unit: (
      block: 32pt,
      spacing: 12pt,
      radius: 4pt,
      stroke: 2.0pt,
    ),
    scale: (
      icon: 125%,
    ),
  ),
  material: (
    name: "Material",
    font: (
      text: "Space Mono",
      icon: "Material Symbols Outlined",
    ),
    weight: (
      base: 600,
      bold: 800,
    ),
    text: (
      body: 14pt,
      heading: 20pt,
    ),
    leading: (
      body: 1.0em,
      heading: 0.5em,
    ),
    paragraph-spacing-multiple: 2.2,
    unit: (
      block: 40pt,
      spacing: 16pt,
      radius: 20pt,
      stroke: 1.5pt,
    ),
    scale: (
      icon: 120%,
    ),
  )
)

#let THEME = (
  mono: (
    name: "Mono",
    palette: PALETTE.mico,
    color: (
      background: PALETTE.mico.black,
      surface: PALETTE.mico.obsidian,
      subtext: PALETTE.mico.silver,
      text: PALETTE.mico.white,
      stroke: PALETTE.mico.carbon,
      inspect: PALETTE.mico.silver,
      table-header: PALETTE.mico.white,
      button: PALETTE.mico.white,
      slider: PALETTE.mico.white,
      toggle: PALETTE.mico.white,
    ),
  ),
  violet: (
    name: "Iris",
    palette: PALETTE.mico,
    color: (
      background: black,
      ..mico-colors(primary: PALETTE.mico.violet),
    ),
  ),
  catppuccin-mocha: (
    name: "Catppuccin Mocha",
    palette: PALETTE.catppuccin-mocha,
    color: (
      background: PALETTE.catppuccin-mocha.black,
      surface: PALETTE.catppuccin-mocha.obsidian,
      subtext: PALETTE.catppuccin-mocha.silver,
      text: PALETTE.catppuccin-mocha.white,
      stroke: PALETTE.catppuccin-mocha.obsidian,
      inspect: PALETTE.catppuccin-mocha.carbon,
      table-header: PALETTE.catppuccin-mocha.purple,
      button: PALETTE.catppuccin-mocha.purple,
      slider: PALETTE.catppuccin-mocha.purple,
      toggle: PALETTE.catppuccin-mocha.purple,
    ),
  ),
)

#let APPEARANCE = (
  mico: (
    style: STYLE.modern,
    theme: THEME.mono,
  ),
  violet: (
    style: STYLE.mono,
    theme: THEME.violet,
  ),
  catppuccin-mocha: (
    style: STYLE.terminal,
    theme: THEME.catppuccin-mocha,
  ),
  catppuccin-material: (
    style: STYLE.material,
    theme: THEME.catppuccin-mocha,
  ),
)

#let current-style = state("style", STYLE.terminal)
#let current-theme = state("theme", THEME.mono)
#let inspect-mode = state("inspecting", false)
