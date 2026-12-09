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

#let esssup = math.op($upright("ess") thin upright("sup")$, limits: true)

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
  - (countable subadditivity) $mu(union.big_(k = 1)^infinity A_k) <= sum_(k = 1)^infinity mu(A_k)$
    for $A_k subset.eq RR$,
  - (translation invariance) $mu(t + A) = mu(A)$ for all $A subset.eq RR$ and $t in RR$.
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

== Approximation in $cal(L)^1(RR)$

#definition[
  We say that $g : RR -> RR$ is a _step function_
  on $RR$ if
  $
    g(x) = sum_(k = 1)^n a_k chi_(I_k) (x)
  $
  for some $a_k in RR$ and bounded intervals $I_k$.
]

#remark[
  We may assume without loss of generality
  that the $I_k$ are disjoint, then
  $
    norm(g)_1 = sum_(k = 1)^n abs(a_k) abs(I_k).
  $
]

#proposition[
  Suppose $f in cal(L)^1(RR)$. Then for every
  $epsilon > 0$, there exists a step function $g$
  such that
  $norm(f - g)_1 < epsilon$.
]

#proof[
  First, find a simple function
  $h = sum_(k = 1)^n a_k chi_(A_k)$
  with $A_k in cal(L)$ (and $|A_k| < infinity$) such that
  $
  norm(h - f)_1 < epsilon / 2.
  $
  Since the $A_k$ are Lebesgue measurable,
  we can find open sets $G_k supset.eq A_k$
  such that
  $
    abs(G_k without A_k) < epsilon / (4n abs(a_k)).
  $
  Now each $G_k$ is a countable union of intervals, so
  we can find sets $E_k subset.eq G_k$
  which are each a finite union of intervals such that
  $
    abs(G_k without E_k) < epsilon / (4n abs(a_k)).
  $
  Therefore, we can bound
  $
    ||chi_(A_k) - chi_(E_k)||_1
    = ||chi_(G_k without A_k) + chi_(G_k without E_k)||_1
    <= abs(G_k without A_k) + abs(G_k without E_k)
    <= epsilon / (2n abs(a_k)).
  $
  So for the step function
  $g = sum_(k = 1)^n a_k chi_(E_k)$, we have
  $
    norm(h - g)_1
    <= sum_(k = 1)^n abs(a_k) dot.c epsilon / (2n abs(a_k))
    = epsilon / 2,
  $
  so $norm(f - g)_1 <= norm(f - h)_1 + norm(h - g)_1 < epsilon slash 2 + epsilon slash 2 = epsilon$.
]

#theorem[
  Suppose $f in cal(L)^1(RR)$. Then for every $epsilon > 0$,
  there exists a continuous function $g$ such that
  $norm(f - g)_1 < epsilon$. Moreover, $g$ can be
  chosen to be compactly supported.
]

#proof[
  Fix $epsilon > 0$, and choose a step
  function $h = sum_(k = 1)^n a_k chi_(I_k)$
  such that $norm(f - h)_1 < epsilon slash 2$.
  Note that for any $delta > 0$ and finite interval
  $I$, we can find a continuous
  $eta$ with
  $||eta - chi_I||_1 < delta$ and
  $eta = 0$ outside $I$ (for example, take
  $eta$ to be a trapezoid supported inside $I$). So
  for each $I_k$, we can find $g_k$ continuous
  such that $||g_k - chi_(I_k)||_1 < epsilon slash (2 abs(a_k) n)$ and
  $g_k = 0$ outside $I_k$. Then the
  function $g = sum_(k = 1)^n a_k g_k$ is continuous,
  and
  $
    norm(h - g)_1
    = norm(sum_(k = 1)^n a_k (g_k - chi_(I_k)))_1
    <= sum_(k = 1)^n a_k ||a_k - chi_(I_k)||_1
    <= epsilon / 2.
  $
  Therefore,  $norm(f - g)_1 <= norm(f - h)_1 + norm(h - g)_1 < epsilon$.
]

== Differentiation

#proposition("Markov's inequality")[
  Let $(X, cal(S), mu)$ be a measure space,
  and let $f in cal(L)^1(X, d mu)$. Then
  for every $c > 0$, we have
  $
    mu({x in X : f(x) > c})
    <= norm(f)_1 / c.
  $
]

#proof[
  We can write
  $
    norm(f)_1
    = integral_X abs(f) thin d mu
    >= integral_({x : f(x) > c}) abs(f) thin d mu
    >= integral_{x : f(x) > c} c thin d mu
    = c mu({x : f(x) > c}). #qedhere
  $
]

#theorem("Simple Vitali covering")[
  Suppose $I_1, dots, I_n subset.eq RR$ are open
  intervals. Then there exist
  $k_1, dots, k_m in {1, dots, n}$ such that
  $\{I_(k_j)\}_(j = 1)^m$ are disjoint and
  $
    union.big_(k = 1)^n I_k subset.eq union.big_(j = 1)^m 3 * I_(k_j),
  $
  where $3 * I$ denotes the interval with length
  $3 abs(I)$ about the same center as $I$.
]

#proof[
  Choose $I_(k_1)$ to be an interval of maximal length,
  and inductively choose $I_(k_(j + 1))$ to be an interval
  of maximal length among those disjoint from
  $I_(k_1), dots, I_(k_j)$. This procedure terminates
  since there are only finitely many $I_j$.
  Say we end up with the collection
  $\{I_(k_j)\}_(j = 1)^m$.
  
  The intervals $I_(k_j)$ are disjoint by construction.
  Now consider $I_ell$. Then
  $
    I_ell inter union.big_(j = 1)^m I_(k_j) != emptyset
  $
  since the procedure above terminated, so consider
  the smallest index $s$ such that
  $I_ell inter I_(k_s) != emptyset$.
  By the way we picked $I_(k_s)$, we must
  have $|I_ell| <= |I_(k_s)|$, hence
  $I_ell subset.eq 3 * I_(k_s)$.
]

#definition[
  Let $h : RR -> RR$ measurable.
  The _Hardy-Littlewood maximal function_ of $h$ is
  $
    h^*(x) := sup_(t > 0) 1 / (2 t) integral_(x - t)^(x + t) abs(h(s)) thin d s.
  $
]

#remark[
  We have the following:
  + If $|h(x)| <= c$, then $h^*(x) <= c$.
  + For $h = chi_([0, 1])$, one can check that
    $
      h^*(x) =
      cases(
        1 quad & "if" 0 < x < 1\,,
        1 slash 2 quad & "if" x = 0\, 1\,,
        1 slash (2x) quad & "if" x > 1\,,
        1 slash (2(1 - x)) quad & "if" x < 0
      ).
    $
    Note that $h^*$ need not be integrable, but
    $h^*$ is always measurable (see (3) below).
  + (Exercise)
    ${x in RR : h^*(x) > c}$ is open for every $c > 0$
    (i.e. $h^*$ is _lower semicontinuous_).
]

#theorem("Hardy-Littlewood maximal inequality")[
  Let $h in cal(L)^1(RR)$.
  Then for every $c > 0$,
  $
    |{x in RR : h^*(x) > c}|
    <= (3 norm(h)_1) / c.
  $
  In otherwords, $h^*$ is _weak-$L^1$_.
]

#proof[
  Fix $c > 0$. For all $x$ such that
  $h^*(x) > c$, we can find $t_x > 0$ such that
  $
    1 / (2 t_x) integral_(x - t_x)^(x + t_x) abs(h(s)) thin d s > c.
  $
  Let $E = {x : h^*(x) > c}$, and
  $F$ any compact subset of $E$. Now
  $F subset.eq union.big_(x in F) (x - t_x, x + t_x)$,
  so by the compactness of $F$ we can find a
  subcollection of intervals $I_1, dots, I_n$
  with $F subset.eq union.big_(k = 1)^n I_k$.
  By the Vitali covering lemma, we can choose disjoint
  $I_(k_j)$ such that
  $F subset.eq union.big_(j = 1)^m 3 * I_(k_j)$.
  Then
  $
    |I_(k_j)|
    < 1 / c integral_(I_(k_j)) abs(h(x)) thin d x
  $
  by construction, so
  $|F| <= sum_(j = 1)^m |3 I_(k_j)| = 3 sum_(j = 1)^m |I_(k_j)| <= 3 norm(h)_1 slash c$
  by the above bound and disjointness.
  Taking the supremum over $F subset.eq E$ compact,
  we get $|E| subset.eq 3 norm(h)_1 slash c$.
]

