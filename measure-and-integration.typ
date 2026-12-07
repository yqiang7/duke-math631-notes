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
  = union.big_(r in QQ) (f^(-1)((r, infinity)) inter g^(-1)((a - r, infinity))).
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

#remark[
  The corresponding statement is also not true
  for Riemann integrable functions. Fix an
  enumeration $\{r_n\}_(n = 1)^infinity$ of $QQ$ and
  define
  $
    f_k (x) =
    cases(
      1 quad & "if" x = r_i "for some" 1 <= i <= k\,,
      0 quad & "if" x in RR without QQ "or" x = r_i "for" i > k.
    )
  $
  Then each $f_k$ is Riemann integrable,
  but $f_k -> chi_QQ$ pointwise, which is
  not Riemann integrable.
]

#definition[
  Define the _Borel $sigma$-algebra_ on
  $[-infinity, infinity]$ by declaring
  $B subset.eq [-infinity, infinity]$ to be
  _Borel_ if $B inter (-infinity, infinity)$ is Borel.
  We assume by default that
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
  + (Monotonicity) If $D, E in cal(S)$ with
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

== Integration: Simple and Nonnegative Functions

#definition[
  Given a function $f : X -> RR$, define
  $f^(plus.minus) : X -> RR$ by
  $
    f^+(x) = max(0, f(x)) quad "and" quad
    f^-(x) = - min(0, f(x)).
  $
]

#remark[
  Note that $f = f^+ - f^-$ and
  $|f| = f^+ + f^-$.
  Moreover, if $f : X -> RR$ is measurable, then so are
  $f^(plus.minus)$
  since the supremum or infimum of measurable functions
  is again measurable.
]

#definition[
  A function $f : X -> RR$ on a measure space
  $(X, cal(S), mu)$ is _simple_ if
  $
    f(x) = sum_(k = 1)^n a_k chi_(E_k)(x)
  $
  for some $E_k in cal(S)$ and $a_k in RR$.
]

#theorem[
  Let $(X, cal(S), mu)$ be a measure space and
  let $f : X -> RR$ be a measurable function.
  Then there exists a sequence of simple functions
  $f_k$ such that
  - $f_k -> f$ pointwise,
  - $|f_k (x)| <= |f(x)|$,
  - $f_k -> f$ uniformly if $f$ is bounded.
]

#proof[
  By writing $f = f^+ - f^-$, we may assume that
  $f >= 0$. Then we can take
  $
  f_k
  = sum_(n = 1)^(k^2) (inf_(x in [(n - 1) slash k, n slash k]) f(x))
  chi_(f^(-1)([(n - 1) slash k, n slash k))),
  $
  where $f^(-1)([(n - 1) slash k, n slash k))$
  is measurable since $f$ is.
]

#proposition[
  Let $(X, cal(S), mu)$ be a measure space. Every
  simple function $f = sum_(k = 1)^n a_k chi_(E_k)$
  has a unique _canonical decomposition_
  $f = sum_(k = 1)^m b_k chi_(A_k)$ where
  the $b_k in RR$ are distinct and $A_k in cal(S)$
  are disjoint.
]

#proof[
  Split the $E_k$ into disjoint pieces and
  combine sets with the same value.
]

#proposition[
  Let $(X, cal(S), mu)$ be a measure space
  and suppose that
  $sum_(k = 1)^n a_k chi_(A_k) = sum_(j = 1)^m b_j chi_(B_j)$
  for $a_k, b_j >= 0$ and $A_k, B_j in cal(S)$.
  Then
  $
    sum_(k = 1)^n a_k mu(A_k)
    = sum_(j = 1)^m b_j mu(B_j).
  $
]

#proof[
  We prove the result for
  $n = m = 2$, the general case is similar. Write
  the disjoint union
  $
    A_1 union A_2
    = (A_1 without A_2) union (A_2 without A_1)
    union (A_1 inter A_2),
  $
  so $a_1 chi_(A_1) + a_2 chi_(A_2) = a_1 chi_(A_1 without A_2) + a_2 chi_(A_2 without A_1) + (a_1 + a_2) chi_(A_1 inter A_2)$.
  But we also have
  $
    a_1 mu(A_1) + a_2 mu(A_2)
    = a_1 mu(A_1 without A_2)
    + a_2 mu(A_2 without A_1)
    + (a_1 + a_2) mu(A_1 inter A_2)
  $
  by the additivity of measure on disjoint sets, and
  similarly for the $B_j$. Since the result is clear
  for when the $A_k$ and $B_j$ are each disjoint,
  we are done.
]

#definition[
  Let $(X, cal(S), mu)$ be a measure space.
  If $g = sum_(k = 1)^n a_k chi_(E_k)$
  is a simple function, then the _integral_ of
  $g$ (with respect to $mu$) is defined to be
  $
    I(g)
    := sum_(k = 1)^n a_k mu(E_k).
  $
  The above proposition implies that
  $I(g)$ is independent of the representation of $g$.
]

#definition[
  Let $(X, cal(S), mu)$ be a measure space.
  If $f : X -> [0, infinity]$ is a
  measurable function,
  then the _integral_ of $f$ (with respect to $mu$) is
  $
    integral_X f thin d mu
    := sup_(0 <= g <= f \ g "simple") I(g).
  $
]

