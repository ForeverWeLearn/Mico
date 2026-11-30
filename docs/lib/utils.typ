#import "consts.typ": PX


#let to-rgb(c) = {
  let (r, g, b, a) = rgb(c).components()
  (
    "rgb("
      + repr(int(calc.round(r / 1% * 2.55)))
      + ", "
      + repr(int(calc.round(g / 1% * 2.55)))
      + ", "
      + repr(int(calc.round(b / 1% * 2.55)))
      + ")"
  )
}

#let to-oklch(c) = {
  let (l, chroma, h, alpha) = oklch(c).components()
  "oklch(" + repr(l) + ", " + str(calc.round(chroma, digits: 3)) + ", " + repr(h) + ")"
}

#let pt-to-px(p, truncate: true) = {
  let truncate = calc.trunc(p / PX / 1pt)
  let estimate = calc.round(p / PX / 1pt, digits: 1)
  repr(if calc.abs(truncate - estimate) < 0.01 { truncate } else { estimate }) + "px"
}