#theorem("Lebesgue differentiation theorem")[
  Let $f in cal(L)^1(RR)$.
  For a.e. $x in RR$,
  $
    lim_(t arrow.br 0) 1 / (2t) integral_(x - t)^(x + t) abs(f(s) - f(x)) thin d s = 0.
  $
  The points for which the above limit holds are
  called the _Lebesgue points_ of $f$.
]

#proof[
  Let $delta > 0$, and choose continuous functions $h_k$
  such that
  $
    ||f - h_k||_1 < delta / (k 2^k).
  $
  Define $E_k = { x : |f - h_k| <= 1 slash k} inter { x : (f - h_k)^* <= 1 slash k }$, then
  $
    RR without E_k
    = { x : |f - h_k| > 1 slash k} union { x : (f - h_k)^* > 1 slash k}.
  $
  By Markov's inequality and the
  Hardy-Littlewood maximal inequality,
  $
    |{x : |f - h_k| > 1 slash k}|
    &<= k""||f - h_k||_1 = delta / (2^k), \
    |{x : (f - h_k)^* > 1 slash k}|
    &<= 3 k""||f - h_k||_1 = (3 delta) / (2^k),
  $
  so $|RR without E_k| <= delta slash 2^(k - 2)$.
  Thus for $E = inter.big_(k = 1)^infinity E_k$, we have
  $
    |RR without E| = abs(union.big_(k = 1)^infinity (RR without E_k))
    <= 4 delta.
  $
  We claim that for all $x in E$, the desired
  convergence holds: For any $k >= 1$,
  $
    1 / (2t) integral_(x - t)^(x + t) |f(s) - f(x)| thin d s
    &<= 1 / (2t) integral_(x - t)^(x + t) |f(s) - h_k (s)| thin d s
     1 / (2t) integral_(x - t)^(x + t) |h_k (s) - h_k (x)| thin d s \
    &quad quad quad
    "" + 1 / (2t) integral_(x - t)^(x + t) |h_k (x) - f(x)| thin d s \
    &<= (f - h_k)^*(x)
    + 1 / (2t) integral_(x - t)^(x + t) |h_k (s) - h_k (x)| thin d s \
    &quad quad quad "" + abs(h_k (x) - f(x)) \
    &<= 2 / k
    + 1 / (2t) integral_(x - t)^(x + t) abs(h_k (s) - h_k (x)) thin d s.
  $
  Now given $epsilon > 0$, choose $k$ large enough
  such that $1 slash k < epsilon$,
  and choose (by continuity of $h_k$)
  $tau > 0$ such that $|h_k (s) - h_k (x)| < 1 slash k$
  for all $s$ with $|s - x| < tau$.
  Then for all $t < tau$,
  $
    1 / (2t) integral_(x - t)^(x + t) |f(s) - f(x)| thin d s
    <= 2 / k + 1 / k
    = 3 / k < epsilon,
  $
  and so we get the desired convergence
  for $x in E$.
  Finally, let $A$ be the set on which the desired
  convergence does not hold. The above argument
  shows $A subset.eq RR without E$,
  so $|A| <= |RR without E| <= 4 delta$.
  As $delta$ was arbitrary, we get $|A| = 0$,
  so the desired convergence holds a.e.
]

#corollary[
  Let $f in cal(L)^1(RR)$. Then for a.e.
  every $x in RR$,
  $
    1 / (2t) integral_(x - t)^(x + t) f(s) thin d s
    limits(stretch(->))_(t arrow.br 0) f(x).
  $
]

#proof[
  At any Lebesgue point $x in RR$ of $f$,
  $
    abs(1 / (2t) integral_(x - t)^(x + t) (f(s) - f(x)) thin d s)
    <= 1 / (2t) integral_(x - t)^(x + t) abs(f(s) - f(x)) thin d s
    limits(stretch(->))_(t arrow.br 0) 0. #qedhere
  $
]

#theorem("Fundamental theorem of calculus I")[
  Let $f in cal(L)^1(RR)$ and define
  $
    g(x) := integral_(-infinity)^x f(s) thin d s.
  $
  If $f$ is continuous at $b in RR$, then
  $g$ is differentiable at $b$ and
  $g'(b) = f(b)$.
]

#proof[
  Write $g(x + t) - g(x) = integral_(-infinity)^(x + t) f(s) thin d s - integral_(-infinity)^x f(s) thin d s = integral_x^(x + t) f(s) thin d s$.
  By continuity,
  $
    1 / t integral_x^(x + t) |f(s) - f(x)| thin d s
    <= sup_({s : abs(s - x) <= abs(t)}) |f(s) - f(x)|
    limits(stretch(->))_(t -> 0) 0,
  $
  and therefore we have the convergence
  $
    (g(x + t) - g(x)) / t
    = 1 / t integral_x^(x + t) f(s) thin d s
    limits(stretch(->))_(t -> 0) f(x).
    #qedhere
  $
]

#theorem("Fundamental theorem of calculus II")[
  Let $f in L^1(RR)$ and define
  $
    g(x) := integral_(-infinity)^x f(s) thin d s.
  $
  Then $g$ is differentiable for a.e.
  $x in RR$, and $g'(x) = f(x)$ at such points.
]

#proof[
  For any Lebesgue point $x in RR$ of $f$, we have
  $
    abs((g(x + t) - g(x)) / t - f(x))
    &= abs(1 / t integral_x^(x + t) (f(s) - f(x)) thin d s) \
    &<= 1 / t integral_x^(x + t) abs(f(s) - f(x))
    thin d s
    <= 1 / t integral_(x - t)^(x + t) abs(f(s) - f(x)) thin d s
    limits(stretch(->))_(t arrow.br 0) 0.
  $
  The same limit holds for $t arrow.tr 0$
  (we get the integral from $x - t$ to $x$ instead).
]

#example[
  Does there exist a measurable set $E subset.eq RR$
  such that
  $
    abs(E inter [0, b])
    = b / 2
  $
  for every $0 <= b <= 1$? The answer is no. Suppose
  there were such a set $E$, and consider
  $
    g(b) = integral_0^b chi_E thin d s
    = abs(E inter [0, b]) = b / 2,
  $
  so $g'(b) = 1 slash 2$ for all $b$.
  But by the fundamental theorem of calculus,
  $g'(b) = chi_E (b) = 0$ or $1$ for a.e. $b in RR$,
  which is a contradiction.
]

#definition[
  Let $E subset.eq RR$ be measurable. The _density_
  of $E$ at $x in RR$ is
  $
    lim_(t arrow.br 0) 1 / (2t) abs(E inter (x - t, x + t)).
  $
]

#proposition[
  Let $E subset.eq RR$ be measurable. Then the
  density of $E$ is $1$ at a.e. $x in E$
  and $0$ at a.e. $x in.not E$.
]

#proof[
  First assume $|E| < infinity$, so
  $chi_E in cal(L)^1(RR)$. Then by the Lebesgue
  differentiation theorem,
  $
    1 / (2t) abs(E inter (x - t, x + t))
    = 1 / (2t) integral_(x - t)^(x + t) chi_E (s) thin d s
    limits(stretch(->))_(t arrow.br 0) chi_E (x)
  $
  for a.e. $x in RR$, which proves the result
  for $|E| < infinity$.

  If $|E| = infinity$, then
  write $E = union.big_(k = 1)^infinity (E inter (-k, k))$
  and apply the finite measure case, noting that
  a countable union of measure zero sets
  is still measure zero.
]

#pagebreak()

= Product Measures

== Product $sigma$-Algebra

#definition[
  Let $(X, cal(S)), (Y, cal(T))$
  be measurable spaces. A set is a _measurable rectangle_
  in $X times Y$ if it has the form
  $
    A times B, quad A in cal(S), B in cal(T).
  $
  The _product $sigma$-algebra_
  $cal(S) times.o cal(T)$
  is the minimal $sigma$-algebra on $X times Y$
  containing all measurable rectangles.
]

#definition[
  Let $E subset.eq X times Y$. The _sections_ of
  $E$ are
  $
    [E]_x = {y in Y : (x, y) in E} quad "and" quad
    [E]^y = {x in X : (x, y) in E}.
  $
]

#proposition[
  Let $(X, cal(S)), (Y, cal(T))$ be measurable
  spaces, and suppose
  $E in cal(S) times.o cal(T)$. Then
  $[E]_x in cal(T)$ for every $x in X$ and
  $[E]^y in cal(S)$ for every $y in Y$.
]