#proposition[
  Let $(X, cal(S), mu)$ be a measure space.
  For
  $0 <= f = sum_(k = 1)^n a_k chi_(E_k)$ simple,
  $
  integral_X f thin d mu = I(f).
  $
]

#proof[
  Since $0 <= f <= f$ is simple, we have
  $I(f) <= integral_X f thin d mu$.
  On the other hand,
  let
  $0 <= g = sum_(j = 1)^m b_j mu(A_j) <= f$
  be another simple function. Since
  $I(f)$ and $I(g)$ are independent of the
  representation of $f$ and $g$, we may assume that
  $
    f = sum_(k = 1)^n a_k' chi_(C_k)
    quad "and" quad
    g = sum_(k = 1)^n b_k' chi_(C_k).
  $
  Now $g <= f$, so $b_k' <= a_k'$, from which it is
  clear that $I(g) <= I(f)$. Taking the supremum
  over all simple
  $0 <= g <= f$,
  we conclude that $integral_X f thin d mu <= I(f)$
  as well.
]

#proposition[
  Let $(X, cal(S), mu)$ be a measure space and $f, g : X -> [0, infinity]$ measurable functions.
  If $f <= g$, then
  $
  integral_X f thin d mu <= integral_X g thin d mu.
  $
]

#proof[
  Every $0 <= h <= f$ simple also satisfies
  $h <= g$.
]

#theorem("Monotone convergence")[
  Let $(X, cal(S), mu)$ be a measure space
  and $f_k : X -> [0, infinity]$ measurable.
  Assume that $f_1 <= f_2 <= dots.c$ and
  $f_k -> f$ pointwise. Then
  $
  integral_X f_k thin d mu
  limits(stretch(->))_(k -> infinity)
  integral_X f thin d mu.
  $
]

#proof[
  Note that $f$ is measurable as a limit
  of measurable functions, and
  $f >= f_k$. Hence
  $
  integral_X f thin d mu >= integral_X f_k thin d mu
  $
  for every $k >= 1$. Taking limits, we see that
  $lim_(k -> infinity) integral_X f_k thin d mu <= integral_X f thin d mu$.

  For the reverse inequality, consider any simple
  function $0 <= g = sum_(k = 1)^n c_k chi_(A_k) <= f$.
  Fix $0 < t < 1$, and define
  $
  E_k = {x in X : f_k (x) >= t g(x)} in cal(S).
  $
  Observe that the $E_k$ are increasing
  and $union.big_(k = 1)^infinity E_k = X$
  (since $f_k -> f >= g$ pointwise). Thus
  $
    f_k >= t sum_(j = 1)^n c_j chi_(A_j inter E_k),
  $
  and integrating this equation gives
  (by monotonicity and the right-hand side being simple)
  $
  integral_X f_k thin d mu
  >= t sum_(j = 1)^n c_j mu(A_j inter E_k).
  $
  Now the $A_j inter E_k$ are increasing sets with
  $A_j = union.big_(k = 1)^infinity (A_j inter E_k)$,
  so by continuity from below,
  $
  lim_(k -> infinity) integral_X f_k thin d mu
  >= t sum_(j = 1)^infinity c_j mu(A_j)
  = t integral_X g thin d mu.
  $
  Since $0 < t < 1$ was arbitrary, taking $t -> 1$
  gives
  $
  lim_(k -> infinity) integral_X f_k thin d mu
  >= integral_X g thin d mu.
  $
  Taking supremums over $0 <= g <= f$ simple then gives
  $lim_(k -> infinity) integral_X f_k thin d mu >= integral_X f thin d mu$.
]

#theorem[
  Let $(X, cal(S), mu)$ be a measure space and
  $f, g : X -> [0, infinity]$ measurable. Then
  $
  integral_X (f + g) thin d mu
  = integral_X f thin d mu + integral_X g thin d mu.
  $
]

#proof[
  The result holds for simple functions since
  the integral is independent of the representation
  of the simple function (so we may have $f$ and $g$
  defined using the same sets). For general
  $f, g$, we approximate
  by simple functions: Find
  $
  0 <= f_1 <= f_2 <= dots.c <= f
  quad "and" quad
  0 <= g_1 <= g_2 <= dots.c <= g
  $
  where $f_k, g_k$ are simple and
  $f_k -> f$, $g_k -> g$ pointwise. Note that also
  $f_k + g_k -> f + g$ pointwise and
  $
  0 <= f_1 + g_1 <= f_2 + g_2 <= dots.c <= f + g
  $
  with $f_k + g_k$ simple. By the result for simple
  functions,
  $
  integral_X (f_k + g_k) thin d mu
  = integral_X f_k thin d mu + integral_X g_k thin d mu
  $
  for every $k$, and so taking $k -> infinity$ gives
  the result by the monotone convergence theorem.
]

== Integration: General Measurable Functions

#definition[
  Let $(X, cal(S), mu)$ be a measure space
  and $f : X -> [-infinity, infinity]$ be
  measurable. If at least
  one of $integral_X f^+ thin d mu$ or
  $integral_X f^- thin d mu$ is finite,
  then we say that
  $f$ _has an integral_ and define
  $
  integral_X f thin d mu
  = integral_X f^+ thin d mu - integral_X f^- thin d mu.
  $
  If $integral_X |f| thin d mu < infinity$,
  then we say that $f$ is _(absolutely) integrable_.
]

