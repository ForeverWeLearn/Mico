#import "const.typ": PX


#let default-theme = (
  font: (
    family: (
      text: "JetBrains Mono",
      icon: "Material Symbols Outlined",
    ),
    weight: (
      normal: 600,
      bold: 900,
    ),
    size: (
      sm: 12pt * PX,
      md: 16pt * PX,
      lg: 24pt * PX,
    ),
  ),
  leading: (
    sm: 1.333em,
    md: 1.0em,
    lg: 0.5em,
  ),
  color: (
    bg: oklch(16%, 0, 0deg),
    bg-1: oklch(24%, 0, 0deg),
    bg-2: oklch(32%, 0, 0deg),
    fg-2: oklch(65%, 0, 0deg),
    fg-1: oklch(80%, 0, 0deg),
    fg: oklch(95%, 0, 0deg),
    stroke: oklch(32%, 0, 0deg),
  ),
  unit: (
    x: 16pt * PX,
    y: 48pt * PX,
  ),
  radius: (
    base: 8pt * PX,
    button: 24pt * PX,
    toggle: 12pt * PX,
  ),
  thickness: (
    stroke: 1.5pt * PX,
  ),
  ratio: (
    icon: 125%,
  ),
)


#let catppuccin-mocha-theme = (
  font: (
    family: (
      text: "JetBrains Mono",
      icon: "Material Symbols",
    ),
    weight: (
      normal: 600,
      bold: 900,
    ),
    size: (
      sm: 12pt * PX,
      md: 16pt * PX,
      lg: 28pt * PX,
    ),
  ),
  leading: (
    sm: 1.333em,
    md: 1.0em,
    lg: 0.5em,
  ),
  color: (
    bg: oklch(16%, 0, 0deg),
    bg-1: oklch(24%, 0, 0deg),
    bg-2: oklch(32%, 0, 0deg),
    fg-2: oklch(65%, 0, 0deg),
    fg-1: oklch(80%, 0, 0deg),
    fg: oklch(95%, 0, 0deg),
    stroke: oklch(32%, 0, 0deg),
  ),
  unit: (
    x: 16pt * PX,
    y: 48pt * PX,
  ),
  radius: (
    base: 8pt * PX,
    button: 24pt * PX,
    toggle: 12pt * PX,
  ),
  thickness: (
    stroke: 1.5pt * PX,
  ),
  ratio: (
    icon: 125%,
  ),
)