#proof[
  Define $cal(F)$ to be the collection of
  $E in cal(S) times.o cal(T)$ for which
  $[E]_x in cal(T)$ for every $x in X$ and
  $[E]^y in cal(S)$ for every $y in Y$.
  Observe first that $cal(F)$ contains
  all measurable
  rectangles: If $E = A times B$ with
  $A in cal(S)$ and $B in cal(T)$, then
  $[E]_x$ is either $B$ or $emptyset$, which are both
  in $cal(T)$. Similarly, $[E]^y in cal(S)$.
  Now, the following formulas for sections
  $
    [(X times Y) without E]_x
    = Y without [E]_x
    quad "and" quad
    [union.big_(n = 1)^infinity E_n]_x
    = union.big_(n = 1)^infinity \[E_n\]_x
  $
  (and similarly for sections in $y$)
  show that $cal(F)$ is a $sigma$-algebra,
  hence $cal(S) times.o cal(T) subset.eq cal(F)$.
]

#definition[
  Let $f : X times Y -> RR$. The
  _sections_ of $f$ are
  $
    [f]_x : Y --> RR quad "and" quad
    [f]^y : X --> RR
  $
  defined by $[f]_x (y) = [f]^y (x) = f(x, y)$.
]

#proposition[
  Let $(X, cal(S)), (Y, cal(T))$ be measurable spaces,
  and suppose $f : X times Y -> RR$ is measurable
  with respect to $cal(S) times.o cal(T)$. Then
  $[f]_x$ is $cal(T)$-measurable for every
  $x in X$ and $[f]^y$ is $cal(S)$-measurable for
  every $y in Y$.
]

#proof[
  Let $D subset.eq RR$ be any Borel set. Observe that
  $
    y in [f]_x^(-1)(D)
    <==> f(x, y) in D
    <==> y in \[f^(-1)(D)\]_x,
  $
  so $[f]_x^(-1)(D) = \[f^(-1)(D)\]_x$ for
  every $x in X$. Since $f$ is measurable,
  $f^(-1)(D) in cal(S) times.o cal(T)$, and
  so $\[f^(-1)(D)\]_x in cal(T)$. Thus
  $[f]_x$ is $cal(T)$-measurable, and a similar
  argument works for $[f]^y$.
]

== Monotone Classes

#definition[
  A nonempty collection $cal(A)$ of subsets of $X$
  is called an _algebra_
  if $E in cal(A)$ implies $X without E in cal(A)$ and
  $E, F in cal(A)$ implies $E union F in cal(A)$.
]

#remark[
  We always have $emptyset, X in cal(A)$:
  Given any $E in cal(A)$, we have
  $X = E union (X without E) in cal(A)$,
  and therefore $emptyset = X without X in cal(A)$
  as well.
]

#example[
  Finite unions of intervals (including open and closed
  intervals, as well as points)
  form an algebra on $RR$, but countable unions
  of intervals do not form an algebra on $RR$
  (since $QQ$ is a countable union of intervals, but
  $RR without QQ$ is not).
]

#proposition[
  Let $(X, cal(S)), (Y, cal(T))$ be measurable
  spaces. The set
  $
    cal(A) = {"finite unions of measurable rectangles in" X times Y}
  $
  is an algebra on $X times Y$. Moreover, any
  finite union of measurable rectangles can be
  written as a union of finitely many disjoint
  measurable rectangles.
]

#proof[
  It is clear that $cal(A)$ contains $emptyset$
  and is closed under finite union.

  We first prove that $cal(A)$ is closed under
  finite intersections. Note that
  $
    (A times B) inter (C times D)
    = (A inter C) times (B inter D),
  $
  and so we can write an intersection of finite
  unions of rectangles as
  $
    (union.big_(j = 1)^n A_j times B_j)
    inter (union.big_(ell = 1)^k C_ell times D_ell)
    &= union.big_(j = 1)^n union.big_(ell = 1)^k
    (A_j times B_j) inter (C_ell times D_ell) \
    &= union.big_(j = 1)^n union.big_(ell = 1)^k
    (A_j inter C_ell) union (B_j inter D_ell).
  $
  This gives that $cal(A)$ is closed under finite
  intersection.

  Now we can check closure under complement. We can write
  $
    (X times Y)
    without (A times B)
    = ((X without A) times Y) union (X times (Y without B)),
  $
  so the complement of a finite union of
  rectangles can be written as
  $
    (X times Y) without
    union.big_(j = 1)^n (A_j times B_j)
    = inter.big_(j = 1)^n (X times Y) without (A_j times B_j).
  $
  Each of the individual complements lies
  in $cal(A)$, and $cal(A)$ is closed under finite
  intersection, so the above set lies in $cal(A)$
  as well. Thus $cal(A)$ is an algebra.

  Finally, we prove that we can take the rectangles
  to be disjoint. For two rectangles
  $A times B$ and $C times D$, we can write
  the following disjoint union:
  $
    (A times B) union (C times D)
    = (A times B) union (C times (D without B))
    union ((C without A) times (D inter B)).
  $
  In general, we induct on the number of rectangles:
  Suppose
  $
    union.big_(j = 1)^n (A_j times B_j)
    = union.big_(ell = 1)^m (C_ell times D_ell), quad
    C_ell times D_ell "disjoint".
  $
  For another $A_(n + 1) times B_(n + 1)$,
  just apply the above splitting with each
  $C_ell times D_ell$.
]

#definition[
  A collection $cal(M)$ of subsets of $X$
  is a _monotone class_ if for any $E_n in cal(M)$
  with $E_1 subset.eq E_2 subset.eq dots.c$ (resp.
  $E_1 supset.eq E_2 supset.eq dots.c$), we have
  $union.big_(n = 1)^infinity E_n in cal(M)$ (resp.
  $inter.big_(n = 1)^infinity E_n in cal(M)$).
]

#example[
  Any $sigma$-algebra is a monotone class. However,
  the converse is not true: The collection of all
  intervals in $RR$ is a monotone class but not
  a $sigma$-algebra (e.g. the union of disjoint
  intervals need not be an interval).
]

#remark[
  Let $cal(A) subset.eq 2^X$ be some collection of
  subsets.
  Since the intersection of monotone classes is
  again a monotone class and $2^X$ is a monotone
  class containing $cal(A)$, there exists
  a minimal monotone class containing $cal(A)$.
]

#theorem("Monotone class theorem")[
  Suppose $cal(A)$ is an algebra on $X$.
  Then the minimal monotone class
  $cal(M)$ containing $cal(A)$ coincides with the
  minimal $sigma$-algebra $cal(S)$ containing $cal(A)$.
]

#proof[
  Clearly $cal(M) subset.eq cal(S)$ since a
  $sigma$-algebra is a monotone class. It therefore
  suffices to show that $cal(M)$ is also a $sigma$-algebra,
  then $cal(S) subset.eq cal(M)$ as well.

  Step 1. Define
  $cal(E) = { E in cal(M) : E union A in cal(M) "for all" A in cal(A)}$.
  Observe that $cal(A) subset.eq cal(E)$ since
  $cal(A)$ is an algebra. Also, $cal(E)$ is a monotone
  class: If $E_n in cal(E)$ with
  $E_1 subset.eq E_2 subset.eq dots.c$, then
  $
    \{E_n union A\}_(n = 1)^infinity subset.eq cal(M)
  $
  is an increasing sequence for any $A in cal(A)$,
  hence by the monotone class property,
  $
    (union.big_(n = 1)^infinity E_n) inter A
    = union.big_(n = 1)^infinity (E_n inter A)
    in cal(M).
  $
  A similar argument works for decreasing
  $E_n in cal(E)$.
  Thus $cal(M) subset.eq cal(E)$ by minimality, which
  means that $E union A in cal(M)$
  for any $E in cal(M)$ and $A in cal(A)$.

  Step 2. Let
  $cal(D) = {D in cal(M) : D union E in cal(M) "for all" E in cal(M)}$.
  Then $cal(A) subset.eq cal(D)$
  by Step 1, and the same argument as in Step 1
  shows that $cal(D)$ is a monotone class,
  so $cal(M) subset.eq cal(D)$. This means that
  $cal(M)$ is closed under finite unions.

  Step 3. We claim that $cal(M)$ is closed
  under countable unions. For
  $E_n in cal(M)$, write
  $
    union.big_(n = 1)^infinity E_n
    = union.big_(n = 1)^infinity F_n, quad
    F_n = E_1 union dots.c union E_n,
  $
  where $F_n in cal(M)$ by Step 2.
  Thus the above countable union lies in $cal(M)$ by the
  monotone class property (since the sets $F_n$ are
  increasing).

  Step 4. It remains to check $cal(M)$ is
  closed under complements. Let
  $cal(B) = {E in cal(M) : X without E in cal(M)}$, and
  note that $cal(A) subset.eq cal(B)$ since
  $cal(A)$ is an algebra. Given
  $E_n in cal(B)$ with
  $E_1 subset.eq E_2 subset.eq dots.c$, we have
  $
    X without union.big_(n = 1)^infinity E_n in cal(M)
    = union.big_(n = 1)^infinity (X without E_n)
    in cal(M)
  $
  since $\{X without E_n\}_(n = 1)^infinity subset.eq cal(M)$
  is decreasing. A similar argument works
  for $E_n in cal(B)$ decreasing, so
  $cal(M) subset.eq cal(B)$.
  Thus $cal(M)$ is closed under complements,
  hence $cal(M)$ is $sigma$-algebra, as claimed.
]

