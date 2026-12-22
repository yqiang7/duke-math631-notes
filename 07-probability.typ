#import "defs.typ": *

= Probability

== Random Variables

#definition[
  A _probability space_ is a measure space $(Omega, cal(F), PP)$
  with $PP(Omega) = 1$. We call $Omega$
  the _sample space_ and $E in cal(F)$ an _event_.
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
    <= integral_RR x thin d mu(X) <= EE[X]. #qedhere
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
    any $a > 0$ with $g(a) > 0$,
    $
      PP(X >= a) <= (EE[g(X)]) / (g(a)).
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
    = PP\(A_(alpha_1)\) thin dots.c thin PP\(A_(alpha_n)\).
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

#theorem("Independence and product measures")[
  Suppose $X, Y : Omega -> RR$ are random variables, and
  let $mu_(X, Y)$ be the law of $(X, Y)$, i.e. the pushforward
  of $PP$ under
  $
    (X, Y) : Omega --> (RR^2, cal(B)_2).
  $
  Then $X, Y$ are independent if and only if
  $mu_(X, Y) = mu_X times mu_Y$.
]

#proof[
  $(arrow.double.l)$ For any $A, B in cal(B)$, we can
  write
  $
    PP(X in A, Y in B)
    &= integral_(A times B) thin d mu_(X, Y)
    = integral_(A times B) thin d(mu_X times mu_Y) \
    &= integral_A integral_B thin d mu_Y thin d mu_X
    = integral_A PP(Y in B) thin d mu_X
    = PP(X in A) PP(Y in B)
  $
  by Tonelli's theorem, hence the $sigma$-algebras
  generated by $X$ and $Y$ are independent.

  $(=>)$ Independence gives
  $
    mu_(X, Y) (A times B) = mu_X (A) mu_Y (B)
  $
  for any $A, B in cal(B)$, so $mu_(X, Y) = mu_X times mu_Y$.
  Thus they agree on finite unions of rectangles,
  so they agree on all of $cal(B) times.o cal(B)$
  by the monotone class theorem as both are measures.
]

#proposition[
  Suppose $X_1, dots, X_n$ are independent
  random variables and $g_1, dots, g_n : RR -> RR$
  are Borel measurable. Then
  $g_1 (X_1), dots, g_n (X_n)$ are independent.
]

#proof[
  This follows from $cal(F)(g(X)) subset.eq cal(F)(X)$.
]

#proposition[
  If $X, Y$ are independent random variables, then $EE[X Y] = EE[X] EE[Y]$.
]

#proof[
  This follows from Fubini's theorem.
]

#proposition[
  If $X_1, dots, X_n$ are independent random variables,
  then
  $
    Var\(X_1 + dots.c + X_n\) = sum_(j = 1)^n Var\(X_j\).
  $
]

#proof[
  We can assume without loss of generality that
  $EE\[X_j\] = 0$ since variance is translation invariant.
  Then $EE\[X_i X_j\] = EE\[X_i\] EE\[X_j\] = 0$ for $i != j$,
  so
  $
    Var\(X_1 + dots.c + X_n\)
    = EE\[\(X_1 + dots.c + X_n\)^2\]
    = sum_(i, j = 1)^n EE\[X_i X_j\]
    = sum_(j = 1)^n EE\[X_j^2\]. #qedhere
  $
]

== Limit Theorems

#definition[
  We say that random variables $Y_n$ _converge to $Y$ in probability_
  if for all $epsilon > 0$,
  $
    PP(|Y - Y_n| >= epsilon)
    limits(stretch(->))_(n -> infinity) 0
  $
  (i.e. $Y_n -> Y$ in measure). We say that
  $Y_n$ _converge to $Y$ almost surely_ (a.s.)
  if for a.e. $omega in Omega$, we have
  $Y_n (omega) -> Y(omega)$ (i.e. $Y_n -> Y$
  pointwise a.e.). We sometimes write
  $
    Y_n limits(stretch(->))_(n -> infinity)^(PP) Y
    quad "and" quad
    Y_n limits(stretch(->))_(n -> infinity)^("a.s.") Y
  $
  to denote convergence in probability and convergence
  a.s., respectively.
]

#theorem("Weak law of large numbers")[
  Suppose $X_j$ are independent
  random variables with
  $EE\[X_j\] = mu$ and $Var\(X_j\) = sigma^2 < infinity$
  for all $j >= 1$. Then
  $
    (X_1 + dots.c + X_n) / n
    limits(stretch(->))_(n -> infinity)^PP mu.
  $
]

