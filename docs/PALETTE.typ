#import "lib/appearance.typ": PALETTE, current-style
#import "lib/components.typ": color-table
#import "lib/styled.typ": styled
#import "lib/utils.typ": kebab-to-title


#show: styled
#context {
  let style = current-style.get()

  set page(width: style.unit.block * 20)

  for (palette-key, palette) in PALETTE {
    color-table(header: kebab-to-title(palette-key), palette)
  }
}
