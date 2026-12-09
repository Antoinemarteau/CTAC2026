#import "/globals.typ": *


= Subdivision surfaces (Charles Loop's)
//#components.progressive-outline(depth: 1)

== Subdivision surfaces (Charles Loop's): 222 box-splines on type I lattice

#grid(
  columns: (1fr, 9cm),   // two equal-width columns
  column-gutter: 1em,
  align: left,
  [
  Consider the _222 box-splines_, which are locally supported $C^2$ order 4
  splines defined at the vertices of an infinite regular triangular lattice.

  In each triangle, the sum of all the 222 box-splines span the space\ $ PP^3 ⊕
  "span"{v^4 − 2v^3 w, w^4 − 2v w^3}$ of dimension 12.

  These splines have _subdivision_ properties: if the triangles are
  quadrisected, there is a simple change of basis to the splines on the refined
  lattice.
  #figure(image("/assets/loop_rules.svg", height: 4cm))
  Furthermore, the graph of a 222 box-spline is the limit set of its support
  lattice subdivided infininitly many times, with the central vertex starting
  with $z=1$ and the others $z=0$.
  ],
  [
    #figure(image("/assets/b222_support.png", width: 6cm),
      caption: text(size: 14pt)[222 box-spline support in the "type I" lattice])
    #figure(image("/assets/b222.svg", width: 9cm),
      caption: text(size: 14pt)[222 box-splines graph])
  ],
)


== Subdivision surfaces (Charles Loop's): regular control mesh

#grid(
  columns: (1fr, 8.8cm),   // two equal-width columns
  column-gutter: 1em,
  align: left,
  [
  Let $K = { K_j }_j$ be a _control mesh_ made of _control triangles_ $K_j ⊂
  RR^3$.

  The Loop _control patch_ $P_j$ of an element $K_j$ is the union of all
  the control triangles adjascent to the vertices of $K_j$. Let $c_(i, j)$
  be the nodes of $P_j$.

  A vertex of $K_j$ is said to be _regular_ if it has valence $6$.
  //The control patch of a $K_j$ with three regular vertices is called a _regular patch_.

  If $K$ only has regular elements, it defines a discrete surface

    $ S_h = union.big_(j) S_(h,j), quad   S_(h,j) = s_j (hat(T)) =  sum_(i=1)^12 c_(i,j) med b_i (hat(T)), $

  where $bold(s) = {s_j}_j$ is the _natural_ Loop parametrization, $hat(T)$ the
  reference triangle, and $b_i$ the Bezier form of the 222 box-spline of the
  patch vertex $i$ restricted to the central triangle ($K_j$ above).

  $S_h$ is topologically equivalent to $K$. It is also the limite set obtained by subdividing $K$ infinitly many times.
  ],
  [
    #figure(image("/assets/Loop_reg_patch.png", width: 6cm),
      caption: text(size: 14pt)[Regular patch topology])
    #figure(image("/assets/Loop_torus.png", width: 9cm),
      caption: text(size: 14pt)[Torus Loop-mesh with control nodes])
  ],
)

== Subdivision surfaces (Charles Loop's): irregular control patch, vertices & Loop splines

#grid(
  columns: (1fr, 10cm),
  column-gutter: 1em,
  align: left,
  [

  A vertex of valence $N != 6$ is an _extraordinary vertex_ (E.V.).

  A control mesh $K$ containing E.V.s defines $S_h$ as the limit of $K^n$, $K$
  subdivided $n$ times, as $n -> ∞$.

  This requires a new subdivision rule at an E.V., it is\ $(1 - N ω_N) med
  "E.V." + ω_N sum "neighbours"$,
  $ ω_N = 1/N (5/8 - (3/8 + 1/4 cos (2π)/N)^2). $

  Explicit parametrization around the E.V. is obtained by recursively
  subdividing the reference element in inner rings that yield regular patches,
  forming a partition of tiles $Δ_k^n$ for $k in {1,2,3}$ and $n >= 1$.

  ],
  [
    #figure(image("/assets/ev_hole_filling.svg", width: 7cm),
      //caption: text(size: 14pt)[irregular element: support partition of the piecewise splines]
  )
    #figure(image("/assets/Loop_irreg_reffe.png", width: 6cm))
      //caption: text(size: 14pt)[support partition of the piecewise splines])
  ],
)

== Polar artifact: Loop splines at an E.V.