#remark[
  The monotone class theorem implies that
  $cal(S) times.o cal(T)$ is also the minimal monotone
  class containing all finite unions of measurable
  rectangles.
]

== Product Measures

#definition[
  Let $(X, cal(S), mu)$ be a measure space.
  We say that $mu$ is _finite_ if
  $mu(X) < infinity$, and _$sigma$-finite_
  if there exist $X_n subset.eq cal(S)$
  with $X = union.big_(n = 1)^infinity X_n$
  and $mu(X_n) < infinity$ for every $n >= 1$.
]

#remark[
  One can assume without loss of generality that the
  sets $X_n$ in the definition of
  $sigma$-finiteness are increasing
  (take $X_1 union dots.c union X_n$)
  or disjoint (take
  $X_n without (X_1 union dots.c union X_(n - 1))$).
]

#theorem[
  Let $(X, cal(S), mu), (Y, cal(T), nu)$ be
  measure spaces, and let $E in cal(S) times.o cal(T)$.
  If $nu$ is $sigma$-finite, then
  $x mapsto nu([E]_x)$ is $cal(S)$-measurable; if
  $mu$ is $sigma$-finite, then $y mapsto mu([E]^y)$
  is $cal(T)$-measurable.
]

#proof[
  By symmetry, it is enough
  to prove the statement just for
  $x mapsto nu([E]_x)$.

  Step 1. Assume first that $nu(Y) < infinity$.
  Start with $E = A times B$, then the function is
  $
    x mapsto.long nu([E]_x) = nu(B) chi_A (x),
  $
  which is $cal(S)$-measurable. Now assume
  $E = union.big_(j = 1)^n A_j times B_j = union.big_(ell = 1)^m C_ell times D_ell$ with
  $E_ell := C_ell times D_ell$ disjoint. Then we have
  $
    nu([E]_x)
    = nu(\[E_1\]_x) + dots.c + nu(\[E_m\]_x)
  $
  since the $E_ell$ are disjoint and $[E]_x = union.big_(ell = 1)^m \[E_ell\]_x$.
  This is then a sum of $cal(S)$-measurable functions,
  so it is $cal(S)$-measurable as well.
  It follows that the collection
  $cal(W)$ of $E in cal(S) times.o cal(T)$ for
  which $x mapsto nu([E]_x)$ is $cal(S)$-measurable
  contains the algebra of finite unions of
  measurable rectangles.

  Step 2. For $nu(Y) < infinity$, given Step 1,
  it suffices to show $cal(W)$ is a monotone
  class, then $cal(S) times.o cal(T) subset.eq cal(W)$
  by the monotone class theorem.
  Suppose $E_n in cal(W)$ with $E_1 subset.eq E_2 subset.eq dots.c$, then
  $
    nu([union.big_(n = 1)^infinity E_n]_x)
    = nu(union.big_(n = 1)^infinity \[E_n\]_x)
    = lim_(n -> infinity) nu(\[E_n\]_x)
  $
  by the continuity of measure. Since a limit
  of measurable functions is measurable, we get that
  $union.big_(n = 1)^infinity E_n in cal(W)$.
  A similar argument works for $E_n in cal(W)$
  decreasing, noting that $mu(Y) < infinity$, so
  continuity of measure from above applies.
  Thus $cal(W)$ is a monotone class, as claimed.

  Step 3. In general, cover $Y$ by increasing
  finite spaces and take limits.
]

#definition[
  Let $(X, cal(S), mu), (Y, cal(T), nu)$ be measure spaces, and
  assume $nu$ is $sigma$-finite. Define
  $
    (mu times nu)(E)
    := integral_X nu([E]_x) thin d mu, quad E in cal(S) times cal(T).
  $
]

#example[
  The definition implies that if
  $E = A times B$, then $(mu times nu)(E) = nu(B) mu(A)$.
]

#theorem[
  Let $(X, cal(S), mu), (Y, cal(T), nu)$ be
  measure spaces, and assume $nu$ is $sigma$-finite.
  Then $mu times nu$ is a measure on
  $(X times Y, cal(S) times.o cal(T))$.
]

#proof[
  Clearly $mu times nu >= 0$ and
  $(mu times nu)(emptyset) = 0$.
  Now suppose
  $E_n in cal(S) times.o cal(T)$ are disjoint.
  Then
  $
    (mu times nu)(union.big_(n = 1)^infinity E_n)
    &= integral_X nu([union.big_(n = 1)^infinity E_n]_x) d mu
    = integral_X nu(union.big_(n = 1)^infinity \[E_n\]_x) d mu \
    &= integral_X sum_(n = 1)^infinity nu(\[E_n\]_x) thin d mu
    = sum_(n = 1)^infinity integral_X nu(\[E_n\]_x) thin d mu
    = sum_(n = 1)^infinity (mu times nu)(E_n)
  $
  since the $\[E_n\]_x$ are disjoint, $nu$ is a measure,
  and using the monotone convergence theorem.
]

#theorem("Tonelli")[
  Let $(X, cal(S), mu), (Y, cal(T), nu)$ be
  $sigma$-finite measure spaces,
  $f : X times Y -> [0, infinity]$ measurable
  with respect to $cal(S) times.o cal(T)$. Then
  the functions
  $
    x mapsto.long integral_Y f(x, y) thin d nu
    quad "and" quad
    y mapsto.long integral_X f(x, y) thin d mu
  $
  are $cal(S)$-measurable and $cal(T)$-measurable,
  respectively, and
  $
    integral_X (integral_Y f(x, y) thin d nu(y)) d mu(x)
    = integral_Y (integral_X f(x, y) thin d mu(x)) d nu(y)
    = integral_(X times Y) f thin d(mu times nu).
  $
]

#proof[
  Step 1. Assume first that $mu(X), nu(Y) < infinity$
  and $f = chi_E$. Then we have already seen
  that
  $
    x mapsto.long integral_Y chi_E (x, y) thin d nu
    = nu([E]_x)
    quad "and" quad
    y mapsto.long integral_X chi_E (x, y) thin d mu
    = mu([E]^y)
  $
  are measurable. Define the collection
  $
    cal(M)
    := { E in cal(S) times.o cal(T) :
      integral_X nu([E]_x) thin d mu
      = integral_Y mu([E]^y) thin d nu
    }.
  $
  Note that $cal(M)$ contains any measurable
  rectangle $A times B$ since both sides
  are just $mu(A) nu(B)$. A direct
  computation using additivity then shows
  that $cal(M)$ contains all finite unions of
  rectangles (as such unions can always be taken
  to be disjoint). Finally, we claim
  $cal(M)$ is a monotone class: If
  $E_n in cal(M)$ with
  $E_1 subset.eq E_2 subset.eq dots.c$, then
  $union.big_(n = 1)^infinity E_n in cal(M)$
  by the continuity of measure from below and the monotone
  convergence theorem. The same argument
  works for decreasing $E_n in cal(M)$
  using the continuity of measure from above
  and bounded convergence
  theorem (since $mu(X), nu(Y) < infinity$).
  So $cal(M)$ is also a monotone class, hence
  $cal(S) times.o cal(T) subset.eq cal(M)$.

  Step 2. Write $Y = union.big_(j = 1)^infinity Y_j$
  with $Y_j$ increasing and $nu(Y_j) < infinity$.
  Note that equality holds for each $X times Y_j$,
  so by the monotone convergence theorem, we
  get equality for $X times Y$.
  A similar argument works for when $X$ is $sigma$-finite,
  so we get equality for $chi_E$ when $X, Y$ are
  $sigma$-finite.

  Step 3. Now consider general $f$. Consider the
  simple functions
  $
    f_k(x, y) =
    cases(
      k quad & "if" f(x, y) >= k\,,
      m slash 2^k quad & "if" f(x, y) in [m slash 2^k, (m + 1) slash 2^k)\,
    )
  $
  which satisfy $f_k arrow.tr f$ pointwise.
  Each $f_k$ is a linear combination
  of characteristic functions, so
  $
    integral_X integral_Y f_k (x, y) thin d nu(y) thin d mu(x)
    = integral_Y integral_X f_k (x, y) thin d mu(x) thin d nu(y)
  $
  by linearity (note that $integral_Y f_k (x, y) thin d nu(y)$ is a sum
  of measurable functions, hence measurable, and
  similarly for $integral_X f_k (x, y) thin d mu(x)$).
  Now since $f_k arrow.tr f$ pointwise,
  the monotone convergence theorem gives
  the above equality for $f$ (and
  $integral_Y f (x, y) thin d nu(y), integral_X f(x, y) thin d mu(x)$
  are then limits of measurable functions, hence
  measurable).

  Step 4. Finally, by a similar argument as above,
  $
    integral_(X times Y) f thin d(mu times nu)
    = integral_X integral_Y f(x, y) thin d nu(y) d mu(x)
  $
  (it is true for $chi_E$ by definition, then
  approximate general $f$ by simple functions again).
]

