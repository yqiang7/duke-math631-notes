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
  It just remains to show countable additivity.
  Let $A_k in cal(S)$ disjoint. Fix any
  $m >= 1$, and for each $k <= m$, consider
  $E_1^((k)), dots, E_(n_k)^(k) subset.eq A_k$
  disjoint. Then by the
  definition of $|nu|$,
  $
    sum_(k = 1)^m sum_(j = 1)^(n_k) \|nu\(E_j^((k))\)\|
    <= abs(nu)(union.big_(k = 1)^infinity A_k).
  $
  Taking the supremum over all
  choices of $E_j^((k))$, we
  get $sum_(k = 1)^m abs(nu)(A_k) <= abs(nu)(union.big_(k = 1)^infinity A_k)$,
  and since the above holds for all
  $m >= 1$, we get
  $sum_(k = 1)^infinity |nu|(A_k) <= abs(nu)(union.big_(k = 1)^infinity A_k)$.

  For the reverse inequality,
  take any
  $E_1, dots, E_n subset.eq union.big_(k = 1)^infinity A_k$
  disjoint. Then
  $
    sum_(j = 1)^n \|nu(E_j)\|
    = sum_(j = 1)^n abs(nu(union.big_(k = 1)^infinity (E_j inter A_k)))
    = sum_(j = 1)^n abs(sum_(k = 1)^infinity nu(E_j inter A_k))
  $
  by the countable additivity of
  $nu$ (since $E_1, dots, E_n$
  are disjoint and the $A_k$ are disjoint), so
  $
    sum_(j = 1)^n abs(nu(E_j)) <= sum_(k = 1)^infinity sum_(j = 1)^n abs(nu(E_j inter A_k)) <= sum_(k = 1)^infinity abs(nu)(A_k).
  $
  Taking $n -> infinity$
  gives $sum_(j = 1)^infinity abs(nu(E_j)) <= sum_(k = 1)^infinity abs(nu)(A_k)$.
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
  We check that $norm(nu) < infinity$
  for any $nu in cal(M)_(FF)(cal(S))$,
  leaving the rest as an exercise.
  Suppose first that $FF = RR$,
  and suppose otherwise that
  $abs(nu)(X) = infinity$.

  We first claim that if
  $abs(nu)(F) = infinity$ for
  $F in cal(S)$, then for every
  $M > 1$, there exists
  $E subset.eq F$ such that
  $|nu(E)| >= M$. To see this,
  recall that
  for real measures,
  $
    |nu|(F)
    = sup_(E_1, E_2 subset.eq F \ "disjoint") (abs(nu(E_1)) + abs(nu(E_2))).
  $
  Thus we can find $E_1, E_2 subset.eq F$
  with $abs(nu(E_1)) + abs(nu(E_2)) >= 2 M$,
  so one of them is at least $M$.

  Now we will build
  $E_0 supset.eq E_1 supset.eq E_2 supset.eq dots.c$
  such that $abs(nu)(E_n) = infinity$
  and $abs(nu(E_n)) >= n$.
  Take $E_0 = X$, and define
  the rest inductively: Given
  $E_n$, we can find $A subset.eq E_n$ such
  that
  $
    abs(nu(A))
    >= n + 1 + abs(nu(E_n))
  $
  by the claim. Now
  $nu(E) = nu(A) + nu(E_n without A)$,
  so
  $
    abs(nu(E_n without A))
    >= abs(nu(A)) - abs(nu(E_n))
    >= n + 1.
  $
  Now $abs(nu)(A) + abs(nu)(E_n without A) = abs(nu)(E_n) = infinity$,
  so one of $A$ or $E_n without A$
  still has $abs(nu)$-infinite
  measure, so we can take
  $E_(n + 1)$ to be that one.
  But then
  $
    nu(union.big_(n = 1)^infinity E_n)
    = lim_(n -> infinity)
    nu(E_n) = infinity,
  $
  contradicting the
  assumption that $nu : S -> RR$.

  For the $FF = CC$ case,
  write $nu = re nu + im nu$
  and note that
  $norm(nu) <= norm(re nu) + norm(im nu)$.
]

