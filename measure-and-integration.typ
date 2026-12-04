#import "@preview/ctheorems:1.1.3": *
#show: thmrules
#import "@preview/fletcher:0.5.8" as fletcher: diagram, node, edge

#set page(
  paper: "us-letter",
  numbering: "1",
  margin: 1in,
)

#set text(
  size: 12pt,
)

#show link: set text(fill: blue)
#show link: underline

#set heading(numbering: "1.")
#show heading: set block(below: 0.75em)

#set enum(numbering: "(1)")
#show list: it => context {
  it
  v(par.leading, weak: true)
}
#show enum: it => context {
  it
  v(par.leading, weak: true)
}

#set cite(style: "alphanumeric")

#let scr(it) = text(
  features: ("ss01",),
  box($cal(it)$),
)

#let sf(it) = text(
  $sans(upright(it))$,
)

#let ns = h(-2pt)

// https://designpixie.com/blogs/creative-design-ideas/pastel-color-palettes-with-color-codes
// gelato days |> (fun c -> 0xff - (0xff - c)*3/4)

#let theorem = thmbox("number", "Theorem",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let definition = thmbox("number", "Definition",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let proposition = thmbox("number", "Proposition",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let lemma = thmbox("number", "Lemma",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let corollary = thmbox("number", "Corollary",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let exercise = thmbox("number", "Exercise",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let example = thmbox("number", "Example",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let proof = thmproof("proof", "Proof",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true)
#let remark = thmbox("remark", "Remark",
  inset: (x: 0.0em, y: 0.0em),
  padding: (top: 0.0em, bottom: 0.0em),
  breakable: true).with(numbering: none)

#align(center, text(17pt)[
  *Math 631: Measure and Integration*
])
#align(center, text(14pt)[
  Yongyu Qiang
  
  Last updated: #datetime.today().display()
])

#align(center)[
  #text(weight: "bold", size: 12pt)[Abstract]
]

#pad(x: 2em, top: -0.5em, bottom: 0.5em)[
  #set text(size: 12pt)
  #set par(justify: true, leading: 0.65em)
  
  These are notes roughly based on the course
  Math 631: _Measure and Integration_, taught by
  Alexander Kiselev at Duke University in Fall 2026.
]

#outline()

#pagebreak()

= Abstract Measures

== Measurable Spaces

#definition[
  Let $X$ be a set.
  A collection $cal(S) subset.eq 2^X$ is a
  _$sigma$-algebra_ if
  - $emptyset in cal(S)$;
  - if $E in cal(S)$, then $X without E in cal(S)$;
  - if $E_n in cal(S)$ for each $n >= 1$, then $union.big_(n = 1)^infinity E_n in cal(S)$.
]

#example[
  On any $X$, we have a
  _discrete $sigma$-algebra_ $2^X$ and
  a _trivial $sigma$-algebra_ ${emptyset, X}$.
]

#example[
For any $X$, the collection
$
  cal(S) = {"countable subsets of" X} union
  {"subsets" E "of" X "with" X without E "countable"}
$
is a $sigma$-algebra, called the
_countable-cocountable $sigma$-algebra_.
]

#proposition[
Let $cal(S)$ be a $sigma$-algebra on $X$
and $A, B in cal(S)$. Then $A inter B in cal(S)$ and
$A without B in cal(S)$. Also, if $A_n in cal(S)$,
then $inter.big_(n = 1)^infinity A_n in cal(S)$.
]

#proof[
  We can write
  $X without (A inter B) = (X without A) union (X without B) in cal(S)$,
  so $A inter B in cal(S)$.
  This then lets us write
  $A without B = A inter (X without B) in cal(S)$.
  Finally, write
  $
    X without inter.big_(n = 1)^infinity A_n
    = union.big_(n = 1)^infinity (X without A_n)
    in cal(S),
  $
  and hence we see that
  $inter.big_(n = 1)^infinity A_n in cal(S)$.
]

#definition[
  A pair $(X, cal(S))$ with $cal(S)$ a
  $sigma$-algebra on a set $X$ is called a
  _measurable space_. We call the sets
  in $cal(S)$ _measurable_ (with respect to $cal(S)$).
]

