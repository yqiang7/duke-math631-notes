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

#proof[
  TODO.
]

#theorem[
  Let $(X, cal(S))$ be a measurable space.
  The set $cal(M)_FF (cal(S))$ of all real (or complex)
  measures on $(X, cal(S))$ is a vector space with norm
  $
    ||nu|| = |nu|(X), quad nu in cal(M)_FF (S)
  $
  In particular, $||nu|| < infinity$ for every
  $nu in cal(M)_FF (cal(S))$.
]

#proof[
  TODO.
]

#theorem[
  Let $(X, cal(S))$ be a measurable space. Then
  $cal(M)_FF (cal(S))$ is a Banach space.
]

#remark[
  Note the following:
  + Convergence in the total variation norm
    $norm(dot.c)$ is very strong. We might intuitively
    think that
    $
      (epsilon) / (pi (x^2 + epsilon^2)) thin d lambda
    $
    approximates $delta_0$ as $epsilon -> 0$, but
    there is no convergence in $norm(dot.c)$.
  + We have $cal(M)_(CC) ([0, 1]) = (C[0, 1])'$
    as Banach spaces.
]

== Decomposition Theorems

#theorem("Hahn decomposition")[
  Let $nu$ be a real measure on $(X, cal(S))$. Then there
  exist disjoint sets $A, B in cal(S)$ with
  $A union B = X$ such that
  $
    nu(E) >= 0 "for all" E subset.eq A
    quad "and" quad
    nu(E) <= 0 "for all" E subset.eq B.
  $
]

#proof[
  TODO.
]

#definition[
  Two measures $nu, mu$ on $(X, cal(S))$ are _(mutually) singular_,
  written $nu perp mu$, if there exist
  disjoint $A, B in cal(S)$ with $A union B = X$ such that
  $
    nu(E) = 0 "for all" E subset.eq B
    quad "and" quad
    mu(E) = 0 "for all" E subset.eq A.
  $
]

#example[
  Consider the following:
  + For $nu = lambda|_([0, 1]), mu = lambda|_([2, 3])$,
    we can take $A = (-infinity, 3 slash 2), B = [3 slash 2, infinity)$,
    so $nu perp mu$.
  + For $nu = lambda$, $mu = sum_(k = 1)^infinity w_k delta_(x_k)$,
    we can take $A = RR without \{x_k\}_(k = 1)^infinity, B = \{x_k\}_(k = 1)^infinity$,
    so $nu perp mu$.
]

#theorem("Jordan decomposition")[
  Let $nu$ be a real measure on $(X, cal(S))$. Then
  there exist unique finite positive measures
  $nu^(plus.minus)$ such that $nu^+ perp nu^-$ and
  $
    nu = nu^+ - nu^-, quad |nu| = nu^+ + nu^-.
  $
]

#proof[
  Choose a Hahn decomposition $A, B$ for $nu$
  (with $nu(E) >= 0$ for $E subset.eq A$), and set
  $
    mu^+ (E) = mu(E inter A), quad
    mu^- (E) = -mu(E inter B).
  $
  Check that this works and the uniqueness
  as an exercise.
]

#definition[
  Let $mu$ be a positive measure on $(X, cal(S))$
  and $nu$ a complex measure on $(X, cal(S))$. We say that
  $nu$ is _absolutely continuous_ with respect to
  $mu$, written $nu << mu$, if
  $nu(A) = 0$ for every $A in cal(S)$ with
  $mu(A) = 0$.
]

#lemma[
  Let $nu$ be a complex measure on $(X, cal(S))$. Then
  $nu << |nu|$.
]

#proof[
  If $|nu|(A) = 0$, then $|nu(A)| = 0$ by the
  definition of total variation.
]

#lemma[
  Let $mu$ be positive measure on $(X, cal(S))$
  and $nu$ a complex measure. If $nu << mu$ and
  $nu perp mu$, then $nu = 0$.
]

#proof[
  Since $nu perp mu$, we can choose disjoint
  $A, B in cal(S)$ with $A union B = X$ such that
  $nu(E) = 0$ for $E subset.eq B$ and
  $mu(E) = 0$ for $E subset.eq A$.
  Then also $nu(E) = 0$ for $E subset.eq A$ since
  $nu << mu$, so $nu = 0$.
]

#theorem("Lebesgue decomposition")[
  Let $mu$ be a positive $sigma$-finite
  measure on $(X, cal(S))$
  and $nu$ a complex measure. Then there exist
  unique complex measures $nu_("ac"), nu_("s")$ such that
  $
    nu = nu_("ac") + nu_("s"), quad
    nu_("ac") << mu "and" nu_("s") perp mu.
  $
]

#proof[
  TODO.
]

#theorem("Radon-Nikodym")[
  Suppose $mu$ is a positive $sigma$-finite measure
  measure on $(X, cal(S))$ and $nu$ is a complex
  measure with $nu << mu$. Then there exists a unique
  $h in L^1 (X, d mu)$ such that
  $nu = h thin d mu$.
]

#proof[
  TODO.
]

#remark[
  We call the $h in cal(L)^1(X, d mu)$ with
  $nu = h thin d mu$ the _Radon-Nikodym derivative_
  of $nu$ with respect to $mu$, and denote it
  by $d nu slash d mu := h$. Note that
  for $mu = lambda$ and
  $
    nu((-infinity, x]) = integral_(-infinity)^x h thin d lambda,
  $
  then the ordinary derivative with respect
  to $x$ is exactly $h = d nu slash d lambda$.
]

#theorem[
  Let $nu$ be a complex measure on $(X, cal(S))$. Then
  $d nu = h thin d abs(nu)$
  for some function $h in cal(L)^1 (X, d abs(nu))$
  with $|h| = 1$ a.e (with respect to $abs(nu)$).
]

#proof[
  We know $nu << |nu|$ and
  $|nu|(X) = ||nu|| < infinity$, so by Radon-Nikodym
  there exists $h$ with
  $
    nu(E) = integral_E h thin d abs(nu), quad E in cal(S).
  $
  But then $integral_E 1 thin d abs(nu) = |nu|(E) = integral_E abs(h) thin d abs(nu)$
  for all $E in cal(S)$,
  so $abs(h) = 1$ a.e. (with respect to $abs(nu)$).
]

#remark[
  For a real measure $nu$, the above result gives
  the Jordan decomposition by taking
  the sets ${h = 1}$ and ${h = -1}$.
]

#remark[
  Combining the Lebesgue decomposition and
  Radon-Nikodym, given a $sigma$-finite measure
  $mu$ on $(X, cal(S))$ and a complex measure $nu$,
  we can write
  $
    nu = nu_("ac") + nu_("s") = h thin d mu + nu_("s"), quad
    h in cal(L)^1 (X, d mu) "and" nu_("s") perp mu.
  $
]

== Measures on $RR$