#grid(
  columns: (1fr, 7cm),
  column-gutter: 1em,
  align: left,
  [
  At an E.V., $P_j$ has $N + 6$ nodes $bold(c)_j = (c_(i,j))_i$. On the tile $Δ_k^n$,
  $P_j$ subdivided $n$ times is regular #footcite(<stam_evaluation_1998>):
  $ s_j (hat(x)) = sum_(i=1)^12 (P_k A^(n-1) bold(c)_j)_i med b_i (t_(n,k) (hat(x))), quad hat(x) ∈ Δ_k^n $
  $A$: subdivision matrix, $P_k$: subdivides once more (with the outer ring)
  and picks the 12 nodes of $Δ_k^1$, $t_(n,k)$: affine map $Δ_k^n -> hat(T)$.

  $ A = V Λ V^(-1), quad Λ = "diag"(1, λ, λ, λ_3, ..., λ_i, ...), quad 1 > λ > λ_3 >= … > 0 $
  $λ = 3/8 + 1/4 cos (2π)/N$ depends on $N$ only: $λ = 1/2$ iff $N = 6$.
  ],
  [
    #figure(image("/assets/Loop_irreg_reffe.png", width: 5.4cm))
    #figure(image("/assets/fig_mapped_element_N3.svg", width: 6cm),
      caption: text(size: 14pt)[$s_j (hat(T))$ at an E.V. with $N = 3$: rings shrink by
      $λ = 1\/4$ (dashed: $1\/2$)])
  ],
)

== Polar artifact: the natural parametrization diverges

#grid(
  columns: (1fr, 7cm),
  column-gutter: 1em,
  align: left,
  [
  Eigen-splines $φ_i$: Loop splines $times$ column $i$ of $V$, so that
  $φ_i (hat(x)\/2) = λ_i φ_i (hat(x))$. The parametrization admits the expansion
  $ s_j (hat(x)) = sum_i (V^(-1) bold(c)_j)_i med φ_i (hat(x)) = sum_i (V^(-1) bold(c)_j)_i med |hat(x)|^(α_i) med G_i (hat(x)) $
  where $α_i = log_2(1\/λ_i)$, and $G_i$ are bounded and oscillating, $G_i (hat(x)\/2) = G_i (hat(x))$.

  First terms: the E.V.'s limit point ($λ_0 = 1$), then $|hat(x)|^α$, $α = log_2 (1\/λ)$.

  $Δ_k^n$ has size $2^(-n)$ in $hat(T)$ but $λ^n$ on $S_h$: $D s_j ∼ |hat(x)|^(α - 1)$
  $-> 0$ ($N < 6$) or $∞$ ($N > 6$). $s_j$ is singular at the E.V., $S_h$ is $C^1$.
  ],
  [
    #figure(image("/assets/fig_mapped_element_N3.svg", width: 6cm),
      caption: text(size: 14pt)[$s_j (hat(T))$ at an E.V. with $N = 3$: rings shrink by
      $λ = 1\/4$ (dashed: $1\/2$)])
    #table(
      columns: 3,
      align: center,
      stroke: none,
      table.hline(),
      table.header([$N$], [$λ$], [$α$]),
      table.hline(stroke: 0.5pt),
      [3], [0.250], [2.00],
      [4], [0.375], [1.42],
      [5], [0.452], [1.14],
      [6], [0.500], [1],
      [8], [0.552], [0.86],
      table.hline(),
    )
  ],
)

== Polar artifact: approximation property

Arden's local estimate #footcite(<arden_approximation_2001>): let $Q_n$ be a local
projection onto the space of Loop functions on $K^n$, that
- commutes with subdivision, and
- is exact near an E.V. on the polynomials of degree $r-2$ on $S_h$.

For a smooth $f$, on the element $K_j^n$ at the E.V.,
$ norm(f - Q_n f)_(H^s (K_j^n)) <= C_f med λ^(n(r-s)), quad 0 <= s < r <= 3 . $

$K_j^n$ has size $h_n = 2^(-n)$ in $hat(T)$ but $λ^n = h_n^α$ on $S_h$, so the
error at the E.V. is $h_n^(α(r-s))$, against $h_n^(4-s)$ on regular elements, with
- $r = 3$ for Loop splines, which miss the quadratics on $S_h$,
- $r = 2$ for $PP^3$ in $hat(x)$, which misses the linear functions on $S_h$.