#proposition[
  Let $(X, cal(S), mu)$ be a measure space.
  + If $f, g : X -> [-infinity, infinity]$
    are measurable, $f <= g$, and $f, g$ have integrals, then
    $
    integral_X f thin d mu <= integral_X g thin d mu.
    $
  + If $f : X -> [-infinity, infinity]$ is measurable, then
    $
      abs(integral_X f thin d mu) <= integral_X |f| thin d mu.
    $
]

#proof[
  (1) We have
  $0 <= f^+ <= g^+$ and $f^- >= g^- >= 0$, then apply the
  nonnegative case to each.
  
  (2) By the triangle inequality, we have
  $
    abs(integral_X f thin d mu)
    = abs(integral_X f^+ thin d mu - integral_X f^- thin d mu)
    <= integral_X f^+ thin d mu + integral_X f^- thin d mu
    = integral_X |f| thin d mu. #qedhere
  $
]

#proposition[
  Let $(X, cal(S), mu)$ be a measure space, and
  $f : X -> [-infinity, infinity]$ a measurable
  function that has an integral. Then for every
  $c in RR$,
  $
  integral_X c f thin d mu
  = c integral_X f thin d mu.
  $
]

#proof[
  For $f >= 0$ and $c >= 0$, this follows from the
  definitions. For general $f$ with $c >= 0$,
  we have $(c f)^(plus.minus)
    = c f^(plus.minus)$,
  so by definition (and the $f >= 0$ case),
  $
    integral_X c f thin d mu
    = integral_X c f^+ thin d mu - integral_X c f^- thin d mu
    = c integral_X f^+ thin d mu - c integral_X f^- thin d mu
    = c integral_X f thin d mu.
  $
  If $c < 0$, then
  instead $(c f)^(plus.minus) = (-c) f^(minus.plus)$,
  and so again
  $
  integral_X c f thin d mu
  = integral_X (-c) f^- thin d mu
  - integral_X (-c) f^+ thin d mu
  = -c integral_X f^- thin d mu
  + c integral_X f^+ thin d mu
  $
  by applying the previous case with $-c > 0$.
]

#theorem[
  Let $(X, cal(S), mu)$ be a measure space, and
  $f, g : X -> [-infinity, infinity]$ be
  measurable functions with
  $integral_X |f| thin d mu, integral_X |g| thin d mu < infinity$.
  Then
  $
    integral_X (f + g) thin d mu
    = integral_X f thin d mu + integral_X g thin d mu.
  $
]

#proof[
  Note that in general, $(f + g)^(plus.minus) != f^(plus.minus) + g^(plus.minus)$
  (consider $f = -g = chi_([0, 1])$),
  but we do have
  $
  (f + g)^+ - (f + g)^-
  = f + g
  = (f^+ - f^-) + (g^+ - g^-).
  $
  Thus $(f + g)^+ + f^- + g^- = (f + g)^- + f^+ + g^+$
  with each term nonnegative, so
  $
  integral_X (f + g)^+ thin d mu
  + integral_X f^- thin d mu
  + integral_X g^- thin d mu
  = integral_X (f + g)^- thin d mu
  + integral_X f^+ thin d mu
  + integral_X g^+ thin d mu
  $
  by the nonnegative case.
  Rearranging gives the desired equality
  (all the integrals are finite).
]

#definition[
  Let $(X, cal(S), mu)$ be a measure space.
  For $E in cal(S)$ and $f : X -> [-infinity, infinity]$
  measurable such that
  $integral_X |f chi_E| thin d mu < infinity$,
  define the _integral_ of $f$ over $E$ to be
  $
    integral_E f thin d mu := integral_X f chi_E thin d mu.
  $
]

#remark[
  Since $abs(f) chi_E <= (sup_E abs(f)) chi_E$,
  it follows from the definition that
  $
    abs(integral_E f thin d mu)
    <= sup_E abs(f) dot.c mu(E).
  $
]

#theorem("Bounded convergence")[
  Let $(X, cal(S), mu)$ be a measure space
  with $mu(X) < infinity$. Suppose
  $f_k : X -> RR$ are measurable with
  $f_k -> f$ pointwise and
  $|f_k| <= C$ for all $k >= 1$. Then
  $
    integral_X f_k thin d mu
    limits(stretch(->))_(k -> infinity) integral_X f thin d mu.
  $
]

#proof[
  Fix $epsilon > 0$. By Egorov's theorem,
  we can find $E in cal(S)$ such that
  $mu(X without E) < epsilon slash 4 C$
  and $f_k -> f$ uniformly on $E$. Then
  there exists $N$ such that
  $
    sup_E abs(f_k - f) <= epsilon / (2 mu(E))
  $
  for all $k >= N$, so for $k >= N$ we can estimate
  $
    integral_X abs(f - f_k) thin d mu
    &= integral_(X without E) |f - f_k| thin d mu
    + integral_E |f - f_k| thin d mu \
    &<= 2 C mu(X without E) + sup_E abs(f_k - f) dot.c mu(E)
    < epsilon / 2 + epsilon / 2 = epsilon.
  $
  So $lim_(k -> infinity) integral_X abs(f - f_k) thin d mu -> 0$, and
  since $abs(integral_X (f - f_k) thin d mu) <= integral_X abs(f - f_k) thin d mu$, we are done.
]