#proposition[
  Given any collection $cal(A)$ of subsets of $X$,
  there exists a minimal $sigma$-algebra $cal(S)$
  containing $cal(A)$.
  (We will sometimes denote $sigma(cal(A)) := cal(S)$.)
]

#proof[
  There is at least one $sigma$-algebra containing
  $cal(A)$, namely $2^X$, so we may take $cal(S)$
  to be the intersection of all $sigma$-algebras
  containing $cal(A)$. It suffices to show that
  $cal(S)$ is a $sigma$-algebra. Indeed,
  $emptyset$ lies in every $sigma$-algebra containing
  $cal(A)$, so $emptyset in cal(S)$. Similarly, if
  $E in cal(S)$, then $E$ lies in every $sigma$-algebra
  containing $cal(A)$, hence so does
  $X without E$, so $X without E in cal(S)$.
  Countable unions are similar.
]

#definition[
  Given a topological space $X$, the
  _Borel $sigma$-algebra_ on $X$ is the minimal
  $sigma$-algebra containing all open sets in $X$.
]

#remark[
  Every open set in $RR$ is a countable union of
  open intervals, so the Borel $sigma$-algebra on
  $RR$ is also the minimal $sigma$-algebra containing
  all open intervals in $RR$.
]

#example[
  Closed sets, $G_delta$-sets (countable union
  of open sets), and $F_sigma$-sets (countable
  intersection of closed) are all Borel, but
  these do not exhaust all the Borel sets.
]

#definition[
  Let $(X, cal(S)), (Y, cal(T))$ be measurable
  spaces, and $f : X -> Y$. We say that $f$ is
  _measurable_ (with respect to $cal(S)$ and $cal(T)$)
  if
  $
    f^(-1)(E) in cal(S) quad "for every" E in cal(T).
  $
  If $Y subset.eq RR$, then we assume by default
  that $Y$ has the Borel $sigma$-algebra.
  If $X subset.eq RR$, we say that
  $f : X -> Y$ is _Borel measurable_ if
  it is measurable with respect to the
  Borel $sigma$-algebra on $X$.
]

#example[
  For a subset $E subset.eq X$, define
  its _characteristic function_
  $chi_E : X -> RR$ by
  $
    chi_E (x)
    =
    cases(
      1 quad & "if" x in E\,,
      0 quad & "otherwise".
    )
  $
  Then $chi_E$ is measurable if and only if
  $E in cal(S)$.
]

#theorem[
  Let $(X, cal(S)), (Y, cal(T))$ be measurable
  spaces, and suppose that $cal(T) = sigma(cal(A))$
  for some collection $cal(A)$ of subsets of
  $Y$. If $f : X -> Y$ satisfies
  $
    f^(-1)(E) in cal(S), quad "for every" E in cal(A),
  $
  then $f$ is measurable.
]

#proof[
  Define $cal(F) = {E in cal(T) : f^(-1)(E) in cal(S)}$,
  which contains $cal(A)$ by assumption.
  The formulas
  $
  f^(-1)(emptyset) = emptyset, quad
  f^(-1)(Y without E) = X without f^(-1)(E), quad
  f^(-1)(union.big_(n = 1)^infinity E_n)
  = union.big_(n = 1)^infinity f^(-1)(E_n)
  $
  show that $cal(F)$ is a $sigma$-algebra,
  hence $cal(T) subset.eq cal(F)$ by the
  minimality of $cal(T)$.
]

#corollary[
  Let $(X, cal(S))$ be a measurable space. If
  $f : X -> RR$ satisfies
  $f^(-1)((a, infinity)) in cal(S)$ for all
  $a in RR$, then $f$ is measurable.
]

#corollary[
  Let $X, Y$ be topological spaces with
  their Borel $sigma$-algebras. If $f : X -> Y$
  is continuous, then $f$ is measurable.
]

#theorem[
  Let $X subset.eq RR$.
  If $f : X -> RR$ is monotone, then
  $f$ is Borel measurable.
]

#proof[
  Fix $a in RR$ and assume without loss of generality that
  $f$ is increasing. Set
  $
  b = inf{x : f(x) > a}.
  $
  Since $f$ is increasing,
  $f^(-1)((a, infinity)) = (b, infinity) inter X$ or $[b, infinity) inter X$,
  which are both Borel.
]

