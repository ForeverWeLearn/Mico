#import "lib/view/style-showcase.typ": style-showcase
#import "lib/appearance.typ": APPEARANCE, current-style, current-theme, inspect-mode
#import "lib/styled.typ": styled


#for (key, appearance) in APPEARANCE {
  current-style.update(appearance.style)
  current-theme.update(appearance.theme)

  show: styled
  style-showcase()
}

#inspect-mode.update(true)

#for (key, appearance) in APPEARANCE {
  current-style.update(appearance.style)
  current-theme.update(appearance.theme)

  show: styled
  style-showcase()
}