#lemma("Fatou")[
  Let $(X, cal(S), mu)$ be a measure space,
  $f_n : X -> [0, infinity]$ measurable. Then
  $
  integral_X liminf_(n -> infinity) f_n thin d mu
  <= liminf_(n -> infinity) integral_X f_n thin d mu.
  $
]

#proof[
  Consider $g_k (x) := inf_(j >= k) f_j (x) >= 0$,
  which are measurable and increasing.
  Also, $g_k <= f_j$ for all $j >= k$, so
  we have
  $
  integral_X g_k thin d mu
  <= integral_X f_j thin d mu, quad j >= k.
  $
  Taking the limit inferior as
  $j -> infinity$, we get
  $
  integral_X g_k thin d mu
  <= liminf_(j -> infinity) integral_X f_j thin d mu
  $
  for all $k >= 1$.
  Now taking $k -> infinity$,
  by the monotone convergence theorem we get
  $
  liminf_(j -> infinity) integral_X f_j thin d mu
  >= lim_(k -> infinity) integral_X g_k thin d mu
  = integral_X lim_(k -> infinity) g_k thin d mu
  = integral_X liminf_(k -> infinity) f_k thin d mu. #qedhere
  $
]

#definition[
  Let $(X, cal(S), mu)$ be a measure space.
  If some property holds on a measurable
  set $E subset.eq X$
  with $mu(X without E) = 0$,
  we say that it holds _almost everywhere_
  (a.e.).
]

#remark[
  In the statements of the monotone
  and bounded convergence theorem, one can
  replace pointwise convergence with
  pointwise a.e. convergence.
]

#theorem("Dominated convergence")[
  Let $(X, cal(S), mu)$ be a measure space.
  Let $f_k : X -> [-infinity, infinity]$
  be measurable functions such that
  $f_k -> f$ pointwise a.e. Assume that
  there exists measurable $g : X -> [0, infinity]$
  with $integral_X g thin d mu < infinity$
  such that $|f_k| <= g$ a.e. for all $k$.
  Then
  $
  lim_(k -> infinity) integral_X f_k thin d mu
  = integral_X f thin d mu.
  $
]

#proof[
  Consider $g + f_k >= 0$. Since
  $f_k -> f$, by Fatou's lemma we have
  $
    integral_X (g + f) thin d mu
    &= integral_X liminf_(k -> infinity) (g + f_k) thin d mu \
    &<= liminf_(k -> infinity) integral_X (g + f_k) thin d mu
    = integral_X g thin d mu
    + liminf_(k -> infinity) integral_X f_k thin d mu.
  $
  Since $integral_X g thin d mu < infinity$,
  we can subtract it from both sides to get
  $
  integral_X f thin d mu <= liminf_(k -> infinity) integral_X f_k thin d mu.
  $
  The same argument applied to $g - f_k >= 0$
  gives
  $
  integral_X (g - f) thin d mu
  = integral_X g thin d mu + liminf_(k -> infinity) integral_X (-f_k) thin d mu.
  $
  Using $inf(-A) = - sup A$ and
  canceling $integral_X g thin  d mu$
  from both sides, we get
  $
  -integral_X f thin d mu <= 
  - limsup_(k -> infinity) integral_X f_k thin d mu,
  $
  so $integral_X f thin d mu >= limsup_(k -> infinity) integral_X f_k thin d mu$.
  Thus the limit exists and equals
  $integral_X f thin d mu$.
]

#example[
  Does
  $
    lim_(n -> infinity) integral_RR (n sin (x slash n)) / (x(1 + x^2)) thin d x
  $
  exist? Let $f_n (x) = n sin(x slash n) slash (x (1 + x^2))$.
  Note that
  $abs(sin(u) slash u) <= 1$, so
  $|f_n (x)| <= g(x) := 1 slash (1 + x^2)$.
  Note that $g$ is integrable, and
  $
    lim_(n -> infinity) f_n (x)
    = 1 / (1 + x^2) lim_(n -> infinity) (sin(x slash n)) / (x slash n)
    = 1 / (1 + x^2),
  $
  so by the dominated convergence theorem,
  $
  lim_(n -> infinity) integral_RR f_n thin d x
  = integral_RR 1 / (1 + x^2) thin d x = pi.
  $
]

#proposition[
  Let $(X, cal(S), mu)$ be a measure space,
  and $f : X -> [-infinity, infinity]$ measurable
  with $integral_X abs(f) thin d mu < infinity$.
  Then for every $epsilon > 0$, there exists
  $delta > 0$ such that if $mu(E) < delta$, then
  $
  integral_E abs(f) thin d mu < epsilon.
  $
]

