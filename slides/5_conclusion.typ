#import "/globals.typ": *

== Conclusions

In summary
- Loop subdivision implement $C^2$ _a.e._ surface parametrisations
- the parametrisations is non-polynomial, with smoothness & approximation power loss at E.V.s
- surface fitting is not trivial and matters
- optimal convergence rates of geometry fit and FE require local adaptivity (grading) near E.V.

#v(1em)
Next
- write the analysis of the grading thresholds properly
- modified Loop surfaces to have $λ=1/2$ at E.V. ?
- Mixed-FE problems (complexes) on Loop surfaces
- time dependent & geometric PDE
- intrinsinc definition of frames & direction vector ?
- Finite Element Tensor Calculus ?


== References

#[
#set text(size: 11pt)
#bibliography("../bibliography.bib", title: none, )
]


== The end

Thank you for your attention.

#align(center, text(size: 30pt)[Any questions?])

#grid(
  columns: 2,
  align: horizon,
  gutter: 4cm,
  [
    *Ressources*
    - Slides: #link("https://github.com/Antoinemarteau/CTAC2026")[github.com/Antoinemarteau/CTAC2026]
    //- WIP FEEC Gridap branch: #link("https://github.com/gridap/Gridap.jl/compare/master...tensor-variance-prototype")[github.com/gridap/Gridap.jl/tree/tensor-variance-prototype]
    //- Experiment codes: available later //#link("https://github.com/Antoinemarteau/shapefun_choice_experiments")[github.com/Antoinemarteau/shapefun_choice_experiments]

    *Contact:*
    - #box(image("/assets/icon_mail.svg", height: 0.8em)) ~`antoine.marteau@monash.edu`
    - #box(image("/assets/icon_globe.svg", height: 0.8em)) ~#link("https://research.monash.edu/en/persons/antoine-marteau/")[research.monash.edu/en/persons/antoine-marteau/]
    - #box(image("/assets/icon_github.svg", height: 0.8em)) ~#link("https://github.com/Antoinemarteau")[Antoinemarteau]
    ],
  [ #h(5cm)#figure(image("/assets/qrcode.svg", height: 50%), caption: [slides]) ] // TODO update it
)