== Subdivision surfaces (Charles Loop's): irregular control patch, vertices & Loop splines

#grid(
  columns: (1fr, 1cm),
  column-gutter: 1em,
  align: left,
  [

  During subdivision, vertices valence is un-changed, and inserted vertices are
  regular:\
  $->$ the number of E.V. is fixed from the initial $K$.\
  $->$ the overhead of evaluation and integration on irregular elements gets amortized with refinement

    #grid(
      columns: (1fr, 1fr),
      align: bottom,
      [#figure(image("/assets/CC_control_mesh.png", width: 6cm),
      caption: text(size: 14pt)[Quad control mesh,\ all vertices are irregular])],
      [#figure(image("/assets/CC_anuli.png", width: 7cm),
      caption: text(size: 14pt)[Catmull-Clark Subdivision surface #footcite(<barendrecht_efficient_2018>)])],
    )
  ],
  [
  ],
)


= Geometry approximation
#components.progressive-outline(depth: 1)

== Geometry approximation: parametrization fit

#grid(
  columns: (1fr, 9cm),
  column-gutter: 1em,
  align: left,
  [

    Let $S ⊂ RR^3$ be a 2D surfaces smooth in $RR^3$.
    We assume $S$ admits a smooth piecewise parametrization

        $ S = union.big_k σ_k (U_k), $

    with parametrization domains ${U_k, σ_k}$ where $U_k$ are opens in $RR^2$.

  Each $U_k$ is meshed with triangles, and $U_k^n$ denotes this _parametrization domain mesh_
  refined $n$ times ($U_k^0$ unrefined).

  Mapping the nodes of ${U_k^n}_k$ by
  $σ$ gives an approximate control mesh $K^n$. But Loop surfaces are
  non-interpolating, so the control nodes need to be fitted.

  ],
  [
    #image("/assets/Loop_sphere_192_elements.png", width: 7cm) 192 elements Loop mesh of a sphere, control vertices in red
  ],
)


== Geometry approximation: parametrization fit

#grid(
  columns: (1fr, 10cm),
  column-gutter: 1em,
  align: left,
  [

  Idea: fitting Loop maps of the refined $U_k^n$ to $σ$ using the $L^2$ fit

  $ sum_j integral_(hat(T)) norm((σ_(k(j)) ∘ Φ_j) (hat(x)) - s_j (hat(x)))^2  dif hat(x) $

  where $Φ_j: hat(T) -> U_(k(j))^n$ is the affine map onto element $j$
  of the parametrization domain mesh $U_(k(j))^n$.

  Problem
    - some patches $P_j$ overlap between $U_1$ and $U_2$,
    - $σ$ is only $C^0$ on $P_j$ containing $∂U_1 union ∂U_2$, fitted with $C^2$ a.e. $bold(s)$,

    - so rate is loss at parametrization domains interfaces.
      //- the geometric error convergence highly depends on the quality of the ${σ_k}_k$, and how they glue between parametrization domains.

    Fortunately, we want to fit $S$, not $σ$.

  ],
  [
    #figure(image("/assets/fig_geo_fit_parametric.svg", width: 10cm))
  ],
)


== Geometry approximation: closest-point minimization

#grid(
  columns: (1fr, 10cm),
  column-gutter: 1em,
  align: left,
  [

    Better idea: fit the closest point projection.

  Let $bold(s)^0 = {s^0_j}_j$ be the $L^2$ f‌it of $σ$ at coarse ref‌inement ${U_k^0}_k$, and
  $ π: S_h^0 -> S $
  the closest-point projection from the surface $S_h^0$ of $bold(s)^0$ to $S$, assumed well-defined.

    - $bold(s)$ is the $L^2$ f‌it of $π ∘ bold(s)^0$ at f‌ine ref‌inement

    $ sum_j integral_(hat(T)) norm(pi( bold(s)^0 (hat(x)))  - s_j (hat(x)))^2  dif hat(x) $

    $π$ moves $bold(s)^0$ along the normal only: $bold(s)$ keeps the layout of $bold(s)^0$, $C^2$
  on $union.big_k U_k$ across $∂U_1 union ∂U_2$, $σ$ is only used at the coarsest refinement.
  ],
  [
    #figure(image("/assets/fig_geo_fit_closestpoint.svg", width: 10cm))
  ],
)