#proof[
  Find simple $g = sum_(k = 1)^n a_k chi_(A_k)$
  (with $A_k$ disjoint) such that
  $0 <= g <= abs(f)$ and
  $
    integral_X abs(f) thin d mu
    - integral_X g thin d mu < epsilon / 2.
  $
  Choose $delta > 0$ such that
  $max_k abs(a_k) dot.c delta < epsilon slash 2$.
  Then for any $E in cal(S)$
  with $mu(E) < delta$,
  $
    integral_E abs(f) thin d mu
    &= integral_E g thin d mu
    + integral_E (abs(f) - g) thin d mu \
    &<= sup_E g dot.c mu(E) + integral_X (abs(f) - g) thin d mu
    < epsilon / 2 + epsilon / 2 = epsilon,
  $
  noting that $sup_E g <= max_k abs(a_k)$.
]

#proposition[
  Let $(X, cal(S), mu)$ be a measure space,
  and $f : X -> [-infinity, infinity]$ measurable
  with $integral_X abs(f) thin d mu < infinity$.
  Then for every $epsilon > 0$, there exists
  $E in cal(S)$ such that $mu(E) < infinity$ and
  $
    integral_(X without E) abs(f) thin d mu < epsilon.
  $
]

#proof[
  Similar as above, noting that a simple
  function $g$ with $integral_X |g| thin d mu < infinity$
  must be supported on a set with
  finite measure, and we can take this set to be
  $E$.
]

#definition[
  Let $(X, cal(S), mu)$ be a measure space.
  Define
  $
    cal(L)^1(X, d mu)
    := { f : X -> [-infinity, infinity] "measurable" : integral_X abs(f) thin d mu < infinity}.
  $
  The quantity $norm(f)_1 := integral_X abs(f) thin d mu$
  is called the _$L^1$-norm_ of $f$.
]

#example[
  + Simple functions
    $g = sum_(k = 1)^n a_k chi_(A_k)$
    with $mu(A_k) < infinity$ are in $cal(L)^1(X, d mu)$.
  + Let $mu$ be the counting measure on $ZZ$. Then
    $
    ell^1(ZZ)
    := cal(L)^1(ZZ, d mu)
    = { \{a_k\}_(k in ZZ) subset.eq RR : sum_(k in ZZ) |a_k| < infinity }.
    $
]

#proposition[
  Let $(X, cal(S), mu)$ be a measure space, and
  $f, g : [-infinity, infinity]$ measurable. Then
  + $norm(f)_1 = 0$ if and only if $f = 0$ a.e.,
  + $norm(c f)_1 = abs(c) norm(f)_1$ for all $c in RR$,
  + $norm(f + g)_1 <= norm(f)_1 + norm(g)_1$.
]

#theorem[
  Let $(X, cal(S), mu)$ be a measure space
  and $f in cal(L)^1(X, d mu)$. Then for every
  $epsilon > 0$, there exists a simple
  function $g$ such that $norm(f - g)_1 < epsilon$.
]

#proof[
  Write $f = f^+ - f^-$ and choose
  simple $g^(plus.minus)$ such that $0 <= g^(plus.minus) <= f^(plus.minus)$
  and
  $
    integral_X (f^(plus.minus) - g^(plus.minus)) thin d mu
    < epsilon / 2.
  $
  Set $g = g^+ - g^-$, then
  $
  integral_X abs(f - g) thin d mu
  &= integral_X abs((f^+ - g^+) - (f^- - g^-)) thin d mu \
  &<= integral_X (f^+ - g^+) thin d mu + integral_X (f^- - g^-) thin d mu
  < epsilon / 2 + epsilon / 2 = epsilon,
  $
  which is the desired claim.
]

#pagebreak()

= Lebesgue Measure

== Lebesgue Outer Measure on $RR$

#definition[
  Let $A subset.eq RR$. The _(Lebesgue) outer measure_
  of $A$ is
  $
  |A| = inf_(\{I_k\}_(k = 1)^infinity \ A subset.eq union.big_(k = 1)^infinity I_k)
  sum_(k = 1)^infinity ell(I_k), quad I_k "bounded open intervals",
  $
  where $ell(I_k) = b_k - a_k$ if
  $I_k = (a_k, b_k)$ and $ell(emptyset) = 0$.
]

#remark[
  It follows from the definition
  that $|A| >= 0$ for any $A subset.eq RR$.
]

#proposition("Monotonicity of outer measure")[
  If $A, B subset.eq RR$ with $A subset.eq B$,
  then $|A| <= |B|$.
]

#proof[
  Any cover of $B$ by open intervals is also a cover
  of $A$.
]

#proposition("Translation invariance of outer measure")[
  Suppose $A subset.eq RR$ and $t in RR$. Then
  $
    |A| = |A + t|,
  $
  where $A + t = {y + t : y in A}$.
]

#proof[
  Fix $epsilon > 0$, and find $\{I_k\}_(k = 1)^infinity$
  such that $A subset.eq union.big_(k = 1)^infinity I_k$
  and $sum_(k = 1)^infinity ell(I_k) <= |A| + epsilon$.
  Then
  $
    A + t subset.eq union.big_(k = 1)^infinity (I_k + t),
  $
  and $sum_(k = 1)^infinity ell(I_k + t) = sum_(k = 1)^infinity ell(I_k) <= |A| + epsilon$,
  so $|A + t| <= |A| + epsilon$.
  Since $epsilon > 0$ was arbitrary, we get
  $|A + t| <= |A|$, and the
  reverse inequality follows by
  $|A| <= |(A + t) - t| <= |A + t|$.
]

