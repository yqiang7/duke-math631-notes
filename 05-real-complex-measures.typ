#import "defs.typ": *

= Real and Complex Measures

== Definition of Real and Complex Measures

#definition[
  Let $(X, cal(S))$ be a measurable space.
  We say that $nu : cal(S) -> RR$ (resp. $nu : cal(S) -> CC$)
  is a _real (resp. complex) measure_ on
  $(X, cal(S))$ if for all
  $E_n in cal(S)$ disjoint,
  $
    nu(union.big_(n = 1)^infinity E_n)
    = sum_(n = 1)^infinity nu(E_n).
  $
]

#remark[
  It follows from the definition that the
  sum $sum_(n = 1)^infinity nu(E_n)$ above must
  be absolutely convergent. Assume first that
  $nu$ is real. Then define
  $P$ to be the set of indices for which
  $nu(E_n) >= 0$, and $N$ to be the set of
  indices for which $nu(E_n) < 0$. Then
  $
    sum_(n = 1)^infinity |nu(E_n)|
    = sum_(n in P) nu(E_n) - sum_(n in N) nu(E_n)
    = nu(union.big_(n in P) E_n)
    - nu(union.big_(n in N) E_n).
  $
  This sum is well-defined and finite since $nu$
  takes values in $RR$. For the case where $nu$ is
  complex, one can write $nu = re nu + im nu$
  and apply the above case to $re nu$ and $im nu$,
  which are real.
]

#example[
  We have the following:
  + $nu = lambda|_([0, 1]) - lambda|_([2, 3])$
    defines a real measure on $RR$.
  + Given $x_k in RR$ and $w_k in CC$ with $sum_(k = 1)^infinity |w_k| < infinity$, setting
    $
      nu(E) = sum_(x_k in E) w_k
    $
    defines a complex measure on $RR$.
]

#proposition[
  Let $nu$ be a complex measure on a measurable
  space $(X, cal(S))$.
  + $nu(E without D) = nu(E) - nu(D)$ for $D, E in cal(S)$ with $D subset.eq E$;
  + $nu(D union E) = nu(D) + nu(E) - nu(D inter E)$ for $D, E in cal(S)$;
  + if $E_j in cal(S)$ are increasing, then
    $
      nu(E_j) limits(stretch(->))_(j -> infinity) nu(union.big_(j = 1)^infinity E_j);
    $
    #v(0.5em)
  + if $E_j in cal(S)$ are decreasing, then
    $
      nu(E_j) limits(stretch(->))_(j -> infinity) nu(inter.big_(j = 1)^infinity E_j).
    $
]

#proof[
  The proofs are essentially the same as for positive
  measures (i.e. measures in the old sense), noting that
  a complex measure
  is automatically finite for (4).
]

#proposition[
  Let $(X, cal(S), mu)$ be a measure space
  and $h in cal(L)^1(X, d mu)$. Then
  $
    nu(E) = integral_E h thin d mu, quad E in cal(S)
  $
  defines a complex measure (a real measure if
  $h : X -> RR$) on $X$, and we denote
  $h thin d mu := nu$.
]

#proof[
  Finitely additivity is just a property of the
  integral. For countable unions,
  let $E_j in cal(S)$ be disjoint, and
  write $F_n = union.big_(j = 1)^n E_j$ and
  $F = union.big_(j = 1)^infinity E_j$ . Then
  we have
  $
    sum_(j = 1)^n nu(E_j)
    = nu(F_n)
    = integral_(F_n) h thin d mu
    limits(stretch(->))_(n -> infinity)
    integral_F h thin d mu
    = nu(F)
  $
  by the dominated convergence theorem
  since $chi_(F_n) h = sum_(j = 1)^n chi_(E_j) h -> sum_(j = 1)^infinity chi_(E_j) h = chi_F h$
  pointwise and $|chi_(F_n) h| <= |h| in cal(L)^1 (X, d mu)$
  by the disjointness of the $E_j$.
]

== Total Variation

#definition[
  Let $nu$ be a complex measure on $(X, cal(S))$.
  The _total variation measure_ of $nu$ is
  $
    |nu|(E)
    = sup{sum_(j = 1)^n |nu(E_j)| : E_j in cal(S) "disjoint and" E_j subset.eq E}, quad E in cal(S).
  $
]

