#import "lib/appearance.typ": PALETTE, current-style
#import "lib/widgets.typ": color-table
#import "lib/utils.typ": kebab-to-title
#import "lib/template.typ": *


#show: template

#context {
  let style = current-style.get()

  set page(width: style.unit.block * 22)

  for (i, (palette-key, palette)) in PALETTE.pairs().enumerate() {
    color-table(header: kebab-to-title(palette-key), palette)
    if i < PALETTE.len() - 1 {
      pagebreak()
    }
  }
}