#theorem("Subadditivity of outer measure")[
  Let $\{A_k\}_(k = 1)^infinity$ be a countable
  collection of subsets of $RR$. Then
  $
    abs(union.big_(k = 1)^infinity A_k)
    <= sum_(k = 1)^infinity |A_k|.
  $
]

#proof[
  Fix $epsilon > 0$. For each $A_k$, find
  $\{I_j^((k))\}_(j = 1)^infinity$ such that
  $A_k subset.eq union.big_(j = 1)^infinity I_j^((k))$
  and $sum_(j = 1)^infinity ell\(I_j^((k))\) <= |A_k| + epsilon slash 2^k$.
  Then we have
  $
    union.big_(k = 1)^infinity union.big_(j = 1)^infinity I_j^((k))
    supset.eq union.big_(k = 1)^infinity A_k,
  $
  so $abs(union.big_(k = 1)^infinity A_k) <= sum_(k = 1)^infinity sum_(j = 1)^infinity ell\(I_j^((k))\) <= sum_(k = 1)^infinity |A_k| + epsilon$.
  As $epsilon > 0$ was arbitrary, we are done.
]

#theorem[
  For $a, b in RR$ with $a <= b$,
  we have $|[a, b]| = b - a$.
]

#proof[
  By taking covers of $[a, b]$ by $(a - epsilon, b + epsilon)$
  and taking $epsilon -> 0$, we get
  $|[a, b]| <= b - a$.

  For the reverse inequality, let
  $\{I_k\}_(k = 1)^infinity$ be any cover
  of $[a, b]$. By the compactness of $[a, b]$,
  there is a finite subcover $I_1, dots, I_n$,
  and so it suffices to show that
  $
    sum_(k = 1)^n ell(I_k) >= b - a
    quad "if" [a, b] subset.eq union.big_(k = 1)^n I_k.
  $
  We show this by induction on $n$.
  It is clear for $n = 1$. Now take any
  $I_1, dots, I_(n + 1)$ covering $[a, b]$.
  By relabeling the $I_k$, we may assume
  $b in I_(n + 1) = (c, d)$. Then
  $[a, c]$ is covered by $I_1, dots, I_n$, so
  $
    sum_(k = 1)^n ell(I_k) >= c - a
  $
  by induction, and so
  $sum_(k = 1)^(n + 1) ell(I_k) >= c - a + (d - c) = d - a >= b - a$.
]

#corollary[
  If $A subset.eq RR$ is countable, then $|A| = 0$.
]

#corollary[
  The set $RR$ is uncountable. In fact,
  $[a, b] subset.eq RR$ is uncountable for any $a < b$.
]

#theorem("Vitali")[
  Let $mu : 2^RR -> [0, infinity]$ satisfy
  - $mu([a, b]) = b - a$ for $a <= b$,
  - (monotonicity) $mu(A) <= mu(B)$ for $A subset.eq B$,
  - (countable subadditivity) $mu(union.big_(k = 1)^infinity A_k) <= sum_(k = 1)^infinity mu(A_k)$,
  - (translation invariance) $mu(t + A) = mu(A)$ for all $A subset.eq RR$ and $t in RR$
    for $A_k subset.eq RR$.
  Then there exist $A, B in RR$ with
  $A inter B = emptyset$ but
  $mu(A union B) != mu(A) + mu(B)$. In particular,
  there is no translation invariant measure
  on $(RR, 2^RR)$ which assigns any
  interval $[a, b]$ measure $b - a$.
]

#proof[
  Step 1. For $a in [-1, 1]$, define the sets
  $
  S_a = {s in [-1, 1] : a - s in QQ}.
  $
  Note that if $S_a inter S_b != emptyset$, then
  $S_a = S_b$: Indeed, if $s in S_a inter S_b$,
  then $a - s = r_1 in QQ$ and $b - s = r_2 in QQ$,
  hence $a - b = r_1 - r_2 in QQ$ and
  $b in S_a$. Note that
  $[-1, 1] = union.big_(a in [-1, 1]) S_a$.

  Step 2. By the axiom of choice, there exists a
  set $V subset.eq [-1, 1]$ (a _Vitali set_) containing exactly one element from
  distinct $S_a$. Note that
  $V$ is uncountable since
  each $S_a$ is countable
  but $[-1, 1] = union.big_(a in V) S_a$ is uncountable.

  Step 3. Let $\{r_k\}_(k = 1)^infinity$ be
  an enumeration of $QQ inter [-2, 2]$,
  and consider the sets $r_k + V$. Observe
  that these sets are disjoint: If
  $r_k + v_1 = r_j + v_2$
  for $v_1, v_2 in V$, then
  $v_2 - v_1 = r_k - r_j in QQ$,
  so $v_1, v_2 in S_a$ for some $a$. But $V$
  only contains one element of $S_a$,
  so $v_1 = v_2$ and thus $r_k = r_j$.
  Moreover, $union.big_(k = 1)^infinity (r_k + V) supset.eq [-1, 1]$:
  If $a in [-1, 1]$, we can find
  $v in V inter S_a$, then $a - v in QQ$
  and $|a - v| <= 2$, so we can find some $r_k$ with
  $a - v = r_k$. Thus
  $
    2 = mu([-1, 1])
    <= mu(union.big_(k = 1)^infinity (r_k + V))
    <= sum_(k = 1)^infinity mu(r_k + V)
     =sum_(k = 1)^infinity mu(V)
  $
  by the four assumptions on $mu$, used in order.
  In particular, $mu(V) > 0$.

  Step 4. Since $V subset.eq [-1, 1]$ and
  $r_k in [-2, 2]$, we have
  $union.big_(k = 1)^infinity (r_k + V) subset.eq [-3, 3]$.
  Thus
  $
    mu([-3, 3])
    >= mu(union.big_(k = 1)^n (r_k + V))
  $
  for every $n$ by monotonicity. Since the
  $r_k + V$ are disjoint, if finite additivity held,
  then
  $
    6 = mu([-3, 3]) >= sum_(k = 1)^n mu(r_k + V)
    = sum_(k = 1)^n mu(V)
    = n mu(V)
  $
  by translation invariance,
  which is a contradiction for $n > 1 / 6 mu(V)$.
]