#proof[
  By linearity, we may assume without loss of
  generality that $mu = 0$. By independence,
  $
    Var((X_1 + dots.c + X_n) / n)
    = 1 / (n^2) Var(X_1 + dots.c + X_n)
    = (n sigma^2) / (n^2) = sigma^2 / n.
  $
  Set $Y_n = (X_1 + dots.c + X_n) slash n$,
  then by Chebyshev's inequality, for any $epsilon > 0$,
  $
    PP(abs(Y_n) >= epsilon)
    <= (Var(Y_n)) / (epsilon^2)
    = (sigma^2) / (n epsilon^2)
    limits(stretch(->))_(n -> infinity) 0. #qedhere
  $
]

#lemma("Borel-Cantelli")[
  Let $(X, cal(F), PP)$ be a probability space.
  + If $A_n in cal(F)$ and $sum_(k = 1)^infinity PP(A_k) < infinity$, then
    $PP(limsup_k A_k) = 0$.
  + If $A_n in cal(F)$ are independent and
    $sum_(k = 1)^infinity PP(A_k) = infinity$, then
    $PP(limsup_k A_k) = 1$.
]

#proof[
  (1) We have already seen this in the context of measure
  spaces.

  (2) Write $union.big_(k = n)^infinity = Omega without inter.big_(k = n)^infinity A_k^c$.
  Consider
  $
    bold(1)_(inter.big_(k = n)^m A_k^c)
    = product_(k = n)^m (1 - bold(1)_(A_k))
    = sum_(S subset.eq {n, dots, m}) (-1)^(|S|) product_(alpha in S) bold(1)_(A_alpha)
    = sum_(S subset.eq {n, dots, m}) (-1)^(|S|) bold(1)_(inter.big_(alpha in S) A_(alpha)).
  $
  Taking expectations of the above equality, we get
  $
    PP(inter.big_(k = n)^m A_k^c)
    &= sum_(S subset.eq {n, dots, m}) (-1)^(|S|)
    PP(inter.big_(alpha in S) A_(alpha))
    = sum_(S subset.eq {n, dots, m}) (-1)^(|S|)
    product_(alpha in S) PP(A_alpha) \
    &= product_(k = n)^m (1 - PP(A_k))
    <= exp(-sum_(k = n)^m PP(A_k))
    limits(stretch(->))_(m -> infinity) 0,
  $
  where we used independence for
  $PP(inter.big(alpha in S) A_k) = product_(alpha in S) PP(A_alpha)$.
  Thus $PP(inter.big_(k = n)^m A_k^c) = 0$, so
  $PP(union.big_(k = n)^infinity A_k) = 1$
  for every $n$, so
  $PP(limsup_k A_k) = 1$ by continuity from above.
]

#theorem("Strong law of large numbers")[
  Suppose $X_j$ are independent random variables
  with $EE\[X_j\] = mu$ and $EE\[X_j^4\] <= M$
  for all $j >= 1$. Then
  $
    (X_1 + dots.c + X_n) / n
    limits(stretch(->))_(n -> infinity)^("a.s.") 0.
  $
]

#proof[
  By linearity, we may assume $mu = 0$. Set
  $Y_n = (X_1 + dots.c + X_n) slash n$.

  Step 1. We claim $EE\[\(X_1 + dots.c + X_n\)^4\] <= M n^2$,
  so that $EE\[Y_n^4\] <= M slash n^2$. Note that
  $
    (X_1 + dots.c + X_n)^4
    = sum_(i, j, k, ell = 1)^n X_i X_j X_k X_ell.
  $
  When we take expectations, the only terms
  that remain (by independence and $EE\[X_j\] = 0$) are
  $
    EE\[(X_1 + dots.c + X_n)^4\]
    = sum_(j = 1)^n EE\[X^4\] + sum_(i != j) EE\[X_i^2\] EE\[X_j^2\].
  $
  By the Cauchy-Schwarz inequality, we have
  $EE\[X_i^2\] <= EE\[X_i^4\]^(1 slash 2)$, and so
  $
    EE\[(X_1 + dots.c + X_n)^4\]
    <= n M + n(n - 1) M = n^2 M.
  $

  Step 2. Define
  $A_n = {|Y_n| >= n^(-1 slash 8)}$. By the
  generalized Chevbyshev inequality,
  $
    PP(A_n)
    <= (EE\[Y_n^4\]) / (\(n^(-1 slash 8)\)^4)
    <= (M n^(-2)) / (n^(-1 slash 2))
    = M n^(-3 slash 2).
  $
  Then $sum_(n = 1)^infinity PP(A_n) < infinity$,
  so by the Borel-Cantelli lemma, we have
  $PP(limsup_k A_k) = 0$. Now observe that if
  $Y_n (omega)$ does not converge to $0$
  for some $omega in Omega$, then there exists
  $epsilon > 0$ such that
  $|Y_(n_j)| >= epsilon$ for some $n_j -> infinity$.
  But then (since
  $epsilon >= n_j^(-1 slash 8)$ for all sufficiently
  large $j$), we see that
  $omega in PP(limsup_k A_k)$,
  so the probability of such $omega$ is $0$.
  Thus $Y_n -> 0$ a.s.
]