#remark[
  Note the following:
  + Tonelli's theorem can fail if the
    nonnegative assumption is dropped.
  + Tonelli's theorem can also fail if the $sigma$-finite
    assumption is dropped. Consider
    $([0, 1], cal(L), lambda)$
    and $([0, 1], 2^([0, 1]), sigma)$
    where $sigma$ is the counting measure on $[0, 1]$.
    For the diagonal
    $
      D = {(x, x) : x in [0, 1]},
    $
    we have $integral_0^1 chi_D (x, y) thin d sigma(y) = 1$
    for every $x$
    and $integral_0^1 chi_D (x, y) thin d lambda(x) = 0$
    for every $y$, so
    $
      integral_0^1 integral_0^1 chi_D (x, y) thin d sigma(y) thin d lambda(x)
      = 1 != 0
      = integral_0^1 integral_0^1 chi_D (x, y) thin d lambda(x) thin d sigma(y).
    $
]

#remark[
  If $(X, cal(S), mu), (Y, cal(T), nu)$ were
  measure spaces with $mu$ being $sigma$-finite,
  we could have also defined $mu times nu$
  on $(X times Y, cal(S) times.o cal(T))$ by
  $
    (mu times nu)(E)
    := integral_Y mu([E]^y) thin d nu, quad E in cal(S) times.o cal(T).
  $
  Tonelli's theorem says that when
  $mu, nu$ are both $sigma$-finite, the two
  definitions of $mu times nu$ coincide.
]

#theorem("Fubini")[
  Let $(X, cal(S), mu)$ be $sigma$-finite
  measure spaces, $f in cal(L)^1(X times Y, d(mu times nu))$.
  Then the functions
  $
    x mapsto.long integral_Y f(x, y) thin d nu
    quad "and" quad
    y mapsto.long integral_X f(x, y) thin d mu
  $
  are $cal(S)$-measurable and $cal(T)$-measurable,
  respectively, and each is finite a.e. Moreover,
  $
    integral_(X times Y) f thin d(mu times nu)
    = integral_X (integral_Y f(x, y) thin d nu(y)) d mu(x)
    = integral_Y (integral_X f(x, y) thin d mu(x)) d nu(y).
  $
]

#proof[
  Applying Tonelli's theorem to $|f|$ gives
  $
    integral_X integral_Y |f(x, y)| thin d nu(y) d mu(x)
    = integral_(X times Y) |f| thin d (mu times nu)
    < infinity
  $
  since $f in cal(L)^1(X times Y, d(mu times nu))$, so
  $abs(integral_Y f(x, y) thin d nu(y)) <= integral_Y |f(x, y)| thin d nu(y) < infinity$
  for a.e. $x$. So
  $
    integral_Y f^+ (x, y) thin d nu(y) < infinity
    quad "and" quad
    integral_Y f^- (x, y) thin d nu(y) < infinity
  $
  for a.e. $x$. Hence
  $integral_Y f(x, y) thin d nu(y)$ is well-defined
  away from a set of measure zero, and it is
  measurable as the difference
  of $integral_Y f^+ (x, y) thin d nu(y)$
  and $integral_Y f^- (x, y) thin d nu(y)$.
  Now
  $
    integral_(X times Y) f^(plus.minus) thin d (mu times nu)
    = integral_X integral_Y f^(plus.minus)(x, y) thin d nu(y) thin d mu(x)
  $
  by Tonelli's theorem, so linearity gives
  $
    integral_(X times Y) (f^+ - f^-) thin d (mu times nu)
    = integral_X integral_Y (f^+ - f^-)(x, y) thin d nu(y) thin d mu(x).
  $
  An analogous argument works for the other iterated
  integral.
]

#example[
  Let $f : [-1, 1] times [-1, 1] -> RR$
  (with $lambda times lambda$ on $[-1, 1] times [-1, 1]$)
  defined by
  $
    f(x, y) = y / ((x^2 + y^2)^2).
  $
  Note that $f$ is odd in $y$,
  so $integral_(-1)^1 f(x, y) thin d y = 0$
  for all $x != 0$, hence
  $
    integral_(-1)^1 integral_(-1)^1 y / ((x^2 + y^2)^2) thin d y thin d x = 0.
  $
  But the double integral is undefined (e.g.
  polar coordinates, $f(r, theta) = (r sin theta) slash r^4 = (sin theta) slash r^3$, which
  is not integrable
  near the origin). The other iterated
  integral is also undefined.
]

#definition[
  Let $(X, cal(S), mu)$ be a $sigma$-finite measure
  space, $f : X -> [0, infinity]$ measurable.
  Set
  $
    cal(U)_f := { (x, t) in X times [0, infinity] : 0 < t < f(x)}.
  $
]

#theorem[
  Let $(X, cal(S), mu)$ be a $sigma$-finite measure
  space and $f : X -> [0, infinity]$ measurable.
  Then $cal(U)_f$ is measurable (with respect to
  $cal(S) times.o cal(B)$), and
  $
    (mu times lambda)(cal(U)_f)
    = integral_X f thin d mu
    = integral_0^infinity mu({x in X : f(x) > t}) thin d lambda(t).
  $
]

#proof[
  Consider $E_k^m = f^(-1)([k slash m, (k + 1) slash m)) times (0, k slash m)$,
  and define
  $
    E_m = union.big_(k = 1)^(m^2 - 1) E_k^m
    quad "and" quad
    F_m = f^(-1)([m, infinity)) times (0, m).
  $
  Note that $E_m, F_m$ are measurable, and
  $cal(U)_f = union.big_(m = 1)^infinity (E_m union F_m)$,
  so $cal(U)_f$ is measurable. Now
  $
    (mu times lambda)(cal(U)_f)
    = integral_(X times (0, infinity)) chi_(cal(U)_f) thin d (mu times lambda),
  $
  and by Tonelli's theorem this is equal to
  $
    (mu times lambda)(cal(U)_f)
    = integral_((0, infinity)) integral_X chi_(cal(U)_f)(x, t) thin d mu(x) thin d lambda(t)
    = integral_((0, infinity)) mu({x : f(x) > t}) thin d lambda(t).
  $
  Applying Tonelli's theorem with the other
  order of integration, we get
  $
    (mu times lambda)(cal(U)_f)
    = integral_X integral_((0, infinity)) chi_(cal(U)_f)(x, t) thin d lambda(t) thin d mu(x)
    = integral_X f(x) thin d mu(x). #qedhere
  $
]

== Lebesgue Measure on $RR^n$

#proposition[
  Any open set in $RR^n$ is a countable union of
  open cubes.
]

#proof[
  This follows since $RR^n$ is second countable
  and has a basis by open cubes.
]

#theorem[
  Denote by $cal(B)_n$ the Borel $sigma$-algebra
  on $RR^n$. Then
  $cal(B)_m times.o cal(B)_n = cal(B)_(m + n)$.
]

#proof[
  Any open cube in $cal(B)_(m + n)$
  lies in $cal(B)_m times.o cal(B)_n$ since it is
  a measurable rectangle, and since any open set in
  $RR^n$ is a countable union of open cubes,
  $cal(B)_(m + n) subset.eq cal(B)_m times.o cal(B)_n$.
  For the reverse inclusion, consider the projection maps
  $pi_1 : RR^(m + n) -> RR^m$ and $pi_2 : RR^(m + n) -> RR^n$,
  which are continuous and hence Borel measurable.
  Thus for any $E in cal(B)_m$ and $F in cal(B)_n$,
  $
    E times RR^n = pi_1^(-1)(E)
    in cal(B)_(m + n) quad "and" quad
    RR^m times F = pi_2^(-1)(F)
    in cal(B)_(m + n).
  $
  It follows that $E times F = (E times RR^n) inter (RR^m times F) in cal(B)_(m + n)$.
  Thus $cal(B)_(m + n)$ is a $sigma$-algebra
  containing all measurable rectangles in
  $cal(B)_m times.o cal(B)_n$, hence
  $cal(B)_m times.o cal(B)_n subset.eq cal(B)_(m + n)$.
]

