#import "defs.typ": *

= Probability

== Random Variables

#definition[
  A _probability space_ is a measure space $(Omega, cal(F), PP)$
  with $PP(Omega) = 1$. We call $Omega$
  the _sample space_ and $E in cal(F)$ an event.
  A _random variable_ is a measurable function
  $X: Omega -> RR$.
]

#example[
  If $E in cal(F)$ is an event, then
  $bold(1)_E := chi_E$ is the _indicator random variable_
  of $E$.
]

#proposition[
  Let $X$ be a set and $(Y, cal(T))$ a measurable
  space. For a function $f : X -> Y$,
  $
    f^(-1)(cal(T))
    = { f^(-1)(E) : E in cal(T)}
  $
  defines a $sigma$-algebra on $X$, called the
  _pullback_ of $cal(T)$ along $f$.
  If $(X, cal(S))$ is a measurable space
  and $f$ is measurable, then
  $f^(-1)(cal(T)) subset.eq cal(S)$.
]

#proof[
  Inverse image commutes with (arbitrary) union and
  complement.
]

#example[
  A coin toss can be modeled as the random variable
  $
    X : Omega &--> RR \
    omega &mapsto.long omega
  $
  on the probability space $Omega = {0, 1}$ with
  $cal(F) = 2^Omega$ and the uniform probability measure.
  For $n$ tosses,
  we can consider the space $Omega^n$ with
  $sigma$-algebra
  $2^(Omega^n)$, and the $k$th coin toss
  can be viewed as the
  random variable $X compose pi_k$, where $pi_k : Omega^n -> Omega$ is the
  $k$th projection. Similarly, we can consider infinitely
  many coin tosses
  using $Omega_infinity = Omega^NN$, with projections
  $
    pi_(<= n) : Omega_infinity --> Omega^n
  $
  onto the first $n$ factors. Then we can
  view each $Omega^n$ as included in $Omega_infinity$
  via $Omega_n := pi_(<= n)^(-1)(Omega_n) subset.eq Omega_infinity$
  with the pullback $sigma$-algebra
  $cal(F)_n := pi_(<= n)^(-1)\(2^(Omega^n)\)$.
]

#proposition[
  Let $Omega$ be a set
  and $cal(F)_1 subset.eq cal(F)_2 subset.eq dots.c$
  an increasing sequence of $sigma$-algebras
  (a _filtration_ of $sigma$-algebras) on $Omega$.
  Then $cal(F)^0 = union.big_(n = 1)^infinity cal(F)_n$
  is an algebra on $Omega$.
]

#proof[
  First, $emptyset in cal(F_1) subset.eq cal(F)^0$.
  If $E in cal(F)^0$, then there exists some $n$ with
  $E in cal(F)_n$, so
  $E in cal(F)_n subset.eq cal(F)^0$.
  Similarly, if $E, D in cal(F)^0$, then
  $E, D in cal(F)_n$ for some common $n$ (take the
  larger of the two for $E, D$ individually),
  then $E union D subset.eq cal(F)_n subset.eq cal(F)^0$.
  So $cal(F)^0$ is an algebra.
]

#example[
  The algebra $cal(F)^0 = union.big_(n = 1)^infinity cal(F_n)$
  is not in general a $sigma$-algebra.
  Consider the space $Omega_infinity$ from above
  with $cal(F)_n = pi_(<= n)^(-1)\(2^(Omega^n)\)$.
  Let $E_k = pi_(<= k)^(-1)({(1, dots, 1)}) in cal(F)_k subset.eq cal(F)^0$, and
  $
    E := inter.big_(k = 1)^infinity E_k
    = {(1, 1, dots)}.
  $
  Then $E in.not cal(F)_n$ for any $n$
  (any set $F in cal(F)_n$ has infinite cardinality),
  so $E in.not cal(F)^0$.
]

#proposition[
  Let $(X, cal(S), mu)$ be a measure space, $(Y, cal(T))$ a
  measurable space, and
  $f : X -> Y$ measurable. Then
  $
    (f_* mu)(E) = mu(f^(-1)(E)), quad E in cal(T)
  $
  defines a measure $f_* mu$ on $(Y, cal(T))$,
  called the _pushforward_ of $mu$ by $f$.
]