== Geometry approximation: multi-resolution grading at E.V.

#grid(
  columns: (1fr, 11cm),
  column-gutter: 1em,
  align: left + horizon,
  [

  Next issue: loss of rate due to parametrization loss of smoothness near E.V.s:
  geometric error $h^(3α)$ in $L^2$ and $h^(2α)$ in $H^1$, slower
  than $h^4$ if $N >= 5$ and $h^3$ if $N >= 4$.

  //Few elements are near the
  //E.V.s, but their share grows with the level: the cap only shows on fine
  //meshes.

  Solution: local mesh adaptivity, multi-resolution Loop surface.\
  Add finer "levels" toward each E.V., fitted by closest point, down to the
  element size in $hat(T)$
  $ h |hat(x)|^(1-β) quad (β = 1: "uniform") . $
  The element at the E.V., of size $h^(1\/β)$, has error #box($h^(α(3-s)\/β) = o(h^(4-s))$) if
  $ β < (3α)/4 quad (L^2, "used here"), quad β < (2α)/3 quad (H^1) . $
  ],
  [
    #text(size: 14pt)[
    Icosahedral sphere ($N = 5$, $3α = 3.43$)
    #table(
      columns: 4,
      align: (left, center, center, center),
      stroke: none,
      table.hline(),
      table.header([levels], [3→4], [4→5], [5→6]),
      table.hline(stroke: 0.5pt),
      table.cell(colspan: 4)[_uniform closest-point fit_],
      [rate near the E.V.s], [3.35], [3.41], [3.44],
      [rate on $S_h$], [4.22], [4.00], [3.72],
      [share near the E.V.s], [24 %], [54 %], [80 %],
      table.cell(colspan: 4)[_multi-resolution_],
      [rate on $S_h$], [4.36], [4.36], [4.31],
      [share near the E.V.s], [2 %], [3 %], [5 %],
      table.hline(),
    )
    #text(size: 12pt)[Near the E.V.s: within one edge of $K$. Share of the squared $L^2$ distance to $S$.]
    ]
  ],
)

== Geometry approximation: multi-resolution grading at E.V.

#figure(image("/assets/fig_geometry_convergence.svg", width: 25cm),
  caption: text(size: 14pt)[$L^2$ distance of the fitted Loop surfaces to $S$, rate over the last two
  levels in the keys: on uniform meshes the closest-point fit falls below 4 at fine levels, the
  multi-resolution surface keeps 4.])

= PDE resolution on subdivision surfaces
#components.progressive-outline(depth: 1)

//== PDE resolution on subdivision surfaces: opportunity and challenges#footcite(<dietz_subdivision_2023>)
//
//Advantages
//- explicit parametrization, arbitrary topology,
//- enables intrinsinc vector field discretization
//- $C^0$ tangent frames & normals, $L^2$ integrable curvature#footcite(<reif_curvature_2001>)
//- the "natural" Loop parametrization is not well-behaved#footcite(<boier-martin_differentiable_2004>)
//
//Challenges
//- geometry fitting (splines are non-interpolating)
//- integration#footcite(<wawrzinek_integration_2016>)
//- "polar" defect & approximation properties // Ma,
//- adaptive refinement ("multi-resolution" Loop surfaces have hanging nodes)

== PDE resolution on subdivision surfaces: literature review

- Loop spline scalar field unknown for thin-shell problems#footcite(<cirak_subdivision_2000>)
- Local Monge Parametrization, arbitrary $H^2(S)$ vector field unknown#footcite(<torres-sanchez_approximation_2020>)
- Subdivision $k$-Forms (de Rham complex)#footcite(<piel_subdivision_2026>)
#figure(image("/assets/monge_patch_arroyo.png", width: 14cm))
  //caption: text(size: 14pt)[])

$->$ No regular finite element (complexes) on subdivision surfaces

== PDE resolution on subdivision surfaces: Lagrangian elements