#corollary[
  The outer measure is not a measure on $(RR, 2^RR)$.
  In fact, there exist
  $A, B subset.eq RR$ with $A inter B = emptyset$
  but $|A union B| != |A| + |B|$.
]

== Lebesgue Measurability

#proposition[
  Suppose $G subset.eq RR$ is open and
  $A subset.eq RR$ is disjoint from $G$. Then
  $
    |G union A| = |G| + |A|.
  $
]

#proof[
  Note that $|G union A| <= |G| + |A|$
  by subadditivity, so it suffices to show
  the reverse.

  Step 1. Consider $G = (a, b)$. Since
  $|{a, b}| = 0$, we can assume without loss of
  generality that $a, b in.not A$. Take
  any cover $\{I_n\}_(n = 1)^infinity$ of
  $G union A$, and let
  $
    J_n = I_n inter (-infinity, a), quad
    K_n = I_n inter (a, b), quad L_n = I_n inter (b, infinity).
  $
  Now $K_n, J_n, L_n$ are disjoint, so
  $ell(I_n) = ell(K_n) + ell(J_n) + ell(L_n)$ for
  every $n >= 1$, hence
  $
    sum_(n = 1)^infinity ell(I_n)
    = sum_(n = 1)^infinity ell(K_n)
    + sum_(n = 1)^infinity ell(J_n)
    + sum_(n = 1)^infinity ell(L_n)
    >= |G| + |A|
  $
  since $\{K_n\}_(n = 1)^infinity$ covers
  $G$ and $\{J_n\}_(n = 1)^infinity union \{L_n\}_(n = 1)^infinity$
  covers $A$. Taking the infimum over all
  possible covers
  $\{I_n\}_(n = 1)^infinity$ of $G union A$, we
  get $|G union A| >= |G| + |A|$.

  Step 2. Induction extends the above
  to any finite number of intervals.

  Step 3. Let $G = union.big_(n = 1)^infinity E_n$
  be a countable union of disjoint open intervals
  (the general case follows since any open set in
  $RR$ can be written in this form). Then
  $
    |G union A| >= abs(union.big_(n = 1)^N E_n union A)
    >= |A| + union.big_(n = 1)^N ell(E_n)
  $
  by the finite number of intervals case.
  Taking $N -> infinity$, we get
  $
    |G union A|
    >= |A| + sum_(n = 1)^infinity ell(E_n)
    >= |A| + |G|. #qedhere
  $
]

#proposition[
  Suppose $F subset.eq RR$ is closed and
  $A subset.eq RR$ is disjoint from $F$. Then
  $
    |F union A| = |F| + |A|.
  $
]

#proof[
  Again $|F union A| <= |F| + |A|$ is automatic
  by subadditivity. Suppose
  $\{I_n\}_(n = 1)^infinity$ is a cover of $F union A$,
  and let $G = union.big_(n = 1)^infinity I_n$,
  which is open. Then $G without F$ is an open set
  containing $A$, so
  $
    |G| = |G without F| + |F|
    >= |A| + |F|
  $
  since $G without F$ is open and $G without F$
  is disjoint from $F$. Since
  $|G| <= sum_(n = 1)^infinity ell(I_n)$,
  $
    sum_(n = 1)^infinity ell(I_n)
    >= |A| + |F|.
  $
  Taking the infimum over all covers
  $\{I_n\}_(n = 1)^infinity$ of $F union A$,
  we get $|F union A| >= |A| + |F|$.
]

#definition[
  We say that $A subset.eq RR$
  is _Lebesgue measurable_ if for every $epsilon > 0$,
  there exists a closed set $F subset.eq A$
  such that $|A without F| < epsilon$.
  We denote
  $
    cal(L)
    = { A subset.eq RR : A "is Lebesgue measurable" }.
  $
]

#proposition[
  The collection $cal(L)$ of Lebesgue measurable
  subsets of $RR$ is a $sigma$-algebra on $RR$
  containing all Borel sets.
]