#definition[
  Let $X : Omega -> RR$ be a random variable.
  The $sigma$-algebra _generated_ by $X$ is
  $
    cal(F)(X) := X^(-1)(cal(B)),
  $
  where $cal(B)$ is the Borel $sigma$-algebra on $RR$.
  The _law_ of $X$ is the pushforward measure
  $mu_X := X_* PP$ on $(RR, cal(B))$,
  and the _distribution_ of $X$ is
  $F_X (x) = mu_X ((-infinity, x])$, defined for
  $x in RR$.
]

#example[
  Let $mu$ be any probability measure on
  $(RR, cal(B))$. Then
  $
    X : RR &--> RR \
    x &mapsto.long x
  $
  is a random variable on $(RR, cal(B))$
  with law $mu_X = mu$.
]

#definition[
  The _expectation_ of a random variable $X >= 0$
  on $(Omega, cal(F), PP)$ is
  $
    EE[X] = integral_Omega X thin d PP.
  $
  If $X in L^1(Omega, d PP)$, then its _expectation_
  $EE[X]$ can be defined by the same formula.
]

#proposition[
  Let $X$ be a random variable with law $mu_X$. Then
  $
    EE[X] = integral_RR x thin d mu_X (x).
  $
]

#proof[
  Assume for simplicity that $X >= 0$. Define
  $
    A_(k, n) = { omega in Omega : (k - 1) / n <= X(omega) < k / n}.
  $
  Then $X - 1 slash n <= sum_(k = 1)^infinity ((k - 1) slash n) bold(1)_(A_(k, n)) <= X$, so
  $
    EE[X] - 1 / n
    <=
    sum_(k = 1)^infinity (k - 1) / n PP(A_(k, n))
    <= EE[X].
  $
  Since $PP(A_(k, n)) = mu_X ([(k - 1) slash n, k slash n))$,
  taking $n -> infinity$ gives
  (by monotone convergence)
  $
    EE[X]
    <= integral_RR x thin d mu(X) <= E[X]. #qedhere
  $
]

#corollary[
  If $X$ is a random variable and
  $g : RR -> RR$ is Borel measurable, then
  $
    EE[g(X)] = integral_RR g thin d mu_X.
  $
]

#definition[
  The _variance_ of a random variable $X$ is
  $
    Var(X) = EE[(X - EE[X])^2] = EE[X^2] - EE[X]^2.
  $
]

#theorem[
  Let $X$ be a random variable.
  + (Chebyshev's inequality) For any $a > 0$,
    $
      PP(|X - EE[X]| >= a) <= (Var(X)) / (a^2).
    $
  + (Generalized Chebyshev inequality) If $X >= 0$
    and $g : [0, infinity) -> [0, infinity)$
    is increasing and Borel measurable, then for
    any $a > 0$ with $f(a) > 0$,
    $
      PP(X >= a) <= (EE[g(X)]) / (f(a)).
    $
]

== Independence

#definition[
  Let $(Omega, cal(F), PP)$ be a probability space.
  Two events $A, B in cal(F)$ are
  _independent_ if
  $
    PP(A inter B) = PP(A) PP(B).
  $
  A family of events $\{A_(alpha)\}_(alpha in J)$
  is _independent_ if for all $alpha_1, dots, alpha_n in J$,
  $
    PP(inter.big_(j = 1)^n A_(alpha_j))
    = PP\(A_(alpha_1)\) dots.c PP\(A_(alpha_n)\).
  $
]

#remark[
  Pairwise independence is strictly
  weaker than the above notion of independence
  for a family of events.
]

#definition[
  Let $(Omega, cal(F), PP)$ be a probability space.
  A family of $sigma$-algebras $\{cal(F)_(alpha)\}_(alpha in J)$
  on $Omega$
  with $cal(F)_alpha subset.eq cal(F)$ is
  _independent_ if for all $alpha_1, dots, alpha_n in J$
  and $A_(alpha_j) in cal(F)_(alpha_j)$,
  the family $\{A_(alpha_1), dots, A_(alpha_n)\}$
  of events are independent.
  Random variables $\{X_(alpha)\}_(alpha in J)$
  on $(Omega, cal(F), PP)$
  are _independent_ if
  the family $\{cal(F)(X_alpha)\}_(alpha in J)$
  of $sigma$-algebras is independent.
]

== Limit Theorems

== Conditional Expectation and Martingales
