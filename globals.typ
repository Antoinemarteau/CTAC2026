#import "@preview/ouset:0.2.0": *
#import "@preview/touying:0.6.1": *
#import themes.metropolis: *

#let footcite(label, more: none) = {
  cite(label)
  footnote[#cite(label, form: "full", style: "/minimal-for-footnote.csl") #more]
  //text(size: 10pt)[
  //  #footnote[ //#cite(label)
  //    #cite(label, form: "full", style: "/minimal-for-footnote.csl"))
  //  ]
  //]
}


#set list(spacing: 1.2em)
#set enum(spacing: 1.2em) // gap between items; the default is about 0.65em

#let wong_orange = rgb("#e69f00")
#let wong_lightblue = rgb("#56b4e9")
#let wong_green = rgb("#009e73")
#let wong_yellow = rgb("#f0e442")
#let wong_blue = rgb("#0072b2")
#let wong_red = rgb("#d55e00")
#let wong_pink = rgb("#cc79a7")