#remark[
  The products of the $cal(B)_n$ are associative, since
  $
    (cal(B)_m times.o cal(B)_n) times.o cal(B)_p
    = cal(B)_(m + n + p)
    = cal(B)_m times.o (cal(B)_n times.o cal(B)_p).
  $
]

#definition[
  The _Lebesgue measure_ on $(RR^n, cal(B)_n)$
  is $lambda_n = lambda times lambda_(n - 1)$
  (with $lambda_1 = lambda$), i.e.
  $
    lambda_n (E)
    = integral_RR lambda_(n - 1)([E]_x) thin d lambda
    = integral_RR integral_(RR^(n - 1)) chi_E (x, y) thin d lambda_(n - 1)(y) thin d lambda(x), quad E in cal(B)_n.
  $
]

#theorem[
  Given $E in cal(B)_n$ and $t in RR$, let
  $t E = {t x : x in E}$.
  Then $t E in cal(B)_n$ and
  $
    lambda_n (t E) = t^n lambda_n (E).
  $
  Also, $lambda_n$ is translation invariant:
  If $x in RR^n$, then
  $E + x in cal(B)_n$, and
  $
    lambda_n (E + x) = lambda_n (E).
  $
]

#proof[
  The sets $t E$ and $E + x$ are measurable
  since they are inverse images of $E$ under the
  continuous maps $y mapsto t^(-1) y$ (the measurability
  is obvious for $t = 0$) and
  $y mapsto y - x$.

  We prove the measure statement for
  dilation, the translation case is similar.
  For $n = 1$, we can use the
  outer measure: Given a cover $\{I_n\}_(n = 1)^infinity$
  of $E$, the dilated intervals
  $\{t I_n\}_(n = 1)^infinity$ form a cover of $t E$
  with $ell(t I_n) = t ell(I_n)$, hence
  $abs(t E) <= t abs(E)$. The
  reverse inequality then follows by writing
  $abs(E) = abs(t^(-1) t E) <= t^(-1) abs(t E)$
  (again the $t = 0$ case is obvious). In fact,
  we claim that
  $
    integral_RR g(x slash t) thin d lambda(x)
    = t integral_RR g(x) thin d lambda(x)
  $
  for any $g : RR -> [0, infinity]$ measurable.
  The above identity holds for $g = chi_E$ by the
  measure statement, then linearity implies the identity for
  simple functions, and then the monotone convergence
  gives the identity for general measurable $g >= 0$.

  In general, we can show that
  for any measurable $g : RR^n -> [0, infinity]$,
  $
    integral_(RR^n) g(x slash t) thin d lambda_n (x)
    = t^n integral_(RR^n) g(x) thin d lambda_n (x)
  $
  by using Tonelli's theorem to write the above
  as an iterated integral, then again to switch orders
  and pull out a factor of $t$ from each coordinate
  (using the $n = 1$ case).
  The statement about
  the measure then follows by taking
  $g = chi_E$.
]

#proposition[
  Suppose $f : RR^2 -> RR$ is such that
  $partial_x partial_y f$ and $partial_y partial_x f$
  are continuous. Then
  $
    partial_x partial_y f = partial_y partial_x f.
  $
]

#proof[
  Fix $(a, b) in RR^2$, and set
  $U_delta = [a, a + delta] times [b, b + delta]$
  for $delta > 0$. Then
  $
    integral_(U_delta) partial_x partial_y f thin d x thin d y
    &= integral_b^(b + delta) integral_a^(a + delta) partial_x partial_y f thin d x thin d y
    = integral_b^(b + delta) (partial_y f(a + delta, y) - partial_y f(a, y)) thin d y \
    &= f(a + delta, b + delta) - f(a + delta, b)
    - f(a, b + delta) + f(a, b)
  $
  by Fubini's theorem (note that
  a continuous function on a
  compact set is integrable) and the
  fundamental theorem of calculus.
  Integrating $partial_y partial_x f$ in the
  other order gives the same
  result, so
  $
    integral_(U_delta) partial_x partial_y f thin d x thin d y
    = integral_(U_delta) partial_y partial_x f thin d x thin d y.
  $
  Taking $delta -> 0$, we get
  $partial_x partial_y f = partial_y partial_x f$
  by continuity.
]


#pagebreak()
= $L^p$ Spaces and Hilbert Spaces

== Construction of $L^p$ Spaces

#definition[
  Let $FF = RR$ or $CC$.
  Let $(X, cal(S), mu)$ be a measure space, and let
  $f : X -> FF$ be a measurable function.
  For $0 < p < infinity$, define
  $
    norm(f)_p
    := (integral_X abs(f)^p thin d mu)^(1 slash p),
  $
  and define $norm(f)_infinity = esssup_X |f|$, where
  $
  esssup_X f
  = inf{c in RR : mu({x in X : f(x) > c}) = 0}.
  $
  For $0 < p <= infinity$, we call $norm(f)_p$
  the _$L^p$-norm_ of $f$, and define
  $
    cal(L)^p (X, d mu)
    := {f : X -> FF "measurable" : norm(f)_p < infinity}.
  $
  If $X = RR^n$ with $mu = lambda_n$,
  then we denote $cal(L)^p (RR^n) = cal(L)^p (RR^n, lambda_n)$,
  and if $X = ZZ^+$ with $mu$ the counting measure, then
  we denote $ell^p (ZZ^+) = cal(L)^p (ZZ^+, d mu)$.
]

#remark[
  Note the following:
  + If $X = RR$ with $mu$ the Lebesgue measure, then
    $norm(dot.c)_p$ is not a norm on
    $cal(L)^p (RR)$, since $norm(f)_p = 0$
    only implies $f = 0$ a.e.
  + If $0 < p < 1$, the triangle inequality does not hold:
    Take
    $
      f = chi_([0, 1]) quad "and" quad g = chi_([1, 2])
    $
    on $RR$ with the Lebesgue measure. Then
    $norm(f)_p = norm(g)_p = 1$, but
    $
      norm(f + g)_p
      = (integral_0^2 1^p thin d x)^(1 slash p)
      = 2^(1 slash p)
      > 2 = norm(f)_p + norm(g)_p.
    $
]

#proposition[
  Let $(X, cal(S), mu)$ be a measure space, and
  $f, g : X -> FF$ measurable.
  For $0 < p < infinity$,
  we have $norm(alpha f)_p = abs(alpha) norm(f)_p$
  for any $alpha in FF$, and
  $
    norm(f + g)_p^p
    <= 2^p \(norm(f)_p^p + norm(g)_p^p\).
  $
]

#proof[
  It is immediate that $norm(alpha f)_p = abs(alpha) norm(f)_p$.
  For the second statement, note that
  $
    (|f(x)| + |g(x)|)^p
    <= (2 max(|f(x)|, |g(x)|))^p
    <= 2^p (|f(x)|^p + |g(x)|^p),
  $
  and integrating this inequality gives
  $norm(f + g)_p^p <= 2^p \(norm(f)_p^p + norm(g)_p^p\)$.
]

#corollary[
  Let $(X, cal(S), mu)$ be a measure space
  and $0 < p < infinity$. Then
  $cal(L)^p (X, d mu)$ is a vector space (under
  the usual pointwise addition and scalar multiplication).
]

#definition[
  If $1 <= p < infinity$, the _H\u{f6}lder dual exponent_
  $p'$ to $p$ is defined by
  $
    1 / p + 1 / (p') = 1,
  $
  i.e. $p'$ is given by $p' = p slash (p - 1)$.
]

#proposition("Young's inequality")[
  Suppose $a, b > 0$ and $1 < p < infinity$. Then
  $
    a^p / p + b^(p') / (p') >= a b.
  $
]