#definition[
  Suppose $X_n$ are independent random variables.
  Let $cal(F)_n$ be the $sigma$-algebra
  generated by $X_1, dots, X_n$ and
  $cal(G)_n$ the $sigma$-algebra generated by
  $X_(n + 1), dots$ (note that $cal(F)_n$ and
  $cal(G)_n$ are independent). The
  _tail $sigma$-algebra_ of the $X_n$ is the $sigma$-algebra
  $
    cal(T) := inter.big_(n = 1)^infinity cal(G)_n.
  $
  Also define $cal(F)^0 = union.big_(n = 1)^infinity cal(F_n)$
  and $cal(F) = sigma(cal(F)^0)$, which contains
  each $cal(F)_n$ and $cal(G)_n$.
]

#example[
  Let $X_1, dots, X_n$ be independent random variables.
  Then
  $
    A = { omega in Omega : (X_1 (omega) + dots.c + X_n (omega)) / n limits(stretch(->))_(n -> infinity) 0 }
    in cal(T),
  $
  as for any $m in ZZ^+$,
  we have
  $(X_1 + dots.c + X_n) slash n -> 0$
  if and only if
  $(X_(m + 1) + dots.c + X_n) slash n -> 0$.
]

#lemma[
  Let $(Omega, cal(F), PP)$ be a probability space
  and $cal(F)^0 subset.eq cal(F)$ an algebra with
  $sigma(F^0) = cal(F)$.
  Then for any
  $A in cal(F)$ and $epsilon > 0$,
  there exists $A_0 in cal(F)^0$ such that
  $
   PP(A triangle A_0) <= epsilon,
  $
  where $A triangle A_0 = (A without A_0) union (A_0 without A)$.
]

#proof[
  Observe first that $A without A_0 = A_0^c without A^c$,
  hence $A Delta A_0 = A^c Delta A_0^c$.

  Let $cal(S)$ be the collection of sets in $cal(F)$
  for which the claim holds for all $epsilon > 0$.
  Clearly $cal(F)^0 subset.eq cal(S)$, so it
  suffices to show that $cal(S)$ is a $sigma$-algebra.
  If $A in cal(S)$, then $A^c in cal(S)$
  just by $A Delta A_0 = A^c Delta A_0^c$
  (note that if $A_0 in cal(F)^0$, then
  $A_0^c in cal(F)^0$ since $cal(F)^0$ is an algebra).

  Now let $A_n in cal(S)$ and set
  $A = union.big_(n = 1)^infinity A_n$. By the
  continuity of measure, we can find $N >= 1$
  with
  $
    PP(A) - PP(union.big_(n = 1)^N A_n) < epsilon / 2.
  $
  Find $A_(n, 0) in cal(F)^0$ with
  $PP(A_n triangle A_(n, 0)) < epsilon slash 2^(n + 1)$,
  then $union.big_(n = 1)^N A_(n, 0)$ works for $A$, so
  $A in cal(S)$.
]

#theorem("Kolmogorov 0-1 law")[
  Let $X_n$ be independent random variables, and $cal(T)$ the tail
  $sigma$-algebra of the $X_n$.
  If $A in cal(T)$, then $PP(A) = 0$ or $1$.
]