#proposition[
  Let $(X, cal(S))$ be a measurable space, and
  let $Y subset.eq RR$. If $f : X -> Y$
  is measurable and
  $g : Y -> RR$ is Borel measurable, then
  $g compose f$ is measurable.
]

#proof[
  If $B subset.eq RR$ is Borel, then
  $g^(-1)(B)$ is Borel, so
  $(g compose f)^(-1)(B) = f^(-1)(g^(-1)(B)) in cal(S)$.
]

#remark[
  The corresponding statement is not true for Riemann
  integrable functions. Consider
  $
    f(x) =
    cases(
      1 slash q quad & "if" x = p slash q in QQ\, (p, q) = 1\,,
      0 quad & "if" x in RR without QQ
    )
  $
  and $g = chi_((0, 1])$. Then
  $f, g$ are Riemann integrable, but
  $g compose f = chi_(QQ)$ is not.
]

#corollary[
  Let $(X, cal(S))$ be a measurable space.
  If $f : X -> RR$ is measurable, then
  so are $f^2$, $c f$,
  $|f|$, and $g compose f$ for
  $c in RR$ and $g : RR -> RR$ continuous.
]

#proposition[
  Let $(X, cal(S))$ be a measurable space, and
  $f, g : X -> RR$ measurable. Then
  + $f + g$ is measurable.
  + $f g$ is measurable.
  + $f slash g$ is measurable if $g$ never vanishes.
]

#proof[
  (1) Fix $a in RR$. Then we claim that
  $
  (f + g)^(-1)((a, infinity))
  = union.big_(r in QQ) (f^(-1)((r, infinity)) inter g^(-1)(a - r, infinity)).
  $
  Clearly $"RHS" subset.eq "LHS"$ and conversely,
  if $x in "LHS"$, then
  $f(x) + g(x) > a$, and by the density
  of $QQ$ in $RR$ we can find $r in QQ$
  such that $a - g(x) < r < f(x)$. Then
  $f(x) > r$ and $g(x) > a - r$, so
  $x in "RHS"$. Thus
  $(f + g)^(-1)((a, infinity))$ is a countable
  union of measurable sets, hence measurable.

  (2) Write
  $f g = 1 / 2 ((f + g)^2 - f^2 - g^2)$.

  (3) The function $h(x) = 1 slash x$ is continuous
  for $x != 0$, so
  $1 slash g = h compose g$ is measurable if $g$
  never vanishes. So
  $f slash g = f (1 slash g)$ is measurable by (2).
]

#theorem[
  Let $(X, cal(S))$ be a measurable
  space, and $f_n : X -> RR$ measurable. Suppose
  $
    f(x) = lim_(n -> infinity) f_n (x)
  $
  exists for every $x in X$. Then
  $f : X -> RR$ is measurable.
]

#proof[
  Fix $a in RR$, and we claim that
  $
  f^(-1)((a, infinity))
  = union.big_(j = 1)^infinity union.big_(n = 1)^infinity inter.big_(m = n)^infinity f_m^(-1)((a + 1 slash j, infinity)).
  $
  Again it is obvious that $"RHS" subset.eq "LHS"$.
  Conversely, if $x in "LHS"$, then there
  exists $j >= 1$ such that
  $f(x) > a + 2 slash j$, and so there exists
  $n >= 1$ such that
  $f_m (x) > a + 1 slash j$
  for all $m >= n$
  since we have $f_k (x) -> f(x)$. So
  $x in "RHS"$, and thus $f^(-1)((a, infinity))$ is
  measurable.
]

#definition[
  Define the _Borel $sigma$-algebra_ on
  $[-infinity, infinity]$ by declaring
  $B subset.eq [-infinity, infinity]$ to be
  _Borel_ if $B inter (-infinity, infinity)$ is Borel.
  We assume by defaul that
  $[-infinity, infinity]$ has its Borel $sigma$-algebra.
]

#proposition[
  Let $(X, cal(S))$ be a measurable space.
  If $f : X -> [-infinity, infinity]$ satisfies
  $f^(-1)((a, infinity]) in cal(S)$ for all
  $a in RR$, then $f$ is measurable.
]