#theorem[
  Let $(X, cal(S))$ be a measurable space. Then
  $cal(M)_FF (cal(S))$ is a Banach space.
]

#proof[
  It just remains to show completeness.

  Step 1. Let $\{nu_k\}_(k = 1)^infinity$
  be Cauchy in $norm(dot.c)$,
  so for every $epsilon > 0$,
  there exists $m >= 1$ such that
  if $k, j >= m$, then
  $||nu_k - nu_j|| < epsilon$.
  Then for every $E in cal(S)$,
  $
    |nu_k (E) - nu_j (E)|
    <= |nu_k - nu_j|(E)
    <= ||nu_k - nu_j|| < epsilon.
  $
  Thus $\{nu_k (E)\}_(k = 1)^infinity$
  is Cauchy in $RR$, so we can
  define $nu(E) = lim_(k -> infinity) nu_k (E)$.

  Step 2. We check that
  $nu$ is a measure. It suffices
  to check countable additivity.
  Fix any disjoint $E_n in cal(S)$.
  Note that finite additivity
  follows from the definition of $nu$,
  since each $nu_k$ is a measure.
  For countable additivity, take
  any $epsilon > 0$ and find
  $m >= 1$ such that
  $||nu_k - nu_j|| < epsilon$ for
  $k, j >= m$.
  Find $ell >= 1$ such that
  $sum_(j = n)^infinity |nu_m (E_j)| < epsilon$
  for all $n >= ell$.
  Then for all $k > m$,
  $
    sum_(j = n)^infinity |nu_k (E_j)|
    <= sum_(j = n)^infinity |nu_m (E_j)|
    + sum_(j = n)^infinity |nu_m - nu_k|(E_j)
    <= sum_(j = n)^infinity |nu_m (E_j)|
    + ||nu_m - nu_k||
    < 2 epsilon.
  $
  Then for all $n >= ell$, we can
  write
  $
    nu(union.big_(j = 1)^infinity E_j)
    - sum_(j = 1)^(n - 1) nu(E_j)
    = lim_(k -> infinity) (nu_k (union.big_(j = 1)^infinity E_j) - sum_(j = 1)^(n - 1) nu_k (E_j))
    = lim_(k -> infinity) sum_(j = n)^infinity nu_k (E_j) <= 2 epsilon
  $
  since $nu_k$ is a measure and
  the given bound holds for all
  $k > m$.
  Taking $n -> infinity$ and
  $epsilon -> 0$, we see that
  $nu(union.big_(j = 1)^infinity E_j) - sum_(j = 1)^infinity nu(E_j) <= 0$,
  and a similar argument shows the reverse
  inequality.

  Step 3. Finally, we check
  that $||nu - nu_k|| -> 0$.
  For any $E_1, dots, E_n in cal(S)$
  disjoint and $epsilon > 0$,
  $
    sum_(j = 1)^n |(nu - nu_k)(E_j)|
    = lim_(ell -> infinity) sum_(j = 1)^n |(nu_ell - nu_k)(E_j)|
    <= lim_(ell -> infinity) ||nu_ell - nu_k||
    < epsilon
  $
  if $k$ is sufficiently large,
  since $\{nu_k\}_(k = 1)^infinity$
  is Cauchy in $norm(dot.c)$.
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
  Step 1. Define
  $a = sup_(E in cal(S)) nu(E)$
  (note that $a <= norm(nu) < infinity$).
  If there exists $A in cal(S)$
  with $nu(A) = a$, then
  we are done, since
  taking $B = X without A$, we have:
  - if $E subset.eq A$ with
    $nu(E) < 0$, then
    $nu(A without E) = nu(A) - nu(E) > a$;
  - if $E subset.eq B$ with $nu(E) > 0$,
    then $nu(A union E) = nu(A) + nu(E) > a$,
  which both contradict the maximality
  of $a$. So it suffices to find
  such a set $A$.

  Step 2. Let $A_k$
  such that $nu(A_k) >= a - 2^(-k)$,
  and consider
  $U_(n, m) = union.big_(k = n)^m A_k$. Observe that
  $
    nu(U_(n, m) union A_(m + 1))
    &= nu(U) + nu(A_(m + 1))
    - nu(U inter A_(m + 1)) \
    &>= nu(U_(n, m))
    + a - 2^(-(m + 1)) - a
    >= nu(U_(n, m)) - 2^(-(m + 1)),
  $
  so $nu(U_(n, m)) >= a - sum_(k = n)^m 2^(-k) >= a - 2^(-(n - 1))$.
  These sets are increasing in $m$,
  so
  $
    nu(union.big_(k = n)^infinity A_k)
    = lim_(m -> infinity) nu(U_(n, m))
    >= a - 2^(-(n - 1))
  $
  by the continuity of measure
  from below.

  Step 3. Set
  $A = inter.big_(n = 1)^infinity union.big_(k = n)^infinity A_k$.
  The $union.big_(k = n)^infinity A_k$
  are decreasing, so by
  continuity from above,
  $
    nu(A) = lim_(n -> infinity) nu(union.big_(k = n)^infinity A_k)
    >= a. #qedhere
  $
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
  Let $mu$ be a positive
  measure on $(X, cal(S))$
  and $nu$ a complex measure. Then there exist
  unique complex measures $nu_("ac"), nu_("s")$ such that
  $
    nu = nu_("ac") + nu_("s"), quad
    nu_("ac") << mu "and" nu_("s") perp mu.
  $
]

