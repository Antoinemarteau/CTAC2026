#import "globals.typ": *

#let orange = rgb("#eb811b")

/*
Title: Numerical tensor calculus for solving surface PDEs

Abstract: This work explores implementing Finite Element Exterior Calculus (FEEC) and leveraging it to elegantly solve surface PDEs without using tangent plane projection operators. We present a prototype of tensor algebra implemented using variance aware, component-storage optimized, tensor types, such as exterior (differential) forms. This enables the efficient and coordinate agnostic implementation of the differential operators from differential geometry. PDEs can be defined in the tangent space of a discrete, explicitly parametrized, manifold, without the need for manual specification of the differential operators on the manifold in the weak formulations written in the high level APIs. Beyond convenience, elegance, and generality, a proper FEEC implementation provides better physical consistency guaranties compared to the usual vector calculus APIs. Indeed, the change of coordinates of fields and differential operators between manifold coordinates and the reference element are determined by the operator and whether the indices of the tensor it acts on are co-variant or contra-variant. For example, no need to choose the correct conformity dependent Piola map, the tensor pushforward generalizes all of them.
*/

#show: metropolis-theme.with(
  aspect-ratio: "16-9",
  // footer: self => self.info.institution,
  config-info(
    title: [
      On solving surface PDE using finite elements on body-fitted $C^1$ discrete subdivision surfaces
    ],
    //subtitle: [... as an opportunity to save $h$-convergence rates of high order elements],
    author: [Antoine Marteau#super[†], Santiago Badia#super[†]],
    date: [The 23rd Biennial Computational Techniques and Applications Conference, December 11, 2026],
    institution: [#super[†]Monash University, Clayton, VIC, Australia],
    logo: image("/assets/logo_monash.svg", height: 20%),
  ),
  config-colors(
    primary: orange,
    primary-light: rgb("#d6c6b7"),
    secondary: rgb("#23373b"),
    neutral-lightest: rgb("#ffffff"),
    neutral-dark: rgb("#23373b"),
    neutral-darkest: rgb("#23373b"),
  ),
  config-common(
    new-section-slide-fn: none,
    // show-strong-with-alert: false,
    // show-bibliography-as-footnote: bib,
  ),
)

#set text(size: 17pt)
//#show math.equation: set text(font: "Fira Math")
//#set strong(delta: 100)
//#set par(justify: true)

#set list(spacing: 0.80em)
#set enum(spacing: 0.80em) // gap between items; the default is about 0.65em

// Do not number figures
#set figure(numbering: none)

// #set super(size: 1em, baseline: 0em)
#show strong: it => {
  text(black)[#it]
}

#show link: it => {
  text(eastern)[#it]
}
#show raw: it => {
  text(maroon)[#it]
}

// #set heading(numbering: numbly(
//   "{1}.",
//   default: "1.1",
// ))

//#title-slide(logo: image("/assets/logo_monash.svg",width: 62%))
#title-slide()

#include "slides/0_index.typ"
//#include "slides/1_feec.typ"
//#include "slides/2_gridap_implem.typ"
//#include "slides/3_hodge_laplacian.typ"
#include "slides/4_Loop_surfaces.typ"
#include "slides/5_conclusion.typ"
#include "slides/6_backup.typ"