#proof[
  Set $cal(F)_n = cal(F)(X_1, dots, X_n)$,
  $cal(G_n) = cal(F)(X_(n + 1), dots)$,
  and $cal(F)^0 = union.big_(n = 1)^infinity cal(F)_n$.
  Fix $epsilon > 0$.
  Since $cal(T) subset.eq sigma(cal(F)^0)$, by the lemma
  we can find $A_0 in cal(F)^0$ such that
  $PP(A triangle A_0) <= epsilon$.
  Then $A_0 in cal(F)_n$ for some $n$.
  But $A in cal(T) subset.eq cal(G)_n$, so
  $A_0$ and $A$ are independent, hence
  $
    PP(A inter A_0) = PP(A) PP(A_0).
  $
  Taking $epsilon -> 0$ in the above equation
  gives $PP(A) = PP(A)^2$, so
  $PP(A) = 0$ or $1$.
]

#example("Random walk")[
  Let $X_j$ be independent random variables
  with
  $
    X_j =
    cases(
      1 quad & "with probability" 1 slash 2\,,
      0 quad & "with probability" 1 slash 2.
    )
  $
  By the 0-1 law, we have $PP(limsup_n (X_1 + dots + X_n) = infinity) = 0$
  or $1$. Now note that
  $
    PP(X_1 + dots. + X_n "leaves" [-K, K] "for some" n)
    = 1
  $
  for all $K >= 1$. Indeed, split the times in
  $ZZ^+$ into blocks
  of size $2 K + 1$, then
  $
    PP(X_j = 1 "for all" j "in a given block") = 2^(-2K + 1).
  $
  This are independent over the infinitely many
  blocks, so by Borel-Cantelli,
  $
    PP(X_j = 1 "for all" j "in infinitely many blocks")
    = 1.
  $
  In particular, $X_j = 1$ for all $j$ in at least
  one block a.s., so $X_1 + dots.c + X_n$ leaves
  $[-K, K]$ a.s. Taking intersections over
  integer $K >= 1$, we see that $X_1 + dots.c + X_n$ is a.s. unbounded.
  But
  $
    A_+ = {limsup_n (X_1 + dots.c + X_n) = infinity}, quad
    A_- = {liminf_n (X_1 + dots.c + X_n) = -infinity}
  $
  satisfy $PP(A_+) = PP(A_-) = 0$ or $1$ by symmetry, with
  $PP(A_+ union A_-) = 1$ since $X_1 + dots.c + X_n$ is
  a.s. unbounded. This is
  only possible if $PP(A_+) = PP(A_-) = 1$.
]

== Conditional Expectation and Martingales

#proposition[
  Let $(Omega, cal(F), PP)$ be a probability
  space and $X in L^1(X, d mu)$. Assume
  $cal(G) subset.eq cal(F)$ is a $sigma$-algebra.
  Then there exists a unique (a.e.) $cal(G)$-measurable
  random variable $Y$ such that
  $
    integral_A Y thin d PP = integral_A X thin d PP,
    quad A in cal(G).
  $
  We call $EE[X | cal(G)] := Y$ the _conditional expectation_
  of $X$ given $cal(G)$.
]

#proof[
  The formula
  $
    nu(A) = integral_A X thin d PP, quad A in cal(G)
  $
  defines a real measure on $(Omega, cal(G))$,
  and it is clear that $nu << PP$. Thus the Radon-Nikodym
  theorem gives a unique (a.e.) $cal(G)$-measurable
  function $Y$ with $nu = Y thin d PP$.
]

#remark[
  If $X in L^2(Omega, d PP)$, then we can think of
  $EE[X | cal(G)]$ as the orthogonal projection
  of $X$ onto the closed subspace of $L^2(Omega, d PP)$ of
  $cal(G)$-measurable functions, since for
  any $A in cal(G)$,
  $
    chevron.l X - EE[X | cal(G)], bold(1)_A chevron.r
    = 0
    quad "if and only if" quad
    integral_A X thin d PP = integral_A EE[X | cal(G)] thin d PP.
  $
]

#proposition[
  Let $(Omega, cal(F), PP)$ be a probability space,
  with $X$ a random variable on $Omega$ and
  $cal(G) subset.eq cal(F)$ a $sigma$-algebra.
  + $EE[EE[X | cal(G)]] = EE[X]$.
  + $EE[- | cal(G)]$ is linear.
  + If $X$ is $cal(G)$-measurable, then $EE[X | cal(G)] = X$.
  + If $X$ is independent of $cal(G)$, then
    $EE[X | cal(G)] = EE[X]$.
  + (Tower property) If $cal(H) subset.eq cal(G)$
    is a $sigma$-algebra, then
    $EE[X | cal(H)] = EE[EE[X | cal(G)] | cal(H)]$.
  + If $Y$ is $cal(G)$-measurable,
    then $EE[Y X | cal(G)] = Y EE[X | cal(G)]$.
]