#proof[
  Assume first that $nu$ is
  real, and define
  $
    b = sup{nu(B) : B in cal(S) "with" mu(B) = 0}.
  $
  We claim that there exists
  $B in cal(S)$ with $nu(B) = b$.
  Indeed, find $B_k$ such that
  $mu(B_k) = 0$ and $nu(B_k) = b - 1 slash k$,
  then for
  $B = union.big_(k = 1)^infinity B_k$,
  we have
  $nu(B) >= b - 1 slash k$
  for every $k$, so
  $nu(B) = b$,
  and $mu(B) = 0$ also by countable
  subaddtivity.

  Set $A = X without B$, and
  define $nu_("s")(E) = nu(E inter B)$
  and $nu_("ac")(E) = nu(E inter A)$.
  Clearly $nu_("s") perp mu$.
  Now suppose there exists
  $E in cal(S)$ with
  $mu(E) = 0$ but $nu_("ac")(E) > 0$.
  Then we have $mu(E inter A) = 0$
  by monotonicity, and so
  $mu((E inter A) union B) = 0$
  by subadditivity. But then
  $
    nu((E inter A) union B)
    = nu(B) + nu(E inter A)
    = b + nu(E inter A) > b,
  $
  contradicting the maximality
  of $b$. Thus
  $v_("ac") << mu$.

  Check the existence
  for the complex case as
  an exercise (split into
  real and imaginary parts).
  For uniqueness, suppose
  $nu = nu_("ac") + nu_("s") = tilde(nu)_("ac") + tilde(nu)_("s")$
  with the desired properties.
  Then
  $
    nu_("ac") - tilde(nu)_("ac")
    = tilde(nu)_("s") - nu_("s")
  $
  is both absolutely continuous
  and singular with
  respect to $mu$, so
  $nu_("ac") - tilde(nu)_("ac")
    = tilde(nu)_("s") - nu_("s") = 0$.
]

#theorem("Radon-Nikodym")[
  Suppose $mu$ is a positive $sigma$-finite measure
  measure on $(X, cal(S))$ and $nu$ is a complex
  measure with $nu << mu$. Then there exists a unique
  $h in L^1 (X, d mu)$ such that
  $nu = h thin d mu$.
]

