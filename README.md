# CTAC 2026 presentation

Slides for

"On solving surface PDE using finite elements on body-fitted $`C^1`$ discrete subdivision surfaces"

presented by Antoine Marteau ([@Antoinemarteau](https://github.com/Antoinemarteau))
at the 23rd Biennial Computational Techniques and Applications Conference
(CTAC 2026), December 11, 2026. Collaboration with Santiago Badia
([@santiagobadia](https://github.com/santiagobadia)).

### Abstract

In this work, we explore discretizing surface PDEs on Charles Loop’s
subdivision surfaces. Such surface are $`C^1`$, $`C^2`$ a.e. discrete surface
parametrized by a control mesh of triangles of the surface. They can
approximate surfaces of arbitrary topology at convergence rate $`> 3`$, and are
built using splines or piecewise spline spaces on each triangle of the control
mesh. We explore solving PDEs on the tangent space on such surfaces using
standard finite elements mapped to the surface by the subdivision geometric
map. This framework enables combining standard conforming finite element
discretization on a discrete surface admitting continuous normal and tangent
vector fields, paving the way towards easier and better-behaved resolution of
geometric PDEs.

<!-- This is commented out.

### Experiment source code

The source code used to generate the data and plots of the presentation will be
available [here](https://github.com/Antoinemarteau/shapefun_choice_experiments).

\-->

### Compiling the slides

The document is made using [Typst](https://typst.app/). To compile it, run

```bash
typst compile main.typ
```