#proposition[
  Let $(X, cal(S))$ be a measurable space
  and $f_k : X -> [-infinity, infinity]$ measurable
  functions
  for each $k >= 1$. Then the functions
  $
  g(x) = inf_k f_k (x)
  quad "and" quad h(x) = sup_k f_k (x)
  $
  are measurable.
  Consequently, $limsup_(k -> infinity) f_k$
  and $liminf_(k -> infinity) f_k$ are also measurable.
]

#proof[
  Write $h^(-1)((a, infinity]) = union.big_(k = 1)^infinity f_k^(-1)((a, infinity])$
  and similarly for $g$.
]

== Measures

#definition[
  Let $(X, cal(S))$ be a measurable space.
  A function $mu : cal(S) -> [0, infinity]$ is a
  _measure_ if
  - $mu(emptyset) = 0$;
  - (countable additivity) if $E_n in cal(S)$ are disjoint, then $mu(union.big_(k = 1)^infinity E_k) = sum_(k = 1)^infinity mu(E_k)$.
  The triple $(X, cal(S), mu)$ is called a
  _measure space_.
]

#remark[
  By taking $E_k = emptyset$
  for $k > n$, a measure $mu$
  also satisfies finite additivity:
  $
    mu(E_1 union dots.c union E_n)
    = mu(E_1) + dots.c + mu(E_n), quad E_1, dots, E_n in cal(S).
  $
]

#example[
  Let $X$ be a set with $cal(S) = 2^X$, and fix
  $x in X$. Then we can define a measure
  $
    mu(E) =
    cases(
      1 quad & "if " x in E\,,
      0 quad & "otherwise".
    )
  $
  This is called the _Dirac measure_ at $x$, denoted
  $delta_x$.
]

#example[
  For $X = RR$ and $cal(S) = 2^X$, we can define
  a measure
  $
    mu(E) = \#{"integer points in" E}.
  $
  Note that we can also write
  $mu = sum_(x in ZZ) delta_x$.
]

#example[
  If $X$ is a set and $cal(S) = 2^X$,
  we can define the _counting measure_
  $
    mu(E) =
    cases(
      \# E quad & "if" E "is finite"\,,
      infinity quad & "if" E "is infinite".
    )
  $
]

#example[
  Let $X$ be a set and $cal(S)$ the
  countable-cocountable $sigma$-algebra on $X$. Define
  $
    mu(E) =
    cases(
      0 quad & "if" E "is countable"\,,
      1 quad & "if" E "is uncountable".
    )
  $
  Then $mu$ is a measure
  on $(X, cal(S))$, noting that there are no
  disjoint uncountable sets in $cal(S)$.
]

#proposition[
  Let $(X, cal(S), mu)$ be a measure space.
  + If $D, E in cal(S)$ with
    $D subset.eq E$, then $mu(D) <= mu(E)$.
  + (Countable subadditivity) If $E_n in cal(S)$,
    then $mu(union.big_(n = 1)^infinity E_n) <= sum_(n = 1)^infinity mu(E_n)$.
]

#proof[
  (1) Write the disjoint union
  $E = D union (E without D)$, so
  $mu(E) = mu(D) + mu(E without D) >= mu(D)$.

  (2) Write the disjoint union
  $union.big_(n = 1)^infinity E_n = union.big_(n = 1)^infinity (E_n without E_(n - 1))$, so
  $
  mu(union.big_(n = 1)^infinity E_n)
  = sum_(n = 1)^infinity mu(E_n without E_(n - 1))
  <= sum_(n = 1)^(infinity) mu(E_n)
  $
  by countable additivity and (1) applied to each term
  in the sum.
]

#theorem[
  Let $(X, cal(S), mu)$ be a measure space.
  + If $D, E in cal(S)$ with $D subset.eq E$, then $mu(E without D) = mu(E) - mu(D)$ provided $mu(D) < infinity$.
  + If $D, E in cal(S)$, then $mu(D union E) = mu(D) + mu(E) - mu(D inter E)$ provided $mu(D inter E) < infinity$.
  + (Continuity from below) Suppose $E_n in cal(S)$ with $E_1 subset.eq E_2 subset.eq dots.c$, then
    $
      mu(E_n)
      limits(stretch(->))_(n -> infinity)
      mu(union.big_(k = 1)^infinity E_k).
    $
    #v(0.5em)
  + (Continuity from above) Suppose $E_n in cal(S)$ with $E_1 supset.eq E_2 supset.eq dots.c$ and $mu(E_1) < infinity$, then
    $
      mu(E_n)
      limits(stretch(->))_(n -> infinity)
      mu(inter.big_(k = 1)^infinity E_k).
    $
]