#proof[
  First assume $mu$ is
  finite and $nu$ is a (finite)
  positive measure. Define a
  linear functional
  $
    phi : L^2(X, d(mu + nu))
    &--> RR \
    f &mapsto.long integral_X f thin d nu.
  $
  Clearly $phi$ is linear, and we
  have
  $
    |phi(f)|
    <= integral_X |f| thin d nu
    <= integral_X |f| thin d(mu + nu)
    &<= (integral_X |f|^2 thin d(mu + nu))^(1 slash 2)
    (integral_X 1 thin d(mu + nu))^(1 slash 2) \
    &= norm(f)_(L^2(X, d(mu + nu)))
    (mu(X) + nu(X))^(1 slash 2)
  $
  by the Cauchy-Schwarz inequality,
  so $phi$ is also bounded.

  Thus by the Riesz representation
  theorem, there exists
  $g in L^2 (X, d(mu + nu))$
  such that
  $
    integral_X f thin d nu
    = integral_X f g thin d(mu + nu), quad
    f in L^2 (X, d(mu + nu)),
  $
  and rearranging the above gives
  $
     integral_X f (1 - g) thin d nu
     = integral_X f g thin d mu,
     quad f in L^2 (X, d(mu + nu)).
  $
  Note that $0 <= g < 1$
  $mu$-a.e. (hence also $nu$-a.e. since
  $nu << mu$), since:
  - for $A = {x in X : g(x) >= 1}$, taking
    $f = chi_A$ gives
    $
      0 >= integral_A (1 - g) thin d nu
      = integral_A g thin d mu
      >= mu(A),
    $
    and so we see that $mu(A) = 0$;
  - if $B = {x in X : g(x) < 0}$ has
    $mu(B) > 0$,
    then taking $f = chi_B$ gives
    $
      nu(B) <= integral_B (1 - g) thin d nu
      = integral_B g thin d mu < 0,
    $
    contradicting the assumption
    that $nu$ is positive.
  Thus we may define
  $h = g slash (1 - g)$. Let
  $E in cal(S)$ be arbitrary, and
  set
  $
    F_k = {x in X : 1 / (1 - g(x)) <= k}, quad k in ZZ^+.
  $
  Note that $mu(X without union.big_(k = 1)^infinity F_k) = nu(X without union.big_(k = 1)^infinity F_k) = 0$
  since $g < 1$ $mu$-a.e and
  $nu$-a.e. Consider
  $
    f_k = 1 / (1 - g) chi_(E inter F_k)
    in L^2 (X, d(mu + nu)),
  $
  since $f_k$ is bounded
  $mu$-a.e. (hence also $nu$-a.e.
  since $nu << mu$). Now
  $
    nu(E inter F_k)
    = integral_(E inter F_k) (1 - g) / (1 - g) thin d nu
    = integral_(E inter F_k) g / (1 - g) thin d mu
    = integral_(E inter F_k) h thin d mu,
  $
  and taking $k -> infinity$,
  we get
  $nu(E) = integral_E h thin d mu$
  (since $mu(X without union.big_(k = 1)^infinity F_k) = nu(X without union.big_(k = 1)^infinity F_k) = 0$).
  Since $E in cal(S)$ was
  arbitrary, we see that
  $nu = h thin d mu$.

  Check the cases where $mu$
  is $sigma$-finite and $nu$ is
  complex as an exercise.
  For uniqueness,
  suppose that
  we have $nu = h thin d mu = tilde(h) thin d mu$
  for $h, tilde(h) in cal(L)^1 (X, d mu)$.
  Then
  $
    integral_E (h - tilde(h)) thin d mu
    = nu(E) - nu(E) = 0, quad E in cal(S),
  $
  hence $h = tilde(h)$ $mu$-a.e.,
  i.e. $h = tilde(h)$ as
  elements of $L^1 (X, d mu)$.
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

#remark[
  If $mu$ is a finite (positive) measure on
  $(RR, cal(B))$, then its _distribution function_
  $
    F_mu (x) = mu((-infinity, x]), quad x in RR
  $
  is a monotone increasing function. It is also
  right-continuous by continuity from above, since
  $
    (-infinity, x] = inter.big_(n = 1)^infinity (-infinity, x + 1 slash n]
  $
]

