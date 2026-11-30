#import "lib/view/style-showcase.typ": style-showcase
#import "lib/styles.typ": STYLES, current-style

#for (key, style) in STYLES {
  current-style.update(style)
  style-showcase()
}