#proof[
  (1) This follows from finite additivity
  since $E without D$ and $D$ are disjoint.

  (2) Write
  $D union E = (D without E) union (D inter E) union (E without D)$,
  which are disjoint. The result then follows from
  finite additivity and part (1).

  (3) Write
  $union.big_(k = 1)^infinity E_k = union.big_(k = 1)^infinity (E_k without E_(k - 1))$.
  These sets are disjoint, so by
  countable additivity,
  $
    mu(union.big_(k = 1)^infinity E_k)
    = sum_(k = 1)^infinity mu(E_k without E_(k - 1))
    = lim_(n -> infinity) sum_(k = 1)^n mu(E_k without E_(k - 1)).
  $
  Now $E_n = union.big_(k = 1)^n (E_k without E_(k - 1))$
  and $mu(E_n) = sum_(k = 1)^n mu(E_k without E_(k - 1))$
  by additivity, so we are done.

  (4) Let $D_k = E_1 without E_k$. Then the $D_k$ are
  increasing and
  $union.big_(k = 1)^infinity D_k = E_1 without inter.big_(k = 1)^infinity E_k$, so by (3),
  $
  mu(E_1 without inter.big_(k = 1)^infinity E_k)
  = mu(union.big_(k = 1)^infinity D_k)
  = lim_(n -> infinity) mu(D_n)
  = lim_(n -> infinity) (mu(E_1) - mu(E_n)).
  $
  The last equality is
  by (1) since $mu(E_1) < infinity$.
  Thus
  $
    mu(E_1) - mu(inter.big_(k = 1)^infinity E_k) = mu(E_1) - lim_(n -> infinity) mu(E_n)
  $
  by (1) again, which implies the
  desired limit after subtracting by
  $mu(E_1)$ (since $mu(E_1) < infinity$).
]

#theorem("Egorov")[
  Let $(X, cal(S), mu)$ be a measure space
  with $mu(X) < infinity$, and suppose
  $f_k : X -> RR$ are measurable functions
  with $f_k -> f$ pointwise. Then for every
  $delta > 0$, there exists $E in cal(S)$
  such that $f_k -> f$ uniformly on $E$ and
  $mu(X without E) < delta$.
]

#proof[
  For any $m, n >= 1$, define
  $
    A_(m, n)
    = inter.big_(k = m)^infinity {x in X : |f_k (x) - f(x)| < 1 slash n},
  $
  and note $union.big_(m = 1)^infinity A_(m, n) = X$
  for any $n$.
  Moreover, $A_(m, n)$ is increasing in $m$ and
  measurable, so
  $
  mu(X without A_(m, n))
  limits(stretch(->))_(m -> infinity) 0
  $
  (since $mu(A_(m, n)) -> mu(X)$ as $m -> infinity$ and
  $mu(X) < infinity$). So for each $n$, we can choose
  $m_n$ with
  $
    mu(X without A_(m_n, n)) < delta slash 2^n.
  $
  Now set $E = inter.big_(n = 1)^infinity A_(m_n, n)$.
  Since $X without inter.big_(n = 1)^infinity A_(m_n, n) = union.big_(n = 1)^infinity (X without A_(m_n, n))$,
  by subadditivity
  $
  mu(X without E)
  <= sum_(n = 1)^infinity mu(X without A_(m_n, n))
  < delta.
  $
  Finally, we claim that
  $f_k -> f$ uniformly on $E$. For any $epsilon > 0$,
  choose $n >= 1$ such that $1 slash n < epsilon$.
  Then since $E subset.eq A_(m_n, n)$, for
  every $k >= m_n$ we have
  $|f_k (x) - f(x)| < 1 slash n < epsilon$.
]

== Integration

#pagebreak()

= Lebesgue Measure