#theorem[
  Let $F : RR -> [0, infinity)$ be monotone
  increasing, bounded, and right-continuous with
  $lim_(x -> -infinity) F(x) = 0$. Then there is a
  unique finite (positive) measure $mu$
  on $(RR, cal(B))$, called the
  _Lebesgue-Stieltjes measure_ associated to $F$,
  such that $mu((c, d]) = F(d) - F(c)$ for
  $c <= d$.
]

#remark[
  Can we classify (finite, positive) measures $mu$ on $RR$?
  Let $F$ be the distribution function of $mu$. Since
  $F$ is monotone, it has countably
  many (jump) discontinuities, so we can extract a
  _pure point_ part of $mu$:
  $
    mu_("pp") = sum_(k = 1)^infinity w_k delta_(x_k),
  $
  where the $x_k$ are the discontinuities of $F$
  and $w_k = F(x_k) - lim_(x arrow.tr x_k) F(x)$.

  What remains is $mu_("c")$ with a continuous distribution
  function, which can be written as
  $
    mu_("c") = mu_("ac") + mu_("sc")
  $
  with $mu_("sc") perp lambda$ and $mu_("ac") = f thin d lambda << lambda$
  by the Lebesgue decomposition and
  Radon-Nikodym theorem. The piece
  $mu_("sc")$ is called the _singular continuous_ part
  of $mu$.
]

#theorem[
  Any finite positive measure $mu$ on $(RR, cal(B))$
  can be written as
  $
    mu =
    mu_("pp")
    + mu_("ac")
    + mu_("sc"),
  $
  where $mu_("pp") = sum_(k = 1)^infinity w_k delta_(x_k)$,
  $mu_("ac") = f thin d lambda$, and
  $mu_("sc") perp lambda$ with a continuous distribution
  function.
]

#example[
  Let $cal(C) subset.eq [0, 1]$ be the Cantor set,
  constructed iteratively by repeatedly
  removing the middle-thirds of each
  remaining interval, i.e.
  $cal(C) = inter.big_(n = 0)^infinity cal(C)_n$ where
  $
    cal(C)_0 = [0, 1], quad
    cal(C)_1 = [0, 1 slash 3] union [2 slash 3, 1], quad
    dots.
  $
  Observe that the $cal(C)_n$ are decreasing and
  $|cal(C)_(n + 1)| = (2 slash 3)|cal(C)_n|$, hence
  $
    |cal(C)|
    = lim_(n -> infinity) |cal(C)_n|
    = lim_(n -> infinity)(2 slash 3)^n|cal(C)_0|
    = 0
  $
  by continuity from above. We can also view $cal(C)$
  as the numbers in $[0, 1]$ which admit a base-3
  expansion using only the digits $0$ and $2$. Using
  this, we can define
  the _Cantor-Lebesgue_ function $Lambda : [0, 1] -> [0, 1]$
  by the following procedure:
  - If $x in cal(C)$, write $x$ in base-3 using 
    only $0$ and $2$, replace each $2$ with a $1$, and
    interpreting the result in base-2.
  - If $x in.not cal(C)$, truncate the base-3 expansion
    of $x$ after the first $1$, replace every $2$ before
    the first $1$ by a $1$, and interpreting the
    result in base-2.
  One can check that $Lambda$ is continuous, increasing,
  and onto $[0, 1]$. Thus we may extend
  $Lambda$ to an increasing continuous
  function $Lambda : RR -> [0, infinity)$ by
  setting $Lambda(x) = 0$ for $x < 0$ and
  $Lambda(x) = 1$ for $x > 1$, and there is a
  corresponding Lebesgue-Stieltjes measure $mu_(cal(C))$
  with distribution function $Lambda$. One
  can also check $Lambda' = 0$ $lambda$-a.e., so
  $mu_(cal(C))$ is singular continuous
  with respect to $lambda$.
]