#proof[
  It follows from definitions that closed
  sets lie in $cal(L)$. Since closed
  sets generate the Borel $sigma$-algebra, we
  automatically get that $cal(L)$ contains
  all Borel sets once we show it is a
  $sigma$-algebra.

  Step 1. We first check $cal(L)$ is closed
  under countable intersection.
  Suppose $B_n in cal(L)$. Fix $epsilon > 0$, and
  find $F_n subset.eq B_n$ closed such that
  $abs(B_n without F_n) < epsilon slash 2^n$.
  Then $inter.big_(n = 1)^infinity F_n$
  is closed, and
  $
    (inter.big_(n = 1)^infinity B_n)
    without (inter.big_(n = 1)^infinity F_n)
    subset.eq union.big_(n = 1)^infinity (B_n without F_n),
  $
  so by countable subadditivity,
  $
    abs((inter.big_(n = 1)^infinity B_n)
    without (inter.big_(n = 1)^infinity F_n))
    <= sum_(n = 1)^infinity |B_n without F_n| < epsilon.
  $
  It follows that $inter.big_(n = 1)^infinity B_n in cal(L)$, as desired.

  Step 2. Now we check $cal(L)$ is closed
  under complement. Let $B in cal(L)$, and
  first assume $|B| < infinity$.
  Fix $epsilon > 0$ and find $F subset.eq B$
  closed with $|B without F| < epsilon slash 2$.
  Find $G supset.eq B$ open with
  $|G| - |B| < epsilon slash 2$ (this exists
  by the definition of outer measure). Note that
  $
    (RR without B) without (RR without G)
    = G without B subset.eq G without F,
  $
  so by the additivity property for the closed set $F$,
  $
    |(RR without B) without (RR without G)|
    &<= |G without F|
    = |G| - |F| \
    &= |G| - |B| + |B| - |F|
    <= epsilon / 2 + |B without F|
    < epsilon / 2 + epsilon / 2
    = epsilon
  $
  Since $RR without G$ is closed, we get
  $RR without B in cal(L)$. Now assume
  $|B| = infinity$, and consider
  $
    B_k = B inter [-k, k] in cal(L)
  $
  (since $cal(L)$ is closed under intersection
  by Step 1). Then
  $RR without B_k in cal(L)$ by the
  finite measure case,
  hence $RR without B = RR without union.big_(k = 1)^infinity B_k = inter.big_(k = 1)^infinity (RR without B_k) in cal(L)$
  by Step 1.
]

#proposition[
  Let $B subset.eq RR$ be Lebesgue measurable and
  $A subset.eq RR$ disjoint from $B$. Then
  $
    |A union B| = |A| + |B|.
  $
]

#proof[
  As always, we have $|A union B| <= |A| + |B|$
  by subadditivity. Fix $epsilon > 0$. Since
  $B in cal(L)$, we can find $F subset.eq B$
  closed such that $|B without F| < epsilon$. Then
  $
    |A union B| >= |A union F|
    = |A| + |F| >= |A| + |B| - epsilon
  $
  by the additivity property for closed sets.
  Since $epsilon > 0$ was arbitrary,
  $|A union B| >= |A| + |B|$.
]

#remark[
  The above result shows the Vitali set
  is not Lebesgue measurable (hence not Borel).
]

#theorem[
  The outer measure is a measure on
  $(RR, cal(L))$, called the _Lebesgue measure_ on $RR$.
]

#proof[
  It just remains to prove countable additivity.
  Suppose $A_n in cal(L)$ are disjoint.
  We have
  $abs(union.big_(n = 1)^infinity A_n)
    <= sum_(n = 1)^infinity |A_n|$
  by countable subadditivity, and
  $
    abs(union.big_(n = 1)^infinity A_n)
    >= abs(union.big_(n = 1)^N A_n)
    = sum_(n = 1)^N |A_n|
  $
  for every $N >= 1$ by finite additivity.
  Taking $N -> infinity$, we get the reverse inequality.
]

#remark[
  We will denote the Lebesgue measure on $RR$
  by $lambda$, and write
  $cal(L)^1(RR) := cal(L)^1(RR, d lambda)$.
]

#proposition[
  Let $A subset.eq RR$. The following are equivalent:
  + $A$ is Lebesgue measurable;
  + there exists an $F_sigma$ set $F subset.eq A$
    such that $|A without F| = 0$;
  + for every $epsilon > 0$, there exists an open
    set $G subset.eq A$ such that $|G without A| < epsilon$;
  + there exists a $G_delta$ set
    $G supset.eq A$ such that $|G without A| = 0$.
]

// == The Cantor Set
//
//
// == Approximation in $cal(L)^1(RR)$
//
// == Differentiation
//
// #pagebreak()
// = Product Measures
//
// #pagebreak()
// = $L^p$ Spaces and Hilbert Spaces
//
// == Construction of $L^p$ Spaces
//
// == Completeness
//
// == Duality
//
// == Orthogonality in Hilbert Spaces
//
// #pagebreak()
// = Real and Complex Measures
//
// #pagebreak()
// = Fourier Analysis
//
// == Approximations to the Identity
//
// == Fourier Series
//
// == Fourier Transform
//
// #pagebreak()
// = Probability
