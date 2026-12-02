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
  primary: primary,
)

#let keep-case(doc) = doc

#let STYLE = (
  unbound: (
    name: "Unbound",
    font: (
      text: "Major Mono Display",
      icon: "Material Symbols Outlined",
    ),
    icon: (
      scale: 125%,
      fill: 1,
    ),
    weight: (
      base: 400,
      bold: 400,
    ),
    text: (
      heading: (
        size: 40pt,
        leading: 0.5em,
        spacing: 1.5em,
        case: lower,
      ),
      body: (
        size: 20pt,
        leading: 1.0em,
        spacing: 3em,
        case: lower,
      ),
    ),
    unit: (
      block: 64pt,
      spacing: 32pt,
      radius: 4pt,
      radius-widget: 4pt,
      stroke: 1pt,
    ),
  ),
  less: (
    name: "Less",
    font: (
      text: "JetBrains Mono",
      icon: "Material Symbols Sharp",
    ),
    icon: (
      scale: 150%,
      fill: 0,
    ),
    weight: (
      base: 600,
      bold: 800,
    ),
    text: (
      heading: (
        size: 28pt,
        leading: 0.5em,
        spacing: 2.5em,
        case: keep-case,
      ),
      body: (
        size: 14pt,
        leading: 1.0em,
        spacing: 2.5em,
        case: keep-case,
      ),
    ),
    unit: (
      block: 48pt,
      spacing: 24pt,
      radius: 0pt,
      radius-widget: 0pt,
      stroke: 1.5pt,
    ),
  ),
  terminal: (
    name: "Terminal",
    font: (
      text: "JetBrains Mono",
      icon: "Material Symbols Outlined",
    ),
    icon: (
      scale: 120%,
      fill: 0,
    ),
    weight: (
      base: 600,
      bold: 800,
    ),
    text: (
      heading: (
        size: 14pt,
        leading: 1.0em,
        spacing: 3.0em,
        case: upper,
      ),
      body: (
        size: 14pt,
        leading: 1.0em,
        spacing: 3.0em,
        case: lower,
      ),
    ),
    unit: (
      block: 42pt,
      spacing: 14pt,
      radius: 6pt,
      radius-widget: 6pt,
      stroke: 1pt,
    ),
  ),
  micro: (
    name: "Micro",
    font: (
      text: "Space Mono",
      icon: "Material Symbols Outlined",
    ),
    icon: (
      scale: 110%,
      fill: 0,
    ),
    weight: (
      base: 700,
      bold: 700,
    ),
    text: (
      heading: (
        size: 18pt,
        leading: 0.6em,
        spacing: 2.4em,
        case: upper,
      ),
      body: (
        size: 12pt,
        leading: 1.0em,
        spacing: 2.4em,
        case: upper,
      ),
    ),
    unit: (
      block: 32pt,
      spacing: 12pt,
      radius: 4pt,
      radius-widget: 2pt,
      stroke: 2.0pt,
    ),
  ),
  material: (
    name: "Material You",
    font: (
      text: "Google Sans Code",
      icon: "Material Symbols Rounded",
    ),
    icon: (
      scale: 125%,
      fill: 0,
    ),
    weight: (
      base: 500,
      bold: 700,
    ),
    text: (
      heading: (
        size: 20pt,
        leading: 0.5em,
        spacing: 2.2em,
        case: keep-case,
      ),
      body: (
        size: 14pt,
        leading: 1.0em,
        spacing: 2.2em,
        case: keep-case,
      ),
    ),
    unit: (
      block: 40pt,
      spacing: 16pt,
      radius: 12pt,
      radius-widget: 40pt,
      stroke: 1.5pt,
    ),
  ),
)

#let THEME = (
  uncolor: (
    name: "Uncolor",
    color: (
      background: PALETTE.mico.black,
      surface: PALETTE.mico.obsidian,
      subtext: PALETTE.mico.silver,
      text: PALETTE.mico.white,
      stroke: PALETTE.mico.carbon,
      primary: PALETTE.mico.white,
    ),
  ),
  iris: (
    name: "Iris",
    color: (
      background: black,
      ..mico-colors(primary: PALETTE.mico.violet),
    ),
  ),
  catppuccin-mocha: (
    name: "Catppuccin Mocha",
    color: (
      background: PALETTE.catppuccin-mocha.black,
      surface: PALETTE.catppuccin-mocha.obsidian,
      subtext: PALETTE.catppuccin-mocha.silver,
      text: PALETTE.catppuccin-mocha.white,
      stroke: PALETTE.catppuccin-mocha.obsidian,
      primary: PALETTE.catppuccin-mocha.purple,
    ),
  ),
)

#let APPEARANCE = (
  unnamed: (
    style: STYLE.micro,
    theme: THEME.iris,
  ),
  material-cat: (
    style: STYLE.material,
    theme: THEME.catppuccin-mocha,
  ),
  cat-term: (
    style: STYLE.terminal,
    theme: THEME.catppuccin-mocha,
  ),
  function: (
    style: STYLE.less,
    theme: THEME.uncolor,
  ),
  unruled: (
    style: STYLE.unbound,
    theme: THEME.uncolor,
  ),
)

#let current-style = state("style", STYLE.less)
#let current-theme = state("theme", THEME.uncolor)
#let design-mode = state("inspecting", false)