#remark[
  The Cantor set can also be used to show the
  existence of a Lebesgue measurable set which
  is not Borel. Using the base-3 characterization
  of $cal(C)$ and a diagonalization argument, one
  can show that $\# cal(C) = \# RR$, and since
  $|cal(C)| = 0$, every subset of $cal(C)$ is Lebesgue
  measurable. But one can check there are only
  $\# RR$ many Borel sets, so there is
  some subset of $cal(C)$ which is not
  Borel.
]

#definition[
  Let $nu$ be a finite positive measure on
  $(RR, cal(B))$. Its _maximal function_ is
  $
    nu^*(t) = sup_(b > 0) (nu((t - b, t + b))) / (2 b),
    quad t in RR.
  $
]

#example[
  For $h in cal(L)^1 (RR)$, its Hardy-Littlewood
  maximal function is
  $h^* = (|h| thin d lambda)^*$.
]

#lemma("Maximal inequality for finite Borel measures")[
  Let $nu$ be a finite (positive) measure on
  $(RR, cal(B))$ and $c > 0$. Then
  $
    |{t in RR : nu^* (t) > c}| <= (3 nu(RR)) / c.
  $
]

#proof[
  The proof is essentially the same as for the
  Hardy-Littlewood maximal inequality, once one checks
  that finite Borel measures on $RR$ are
  _inner regular_ (i.e. sets can be approximated in
  measure by compact sets from the inside).
]

#proposition[
  Let $nu$ be a finite positive measure on
  $(RR, cal(B))$ and $F_nu$ its distribution function.
  If $nu perp lambda$, then
  $F_(nu) '(x) = 0$ $lambda$-a.e.
]

#proof[
  Since $nu perp lambda$, we can find a set $A in cal(B)$
  such that $lambda(A) = 0$ and $nu(RR without A) = 0$.
  Fix $epsilon > 0$ and find compact $K subset.eq A$
  such that $nu(A without K) < epsilon$. Next fix
  $alpha > 0$, and set
  $
    E_alpha = { t in.not A : limsup_(b -> 0) nu((t - b, t + b)) / (2 b) > alpha }.
  $
  It suffices to show that $|E_alpha| = 0$ for all
  $alpha > 0$. Suppose $t in RR without K$, and
  define $tilde(nu) = nu|_(RR without K)$. Then
  since $RR without K$ is open, the limit superior
  can be computed in $RR without K$, so
  $
    limsup_(b -> 0) nu((t - b, t + b)) / (2 b)
    <= tilde(nu)^* (t),
  $
  and by the maximal inequality, we have
  $
    |{t : tilde(nu)^* (t) > alpha}
    <= (3 tilde(nu)(RR)) / alpha < (3 epsilon) / alpha.
  $
  It follows that $|E_alpha| <= 3 epsilon slash alpha + |K|$,
  and taking $epsilon -> 0$ gives
  $|E_alpha| <= |K| = 0$ (since $K subset.eq A$).
]

#theorem[
  Let $F : RR -> [0, infinity)$ be monotone increasing,
  bounded, and right-continuous with
  $lim_(x -> -infinity) F(x) = 0$, and
  $mu$ the Lebesgue-Stieltjes measure corresponding
  to $F$. Then $mu$ splits
  into $mu_("pp"), mu_("ac"), mu_("sc")$ by:
  + let $\{x_k\}_(k = 1)^infinity$ be such that
    $w_k = F(x_k) - lim_(x arrow.tr x_k) F(x) > 0$, and
    set
    $mu_("pp") = sum_(k = 1)^infinity w_k delta_(x_k)$;
  + let $f(x) = F'(x)$, which exists $lambda$-a.e.,
    and set $mu_("ac") = f thin d lambda$;
  + set $mu_("sc") = mu - mu_("pp") - mu_("ac")$.
]

#corollary[
  Let $F : RR -> [0, infinity)$ be monotone increasing,
  bounded, and right-continuous with
  $lim_(x -> -infinity) F(x) = 0$. Then
  $F$ is differentiable $lambda$-a.e., and
  $
    F(b) - F(a) >= integral_a^b F'(x) thin d x, quad
    a <= b.
  $
]