#proof[
  (1) Take $A = Omega in cal(G)$ in the definition of conditional
  expectation.

  (2) This follows from the definition and uniqueness
  of conditional expectation.

  (3) This will follow once we prove (6).

  (4) For any $A in cal(G)$, since $X$ and $bold(1)_A$
  are independent,
  $
    integral_A EE[X] thin d PP
    = PP(A) EE[X] = EE[bold(1)_A] EE[X]
    = EE[bold(1)_A X]
    = integral_A X thin d PP,
  $
  so $EE[X] = EE[X | cal(G)]$ by the uniqueness of
  conditional expectation.

  (5) For any $A in cal(H)$, using the definition of
  conditional expectation,
  $
    integral_A EE[EE[X | cal(G)] | cal(H)] thin d PP
    = integral_A EE[X | cal(G)] thin d PP
    = integral_A X thin d PP,
  $
  where the second equality is since $A in cal(H) subset.eq cal(G)$.
  Then apply uniqueness.

  (6) First assume
  $Y = sum_(j = 1)^n c_j bold(1)_(B_j) >= 0$
  is simple, with $B_j in cal(G)$. Then for any
  $A in cal(G)$,
  $
    integral_A Y EE[X | cal(G)] thin d PP
    = sum_(j = 1)^n c_j integral_(A inter B_j) EE[X | cal(G)] thin d PP
    = sum_(j = 1)^n c_j integral_(A inter B_j) X thin d PP
    = integral_A Y X thin d PP,
  $
  where the second equality is since $A inter B_j in cal(G)$.
  Now use the monotone convergence theorem and
  then take positive and negative parts to pass to
  general $cal(G)$-measurable $Y$.
]

#example[
  Let $S_n = X_1 + dots.c + X_n$,
  where the $X_i$ are independently
  and identically distributed random
  variables taking values
  in ${0, 1}$ with probability
  $1 slash 2$. What is
  $EE[X_1 | S_n]$?
  Note that by symmetry,
  $EE[X_j | S_n]$ is independent of
  $j$, hence
  $
    S_n = EE[S_n | S_n]
    = sum_(j = 1)^n EE[X_j | S_n]
    = n EE[X_1 | S_n].
  $
  Thus we see that
  $EE[X_1 | S_n] = S_n slash n$.
]

#definition[
  Let $(Omega, cal(F), PP)$ be a
  probability space. Let
  $cal(F)_1 subset.eq cal(F)_2 subset.eq dots.c$
  be a filtration of $sigma$-algebras
  on $Omega$, with each $cal(F)_n$
  lying in $cal(F)$.
  A sequence $\{M_n\}_(n = 1)^infinity$
  of integrable random variables
  on $(Omega, cal(F))$ is a
  _martingale_ (with respect to
  $\{cal(F)_n\}_(n = 1)^infinity$)
  if $M_n$ is $cal(F)_n$-measurable
  and
  $
    EE[M_k | cal(F)_n] = M_n, quad k > n.
  $
]

#remark[
  It is sufficient in the
  definition of a martingale to
  just require $EE[M_(n + 1) | cal(F)_n] = M_n$
  for all $n >= 1$, this implies
  the more general condition
  by induction and the tower property.
]

#example[
  Let $X_j$ be independent, each taking values $plus.minus 1$
  with probability $1 slash 2$. Set
  $M_n = X_1 + dots.c + X_n$ and
  $cal(F)_n = cal(F)(X_1, dots, X_n)$. Then
  $
    EE[M_(n + 1) | cal(F)_n]
    = EE[M_n | cal(F)_n] + EE[X_(n + 1) | cal(F)_n]
    = M_n + EE[X_(n + 1)] = M_n,
  $
  since $M_n$ is $cal(F)_n$-measurable and
  $X_(n + 1)$ is independent with $cal(F)_(n)$.
  Thus $M_n$ is a martingale.
]

