#import "lib/utils.typ": kebab-to-title
#import "lib/view/appearance-showcase.typ": *
#import "lib/appearance.typ": *
#import "lib/template.typ": *


#design-mode.update(true)

#for (key, appearance) in APPEARANCE {
  current-style.update(appearance.style)
  current-theme.update(appearance.theme)

  show: template

  appearance-showcase(header: kebab-to-title(key))
}
