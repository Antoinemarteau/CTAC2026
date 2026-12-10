#import "/globals.typ": *

//= Introduction: building a 1D basis of continuous piecewise polynomials
//#components.progressive-outline(depth: 1)

== Context and motivation

Objective: numerical modelling of geometric-PDEs on boddy-fitted smooth discrete surfaces
- evolve geometry depending on surface PDE solutions
- continuous tangent and normal vectors//, intrinsinc formulation
- vector $H^1$ discrete spaces on surfaces of arbitrary topology
- surface evolution possibly depends on the solution of a surface PDE (biology applications)

== Subdivision surfaces (Charles Loop's)

#grid(
  columns: (1fr, 9cm),
  column-gutter: 1em,
  align: left,
  [

Advantages
- explicit parametrization with simple parameters (control nodes)
- $C^1$, $C^2$ almost everywhere, #footcite(<reif_unified_1995>)
- arbitrary topology

Challenges
- non-interpolating (geometric fitting needed)
- the Loop parametrization is not well-behaved and requires non-trivial adaptive mesh refinement #footcite(<dietz_subdivision_2023>)

$->$ $H^1$ vector-valued FE spaces mapped by Loop parametrization have not been studied


  ],
  [
  #figure(image("/assets/Loop_sphere_192_elements.png", width: 9cm), caption: [192 elements Loop mesh of a sphere, control vertices in red])
  ],
)

//#place(
//  horizon+right,
//  dx: 1em,
//  dy: +0cm,
//  [
//]
//)


//Mean: differential geometry
//- intrinsinc, coordinates agnostic differential operator and problem formulations
//- objects (fields, differential operators) capture more physical meaning and consistency guaranties
//- concise and generic analysis
//- Lie derivatives describes fields change with respect to evolving geometry

== Outline
//= Conforming high-order finite elements
#components.progressive-outline(depth: 1)



//== Context


// #pause
// `Gridap.jl` Julia library #footcite(<badia_gridap_2020>): advanced
//    numerical modelling of partial differential equations (PDEs)\
//   $->$ support
//      for FEM (conforming, DG), embeded FEM, polytopal method (HDG, HHO),
//      $h$-adaptive refinement, global $p$ refinement, distributed memory
//      parallelization and associated scalable multi-physics solvers... \
//   $->$ extensions for topology optimization, model order
//     reduction, geophysical flow problems
//
// #footcite(<arnold_finite_2018>)
// #figure(image("/assets/FEEC_table.png", height: 74%))