#remark[
  The following are some simple properties of $|nu|$:
  - $|nu|(emptyset) = 0$ and $|nu(E)| <= |nu|(E)$.
  - If $D subset.eq E$, then $|nu|(D) <= |nu|(E)$.
  - If $|nu|(E) = 0$, then $nu(A) = 0$ for all $A subset.eq E$.
]

#proposition[
  If $nu$ is a real measure on a measurable space
  $(X, cal(S))$, then
  $
    |nu|(E) = sup{|nu(A)| + |nu(B)| : A, B subset.eq E "disjoint"}, quad E in cal(S).
  $
]

#proof[
  Given any $E_1, dots, E_n in cal(S)$ disjoint
  with $E_j subset.eq E$, define
  $
    A = union.big_(nu(E_j) >= 0) E_j quad "and"
    quad B = union.big_(nu(E_j) < 0) E_j.
  $
  Then $|nu(A)| + |nu(B)| = sum_(j = 1)^n |nu(E_j)|$, so
  it is enough to just take two sets.
]

#example[
  Consider $X = {x_1, x_2, x_3}$ with $cal(S) = 2^X$ and
  $
    nu\(\{x_j\}\) = omega^j, quad omega = e^(2pi i slash 3).
  $
  Then we have $|nu|(X) = |1| + |omega| + |omega^2| = 3$,
  but no two disjoint subsets $A, B subset.eq X$ will
  achieve $|nu(A)| + |nu(B)| = 3$
  (observe that $|nu(E)| = 0$ or $1$ for any $E subset.eq X$).
]

#theorem[
  Let $(X, cal(S), mu)$ be a measure space. For
  $h in cal(L)^1 (X, d mu)$, let
  $nu = h thin d mu$. Then
  $
    |nu|(E) = integral_E abs(h) thin d mu, quad E in cal(S).
  $
]

#proof[
  Given any $E_k in cal(S)$ disjoint with
  $E_k subset.eq E$, we have
  $
    sum_(k = 1)^n |nu(E_k)|
    = sum_(k = 1)^n abs(integral_(E_k) h thin d mu)
    <= sum_(k = 1)^n integral_(E_k) abs(h) thin d mu
    = integral_(union.big_(k = 1)^n E_k) abs(h) thin d mu
    <= integral_E abs(h) thin d mu
  $
  by disjointness. Taking the supremum over such
  $E_k$, we get
  $|nu|(E) <= integral_E abs(h) thin d mu$.

  For the reverse inequality, fix $epsilon > 0$
  and choose a simple function
  $g = sum_(k = 1)^n c_k chi_(E_k)$
  with $E_k in cal(S)$ disjoint such that
  $integral_X abs(g - h) thin d mu < epsilon$. Then
  $
    |nu|(E)
    >= sum_(k = 1)^n |nu(E_k inter E)|
    = sum_(k = 1)^n abs(integral_(E_k inter E) h thin d mu).
  $
  Writing $g = h + (g - h)$, the triangle inequality gives
  $
    |nu|(E)
    &>= sum_(k = 1)^n abs(integral_(E_k inter E) g thin d mu)
    - sum_(k = 1)^n abs(integral_(E_k inter E) (g - h) thin d mu).
  $
  We can bound the first term by
  (using $|g| + |h - g| >= |h|$ by the triangle inequality)
  $
    sum_(k = 1)^n abs(integral_(E_k inter E) g thin d mu)
    = sum_(k = 1)^n |c_k|""mu(E_k inter E)
    = integral_E |g| thin d mu
    >= integral_E abs(h) thin d mu - epsilon
  $
  and the second term by (since the $E_k$ are disjoint)
  $
  sum_(k = 1)^n abs(integral_(E_k inter E) (g - h) thin d mu)
  <= sum_(k = 1)^n integral_(E_k inter E) |g - h| thin d mu
  <= integral_E |g - h| thin d mu < epsilon.
  $
  Combining gives
  $|nu|(E) >= integral_E |h| thin d mu - 2 epsilon$,
  so $|nu|(E) >= integral_E |h| thin d mu$
  as $epsilon > 0$ was arbitrary.
]

#theorem[
  If $nu$ is a complex measure on $(X, cal(S))$, then
  $|nu|$ is a (positive) measure.
]

// == Decomposition Theorems
//
// == Measures on $RR$
