#import "consts.typ": PX

#let ljust(s, width, fill: " ") = {
  let pad = calc.max(0, width - s.clusters().len())
  s + fill * pad
}

#let rjust(s, width, fill: " ") = {
  let pad = calc.max(0, width - s.clusters().len())
  fill * pad + s
}

#let to-rgb(c) = {
  let (r, g, b, a) = rgb(c).components()
  (
    rjust(str(int(r / 1% * 2.55)), 3)
      + ", "
      + rjust(str(int(calc.round(g / 1% * 2.55))), 3)
      + ", "
      + rjust(str(int(calc.round(b / 1% * 2.55))), 3)
  )
}

#let to-oklch(c) = {
  let (l, chroma, h, alpha) = oklch(c).components()
  (
    highlight(ljust(str(calc.round(l / 100%, digits: 3)), 5), fill: luma(l * 0.7))
      + " "
      + highlight(ljust(str(calc.round(chroma, digits: 3)), 5), fill: luma(chroma / 4 * 1000%))
      + " "
      + highlight(ljust(str(calc.round(h / 1deg, digits: 3)), 7), fill: oklch(65%, 0.12, h))
  )
}

#let pt-to-px(p, truncate: true) = {
  let truncate = calc.trunc(p / PX / 1pt)
  let estimate = calc.round(p / PX / 1pt, digits: 1)
  repr(if calc.abs(truncate - estimate) < 0.01 { truncate } else { estimate }) + "px"
}

#let kebab-to-title(s) = {
  s
    .split("-")
    .map(word => {
      if word.len() > 0 {
        upper(word.first()) + word.slice(1)
      } else {
        ""
      }
    })
    .join(" ")
}