#proof[
  Consider the function
  $
    f(a) = a^p / p + b^(p') / b - a b,
  $
  with $f'(a) = a^(p - 1) - b$.
  Then $f'(a) = 0 = 0$ if $a = b^(1 slash (p - 1))$,
  with $f$ decreasing on $\[0, b^(1 slash (p - 1))\)$
  and increasing on $\(b^(1 slash (p - 1)), infinity\)$. So $b^(1 slash (p - 1))$
  is a minimum, and
  $
    f\(b^(1 slash (p - 1))\)
    = b^(p slash (p - 1)) / p + b^(p') / (p') - b^(1 slash (p - 1)) dot.c b
    = b^(p') - b^(p') = 0
  $
  (using $p slash (p - 1) = p'$ and
  $1 slash p + 1 slash p' = 1$).
  Thus $f >= 0$ everywhere on $[0, infinity)$.
]

#theorem("H\u{f6}lder's inequality")[
  Suppose $(X, cal(S), mu)$ is a measure space, and
  let $1 <= p <= infinity$.
  For $f, g : X -> FF$ measurable, we have
  $
    norm(f g)_1 <= norm(f)_p norm(g)_(p').
  $
  (The $p = 2$ case is called the _Cauchy-Schwarz inequality_.)
]

#proof[
  One can check the $p = 1, infinity$ case separately.
  The inequality is clear if $norm(f)_p = 0$ or
  $norm(g)_(p') = 0$, so we may assume without loss
  of generality that $norm(f)_p = norm(g)_(p') = 1$
  (divide by the norm and pull out scalars).
  Then for $1 < p < infinity$, by Young's inequality,
  $
    integral_X abs(f(x)) abs(g(x)) thin d mu
    <= integral_X ((|f(x)|^p) / p + (|g(x)|^(p')) / (p')) thin d mu
    <= norm(f)_p^p / p + norm(g)_(p')^(p') / p'
    = 1 / p + 1 / p' = 1. #qedhere
  $
]

#corollary[
  Suppose $(X, cal(S), mu)$ is a measure space
  with $mu(X) < infinity$. Then
  $
    cal(L)^(p_2)(X, d mu) subset.eq cal(L)^(p_1)(X, d mu), quad p_1 <= p_2.
  $
]

#proof[
  Suppose $f in cal(L)^(p_2) (X, d mu)$.
  Then by H\u{f6}lder's inequality,
  $
    integral_X (|f|^(p_1) dot.c 1) thin d mu
    <= (integral_X (|f|^(p_1))^(p_2 slash p_1) thin d mu)^(p_1 slash p_2) (integral_X 1^q thin d mu)^(1 slash q)
    = norm(f)_(p_2)^(p_1) mu(X)^(1 slash q) < infinity,
  $
  where $q$ is the H\u{f6}lder dual
  to $p_2 slash p_1 >= 1$.
]

#remark[
  If $mu(X) = infinity$, this inclusion is
  in general not true.
  For $(RR, cal(B), lambda)$, we have
  $
    1 / (1 + |x|) in cal(L)^2(RR) without cal(L)^1(RR).
  $
  The inclusion may also fail if $p_1 > p_2$,
  for example
  $
    1 / sqrt(x) chi_((0, 1)) in cal(L)^1([0, 1]) without cal(L)^2([0, 1]).
  $
  However, on $ZZ^+$ with the counting measure, we
  actually have $ell^(p_1)(ZZ) subset.eq ell^(p_2)(ZZ)$
  for $p_1 <= p_2$.
]

#theorem([Variational characterization of $norm(dot.c)_p$])[
  Let $(X, cal(S), mu)$ be a measure space
  and $1 <= p < infinity$. For $f : X -> FF$ measurable,
  we have
  $
    norm(f)_p
    = sup_(norm(h)_(p') = 1) integral_X f h thin d mu.
  $
]

#proof[
  The direction $>=$ is immediate by H\u{f6}lder's
  inequality, so it suffices to find some $h$
  giving equality. For $p != 1$ (one can check the
  $p = 1$ case separately), consider
  $h = c overline(f) abs(f)^(p - 2)$, then
  $
    norm(h)_(p')
    = c (integral_X (abs(f)^(p - 1))^(p slash (p - 1)) thin d mu)^((p - 1) slash p)
    = norm(f)_p^(p - 1).
  $
  Taking $c = norm(f)_p^(1 - p)$, we get
  $norm(h)_(p') = 1$, and
  $
    integral f h thin d mu
    = norm(f)_p^(1 - p) integral_X abs(f)^p thin d mu
    = norm(f)_p. #qedhere
  $
]

#remark[
  The variational characterization fails for $p = infinity$ in general:
  If $X$ has a point of infinite mass, then
  all $h in cal(L)^1(X, d mu)$
  must vanish there
  (but it holds when $mu$ is $sigma$-finite).
]

#theorem("Minkowski's inequality")[
  Let $(X, cal(S), mu)$ be a measure space
  For $1 <= p <= infinity$ and
  $f, g : X -> FF$ measurable, we have
  $
    norm(f + g)_p
    <= norm(f)_p + norm(g)_p
  $
]

#proof[
  One can check the $p = 1, infinity$ case
  separately.
  For $1 < p < infinity$, we have
  $
    norm(f + g)_p
    &= sup_(norm(h)_(p') = 1) integral_X (f + g) h thin d mu \
    &<= sup_(norm(h)_(p') = 1) integral_X f h thin d mu
    + sup_(norm(h)_(p') = 1) integral_X g h thin d mu
    = norm(f)_p + norm(g)_p
  $
  by the variational characterization
  (and linearity of the integral).
]

#definition[
  Let $(X, cal(S), mu)$ be a measure space, and define
  (the vector space)
  $
    cal(Z)(X, d mu)
    := { f : X -> FF "measurable" : f = 0 "a.e."}.
  $
  Observe that $cal(Z)(X, d mu) subset.eq cal(L)^p (X, d mu)$
  is a subspace
  for all $0 < p <= infinity$, so we can define
  $
    L^p (X, d mu) = cal(L)^p (X, d mu) slash cal(Z)^p (X, d mu).
  $
]

#theorem[
  Let $(X, cal(S), mu)$ be a measure space.
  Then $L^p (X, d mu)$ is a normed vector
  space (with norm $norm(dot.c)_p$) for all
  $1 <= p <= infinity$.
]

== Completeness and Convergence

#definition[
  A metric space $(X, d)$ is _complete_
  if every Cauchy sequence in $X$ converges to a
  limit in $X$. A complete normed vector space
  is called a _Banach space_.
]

#example[
  The space $C[0, 1]$ with $norm(dot.c)_1$ is
  not complete: Consider
  $
    f_n (x) :=
    cases(
      0 quad & "if" 0 <= x <= 1 slash 2\,,
      n(x - 1 slash 2) quad & "if" 1 slash 2 <= x <= 1 slash 2 + 1 slash n\,,
      1 quad & "if" 1 slash 2 + 1 slash n <= x <= 1.
    )
  $
  Then $||f_n - f_m||_1 <= 1 slash n + 1 slash m$,
  so $\{f_n\}_(n = 1)^infinity$ is Cauchy,
  but $f_n -> chi_((1 slash 2, 1]) in.not C[0, 1]$.
]

#theorem[
  Let $(X, cal(S), mu)$ be a measure space. Then
  $L^p (X, d mu)$ is a Banach space for all $1 <= p <= infinity$.
]

#proof[
  Let $f_k in L^p (X, d mu)$ be a Cauchy sequence.

  Step 1. Observe that it suffices to find
  $f in L^p (X, d mu)$ with $||f - f_(k_n)||_p -> 0$
  as $n -> infinity$ for some
  subsequence $\{f_(k_n)\}_(n = 1)^infinity$, then
  we can bound
  $
    ||f - f_j||_p <= ||f - f_(k_n)||_p + ||f_j - f_(k_n)||_p,
  $
  so that $||f - f_j||_p -> 0$ as $j -> infinity$ as well.

  Step 2. By the Cauchy assumption, we can
  find a subsequence $f_(k_n)$ with $f_0 = 0$ and
  $
    ||f_(k_n) - f_(k_(n - 1))||_p
    < 2^(-n + 1), quad n >= 2
  $
  (choose $f_(k_n)$ such that $||f_(k_n) - f_j||_p < 2^(-n)$ for all $j > n$ and then induct).
  By Step 1, we may just replace $\{f_n\}_(n = 1)^infinity$ with the subsequence $\{f_(k_n)\}_(n = 1)^infinity$.

  Step 3. Consider $g_m (x) = sum_(n = 1)^m |f_n (x) - f_(n - 1) (x)|$.
  The $g_m >= 0$ are increasing, and
  $
    ||g_m||_p
    <= sum_(n = 1)^m ||f_n - f_(n - 1)||_p
    <= sum_(n = 1)^infinity ||f_n - f_(n - 1)||_p
    <= 2.
  $
  As $m -> infinity$, we have
  $g_m (x) -> g(x)$, and
  $||g||_p <= 2$ by the monotone convergence theorem.

  Step 4. Define $f(x) = sum_(n = 1)^infinity (f_n (x) - f_(n - 1)(x))$.
  Since $g in L^p (X, d mu)$,
  this series converges to a finite limit a.e., and
  $|f(x)| <= g(x)$, so $f in L^p (X, d mu)$.

  Step 5. Fix $epsilon > 0$, and find $N$ such that
  $||f_j - f_k||_p < epsilon$ for all $j, k >= N$.
  Then by Fatou's lemma,
  $
    ||f - f_k||_p^p
    = integral_X |f - f_k|^p thin d mu
    <= liminf_(j -> infinity) integral_X |f_j - f_k|^p thin d mu
    <= epsilon^p
  $
  for all $k >= N$ (note
  that $f_j = sum_(n = 1)^j (f_n - f_(n - 1)) -> f$ pointwise),
  so $||f - f_k||_p -> 0$.
]