#grid(
  columns: (1fr, 5.6cm),
  column-gutter: 1em,
  align: left + horizon,
  [
  - Cells refine the multi-resolution elements, mapped by $s_j$.
  - $PP^3$ on the reference cell, tangent fields with 2 components per node in
    a local Monge parametrization (Lagrange LMP).
  - At an E.V., linear functions of $S_h$ go like $|hat(x)|^α$, not $PP^3$
    in $hat(x)$: $r = 2$, and the element at the E.V., of size $h^(1\/β)$, has
    error $h^(α(2-s)\/β) = o(h^(4-s))$ if
    $ β < α/2 quad (L^2), quad β < α/3 quad (H^1), $
    finer than the geometry, with a red–green closure.
  - Quadrature: Gauss per cell, and per tile $Δ_k^n$ ($n <= 10$) at an E.V.
  ],
  [
    #set figure.caption(position: top)
    #figure(image("/assets/fig_graded_meshes.svg", width: 5.2cm),
      caption: text(size: 14pt)[$PP^3$ mesh at an E.V. ($N = 5$)])
  ],
)

== PDE resolution on subdivision surfaces: Loop splines versus Lagrangian elements

#grid(
  columns: (1fr, 6.8cm),
  column-gutter: 1em,
  align: left + horizon,
  [
  Bochner Laplacian, tangent field $u$ on $S_h$:
  $ -P op("div")_(S_h) ∇_(S_h) u + u = f, quad P = I - n ⊗ n $
  Find $u_h ∈ V_h$ such that, for all $v_h ∈ V_h$,
  $ integral_(S_h) ∇_(S_h) u_h : ∇_(S_h) v_h + u_h · v_h = integral_(S_h) f · v_h $
  with $V_h$ the Loop-LMP space #footcite(<torres-sanchez_approximation_2020>) (Loop splines on
  the uniform $K^n$) or the Lagrange LMP space ($PP^3$, graded).

  - on $S$, $f = (-P op("div")_S ∇_S u + u) ∘ π$ (error includes the geometry)\
    with $u = n × ∇_S ψ$ on $S$, $ψ = x_1 x_3 + cos x_2$
  - on $S_h$, $f = -P op("div")_(S_h) ∇_(S_h) u + u$ weakly (FE error only)\
    with $u = P w$ on $S_h$, $w = (x_2 x_3, sin x_1 + x_3, x_1 x_2 - x_3^2)$
  ],
  [
    #set figure.caption(position: top)
    #figure(image("/assets/fig_sphere_control_nets.svg", width: 6.4cm),
      caption: text(size: 14pt)[Control meshes $K$])
  ],
)

== PDE resolution on subdivision surfaces: Loop splines versus Lagrangian elements

Data on $S$: Loop-LMP wins per unknown, but only graded $PP^3$ keeps orders 4 and 3 on the spheres.
#align(center)[
  #image("/assets/fig_errors_S.svg", width: 25cm)
  #v(-0.6em)
  #image("/assets/key_errors_S.svg", width: 25cm)
]

== PDE resolution on subdivision surfaces: Loop splines versus Lagrangian elements

On the spheres the rates of Loop-LMP fall with the level, while graded $PP^3$ keeps 4 and 3.
#align(center)[
  #image("/assets/fig_rates_nonzeros.svg", width: 25cm)
  #v(-0.6em)
  #image("/assets/key_rates_nonzeros.svg", width: 25cm)
]

//== Darcy on the Loop sphere vs the cubed sphere
//
////#text(size: 0.8em)[
////  $-Δ_S p = f$ on the unit sphere, $p = z$; FEEC mixed form, velocity $U = -star.op dif p$ (1-form),
////  pressure $P = p μ$ (2-form), chart coordinates. Cubed sphere: analytic gnomonic quads, $cal(Q)^(-)_r$;
////  Loop sphere: harmonic (conformal) geometric fit, triangles, $cal(P)^(-)_r$.
////]
//
//#text(size: 0.8em)[
//  #table(
//    columns: 5,
//    align: (left, center, center, center, center),
//    stroke: none,
//    table.hline(),
//    table.header[rates, levels 4→5][$u$, $r = 2$][$p$, $r = 2$][$u$, $r = 3$][$p$, $r = 3$],
//    table.hline(stroke: 0.5pt),
//    [cubed sphere], [2.01], [2.00], [3.02], [3.00],
//    [Loop sphere], [1.23], [1.33], [1.21], [1.21],
//    table.hline(),
//  )
//  Loop fit distance to the sphere: $L^2$ rate 3.4.
//]
//
//#grid(
//  columns: (1fr, 1fr),
//  gutter: 0.8em,
//  image("/assets/Loop_darcy_feec_r2.png", width: 100%),
//  image("/assets/Loop_darcy_feec_r3.png", width: 100%),
//)