#example[
  Let $X_j$ be independent with $EE\[X_j\] = 0$,
  and suppose in addition that $EE\[X_j^2\] = sigma_j^2 < infinity$.
  Then $M_n = S_n^2 - sum_(j = 1)^n sigma_j^2$
  is a martingale with respect to $cal(F)_n = cal(F)(X_1, dots, X_n)$:
  $
    EE[M_(n + 1) | cal(F)_n]
    &= S_n^2 - sum_(j = 1)^(n + 1) sigma_j^2 + EE[2 X_(n + 1) S_n + X_(n + 1)^2 | cal(F)_n] \
    &= M_n - sigma_(n + 1)^2 + 2 S_n EE[X_(n + 1) | cal(F)_n] + EE[X_(n + 1)^2 | cal(F)_n] \
    &= M_n - sigma_(n + 1)^2 + 0 + sigma_(n + 1)^2 = M_n.
  $
]

#example[
  Let $X_j$ be independent with $EE\[X_j\] = 0$, and
  $cal(F)_n = cal(F)(X_1, dots, X_n)$.
  Suppose $B_n$ is an integrable random variable
  which is $cal(F)_(n - 1)$-measurable. Then
  $
    M_n = sum_(j = 1)^n B_j X_j
  $
  is a martingale. One can think of $B_n$
  as a "bet" for the $n$th round
  based on the outcomes of the previous rounds.
  Taking $B_n = 2^n$ if $X_1 = dots.c = X_(n - 1) = -1$
  and $B_n = 0$ if any of $X_1, dots, X_(n - 1)$
  were equal to $1$ gives the _martingale betting strategy_.
]

#definition[
  Let $\{cal(F)_n\}_(n = 1)^infinity$ be a filtration
  of $sigma$-algebras on a probability space
  $(Omega, cal(F), PP)$. A _stopping time_
  with respect to $\{cal(F)_n\}_(n = 1)^infinity$
  is a random variable $T$ taking values in $ZZ^+ union {infinity}$
  such that ${ T <= n } in cal(F)_n$
  for each $n >= 1$.
]

#example[
  We have the following:
  + $T = n$ for some constant $n in ZZ^+$
    is a stopping time.
  + If $M_n$ is a martingale and $V subset.eq RR$
    is a Borel set, then
    $
      T = min{ j in ZZ^+ : M_j in V }
    $
    is a stopping time.
  + If $T_1, T_2$ are stopping times, then
    $T_1 and T_2 := min(T_1, T_2)$ and
    $T_1 or T_2 := max(T_1, T_2)$ are also
    stopping times.
]

#proposition("Optional stopping theorem")[
  Let $\{cal(F)_n\}_(n = 1)^infinity$ be a filtration
  of $sigma$-algebras on a probability space
  $(Omega, cal(F), PP)$. If $M_n$
  is a martingale and $T$ is a stopping time
  with respect to $\{cal(F)_n\}_(n = 1)^infinity$,
  then $Y_n = M_(n and T)$ is also a martingale.
  In particular, $EE\[Y_n\] = EE\[Y_1\] = EE\[M_1\]$.
]

#proof[
  We can write
  $
    Y_n = M_n bold(1)_({T >= n}) + sum_(j = 1)^(n - 1) M_j  bold(1)_({T = j}).
  $
  Now $bold(1)_({T >= n + 1})$ is
  $cal(F)_n$-measurable since
  ${T <= n} in cal(F)_n$, so
  $
    EE[Y_(n + 1) | cal(F)_n]
    &= EE[M_(n + 1) bold(1)_({T >= n + 1}) | cal(F)_n] + sum_(j = 1)^n M_j bold(1)_({T = j}) \
    &= bold(1)_({T >= n + 1}) M_n + sum_(j = 1)^n M_j bold(1)_({T = j})
    = Y_n,
  $
  noting that $bold(1)_({T >= n + 1}) M_n + M_n bold(1)_({T = n}) = M_n bold(1)_({T >= n})$.

  The final part follows from taking expectations
  in $EE[Y_n | cal(F)_1] = Y_1 = M_(1 and T) = M_1$.
]

#example[
  Let $X_j$ be independent, each taking values
  $plus.minus 1$ with probability $1 slash 2$, and
  consider $M_n = X_1 + dots.c + X_n + 1$.
  Define
  $
    T = min{ n in ZZ^+ : M_n = 0 "or" M_n = N}.
  $
  Note that $T$ is finite a.s., and
  $M_(n and T)$ is a martingale with
  $M_(n and T) -> M_T$ a.s. as $n -> infinity$. Then
  $
    1 = EE[M_0] = EE[M_T]
    = N dot.c PP(M_T = N) + 0 dot.c PP(M_T = 0),
  $
  so we see that $PP(M_T = N) = 1 slash N$.
]