#definition[
  Let $(X, cal(S), mu)$ be a measure space, and
  let $f_k : X -> FF$ measurable. We say that
  $f_k -> f$ _in measure_, if for every $epsilon > 0$,
  $
    mu({|f - f_k| >= epsilon})
    limits(stretch(->))_(k -> infinity) 0.
  $
]

#proposition[
  Let $(X, cal(S), mu)$ be a measure space and
  $f_k : X -> FF$ measurable. Suppose that
  $f_k -> f$ and $f_k -> g$ in measure.
  Then $f = g$ a.e.
]

#proof[
  If $0 < epsilon <= |f - g| <= |f - f_k| + |f_k - g|$,
  then $|f - f_k| >= epsilon slash 2$ or $|f_k - g| >= epsilon slash 2$, so
  $
    mu({|f - g| >= epsilon})
    <= mu({|f - f_k| >= epsilon slash 2})
    + mu({|g - f_k| >= epsilon slash 2})
    limits(stretch(->))_(k -> infinity) 0.
  $
  Then ${ |f - g| > 0 } = union.big_(n = 1)^infinity { |f - g| >= 1 slash n }$
  has measure zero, so $f = g$ a.e.
]

#lemma("Borel-Cantelli")[
  Let $(X, cal(S), mu)$ be a measure
  space, and let $A_j in cal(S)$ for $j >= 1$.
  If $sum_(j = 1)^infinity mu(A_j) < infinity$,
  then $mu(limsup_j A_j) = 0$,
  where $limsup_j A_j = inter.big_(n = 1)^infinity union.big_(j = n)^infinity A_j$.
]

#proof[
  Since $sum_(j = 1)^infinity mu(A_j)$, the tails
  $sum_(j = n)^infinity mu(A_j)$ converge to $0$
  as $n -> infinity$, so
  $
  mu(union.big_(j = n)^infinity A_j)
  <= sum_(j = n)^infinity mu(A_j)
  limits(stretch(->))_(n -> infinity)
  0.
  $
  Since $union.big_(j = n)^infinity A_j$ is
  decreasing,
  $mu(limsup_j A_j) = lim_(n -> infinity) mu(union.big_(j = n)^infinity A_j) = 0$
  by continuity from above, noting that
  $mu(union.big_(j = 1)^infinity A_j) <= sum_(j = 1)^infinity mu(A_j) < infinity$ by assumption.
]

#theorem[
  Let $(X, cal(S), mu)$ be a measure space, and
  $f_k : X -> FF$ measurable.
  + If $f_k -> f$ in $L^p$ (with $1 <= p <= infinity$),
    then $f_k -> f$ in measure.
  + If $f_k -> f$ in measure, then there is a
    subsequence $\{f_(n_k)\}_(k = 1)^infinity$ with
    $f_(n_k) -> f$ pointwise a.e.
  + If $f_k -> f$ pointwise a.e.
    and $mu(X) < infinity$, then $f_k -> f$ in measure.
]

#proof[
  (1) Check $p = infinity$ separately.
  For $p < infinity$, Markov's inequality gives
  for any $epsilon > 0$ that
  $
    mu({|f - f_k| >= epsilon})
    = mu({|f - f_k|^p >= epsilon^p})
    <= (||f - f_k||_p^p) / epsilon^p
    limits(stretch(->))_(k -> infinity) 0.
  $

  (2) Choose $k_j$ increasing such that
  $A_j = \{\|f_(k_j) - f\| >= 2^(-j)\}$
  satisfies $mu(A_j) < 2^(-j)$. Then by the
  Borel-Cantelli lemma,
  $mu(limsup_j A_j) = 0$. But $x in.not limsup_j A_j$
  means that $x$ lies only in finitely many
  $A_j$, so starting from some $N >= 1$, we have
  for all $k_j >= N$ that
  $\|f_(k_j)(x) - f(x)\| < 2^(-j)$, i.e.
  we have $f_(k_j)(x) -> f(x)$ for all $x in.not limsup_j A_j$,
  hence $f_(k_j) -> f$ pointwise a.e.

  (3) Fix $epsilon > 0$, and set
  $
    E_n = union.big_(k = n)^infinity {|f_k - f| >= epsilon}.
  $
  Observe that for any $x in inter.big_(n = 1)^infinity E_n$,
  the sequence $\{f_k (x)\}_(k = 1)^infinity$
  diverges, so
  $mu(inter.big_(n = 1)^infinity E_n) = 0$
  since $f_k -> f$ pointwise a.e. Now the $E_n$
  are decreasing and $mu(X) < infinity$, so
  $
    mu(E_n) limits(stretch(->))_(n -> infinity)
    mu(inter.big_(n = 1)^infinity E_n) = 0
  $
  by the continuity of measure from above.
  Since ${|f_n - f| >= epsilon} subset.eq E_n$,
  we get
  $
    mu({|f_n - f| >= epsilon})
    <= mu(E_n) limits(stretch(->))_(n -> infinity) 0.
    #qedhere
  $
]

== Duality

#definition[
  Let $V$ be a normed vector space.
  The _continuous dual_ of $V$ is
  $
    V' = { "bounded linear functionals" phi : V -> FF}.
  $
  For $phi in V'$, its _operator norm_ is
  $
    ||phi||_("op") = sup_(norm(f) = 1 \ f in V) |phi(f)|.
  $
]

#remark[
  For a linear map, boundedness (in operator norm)
  is equivalent to continuity.
]

#example[
  Let $(X, cal(S), mu)$ be a measure space and
  $1 <= p <= infinity$.
  + On $L^p (X, d mu)$, given any $g in L^(p')(X, d mu)$,
    $
      phi(f)
      = integral_X f g thin d mu, quad f in L^p(X, d mu)
    $
    defines a bounded linear functional
    (boundedness follows from H\u{f6}lder's inequality).
  + On $RR^d$, we can define
    $phi(a) = sum_(k = 1)^d a_k b_k$ for
    $b in RR^d$, this is bounded by Cauchy-Schwarz.
  ]

#proposition[
  If $V$ is a normed vector space,
  then $V'$ with $norm(dot.c)_("op")$ is a Banach space.
]

#proof[
  It is easy to check that $V'$ is a vector space
  (under the usual
  pointwise addition and scalar multiplication),
  and that $norm(dot.c)_("op")$
  defines a norm on $V'$.

  To check that $V'$ is complete, let
  $phi_k in V$ be a Cauchy sequence. Then for all
  $f in V$,
  $
    |phi_k (f) - phi_j (f)|
    <= ||phi_k - phi_j||_("op")""norm(f),
  $
  so $\{phi_k (f)\}_(k = 1)^infinity$ is also Cauchy.
  Thus by the completeness of
  $FF$ (either $RR$ or $CC$), we can define
  $
    phi(f) = lim_(k -> infinity) phi_k (f), quad f in V.
  $
  Then $phi$ is linear since linearity is preserved
  by limits, and $phi_k$ Cauchy implies that
  $||phi_k||_("op")$ is bounded in $k$, so for all
  $f in V$ with $||f|| = 1$,
  $
    |phi(f)|
    <= sup_k ||phi_k||_("op")""norm(f)
    <= sup_k ||phi_k||_("op").
  $
  Taking the supremum over all such $f$, we
  see that $||phi||_("op") <= sup_k ||phi_k||_("op") < infinity$. 
  Finally, fix $phi_k$ Cauchy implies that
  for any $epsilon > 0$, there exists $N >= 1$
  with $||phi_j - phi_k||_("op") < epsilon$
  for $j, k >= N$. Then for any
  $f in V$ with $||f||_("op") = 1$ and $k >= N$, we
  can bound
  $
    \|phi(f) - phi_k (f)\|
    = lim_(j -> infinity) \|phi_j (f) - phi_k (f)\|
    <= lim_(j -> infinity) ||phi_j - phi_k||_("op")
    <= epsilon.
  $
  Taking the supremum over
  such $f$ gives
  $||phi - phi_k||_("op") <= epsilon$
  for all $k >= N$, so $||phi - phi_k||_("op") -> 0$.
]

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
