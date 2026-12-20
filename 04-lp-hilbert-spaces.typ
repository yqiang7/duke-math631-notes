#import "defs.typ": *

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

#proposition("Young's inequality for products")[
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
  Then for $1 < p < infinity$, by Young's inequality
  for products,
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
    <= norm(f)_p + norm(g)_p.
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
  $
    cal(Z)(X, d mu)
    := { f : X -> FF "measurable" : f = 0 "a.e."}.
  $
  Observe that $cal(Z)(X, d mu) subset.eq cal(L)^p (X, d mu)$
  is a subspace
  for all $0 < p <= infinity$, so we can define
  $
    L^p (X, d mu) := cal(L)^p (X, d mu) slash cal(Z)^p (X, d mu).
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
  Check $p = infinity$ separately.
  For $p < infinity$,
  let $f_k in L^p (X, d mu)$ be a Cauchy sequence.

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
  $f_k -> f$ _in measure_ if for every $epsilon > 0$,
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
      = integral_X f g thin d mu, quad f in L^p (X, d mu)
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
    <= sup_k thin ||phi_k||_("op")""norm(f)
    <= sup_k thin ||phi_k||_("op").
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

#theorem[
  Let $(X, cal(S), mu)$ be a measure space
  and $1 < p <= infinity$. Any $h in L^(p')(X, d mu)$
  induces a linear functional
  $phi_h in (L^p (X, d mu))'$ by
  $
    phi_h (f) = integral f h thin d mu, quad f in L^p (X, d mu)
  $
  and $||phi_h||_("op") = ||h||_(p')$,
  i.e. $h mapsto phi_h$
  defines an isometric inclusion $L^(p')(X, d mu) arrow.hook (L^p (X, d mu))'$.
]

#proof[
  The map $phi_h$ is a bounded linear functional
  on $L^p (X, d mu)$ by properties of the
  integral and H\u{f6}lder's inequality, and
  $||phi_h||_("op") = ||h||_(p')$ is the
  variational characterization of $norm(dot.c)_(p')$.
]

#remark[
  In fact, this map is an
  isomorphism for $1 < p < infinity$ (and for
  $p = 1$ if $mu$ is $sigma$-finite).
]

#theorem[
  For $ell^p (ZZ^+)$, we have
  $(ell^(p) (ZZ^+))' = ell^(p')(ZZ^+)$ for
  $1 <= p < infinity$.
]

#proof[
  It suffices to show the map above is onto.
  Let $phi in (ell^p (ZZ^+))'$.
  Define $e_k in ell^p (ZZ^+)$ by $e_k (n) = delta_(n, k)$.
  Then any $f in ell^p (ZZ^+)$ can be written
  as $f = sum_(k = 1)^infinity a_k e_k$ for
  $a_k in FF$, and
  $
    phi(f) = sum_(k = 1)^infinity a_k phi(e_k)
  $
  since $phi$ is a bounded linear functional (hence
  continuous). So we can take $b_k = phi(e_k)$.
  For every $m >= 1$, by the variational characterization
  of $norm(dot.c)_(p')$,
  $
    (sum_(k = 1)^m |b_k|^(p'))^(1 slash p')
    = sup_(norm(a)_p = 1) abs(sum_(k = 1)^m a_k b_k)
    <= sup_(norm(a)_p = 1) ||phi||_("op")""||a||_p
    = ||phi||_("op"),
  $
  so taking $m -> infinity$ gives
  $||b||_(p') <= ||phi||_("op") < infinity$,
  so $b in ell^(p')(ZZ^+)$. Then clearly,
  $phi = phi_b$.
]

== Orthogonality in Hilbert Spaces

#remark[
  Recall that a norm on a vector space $V$ comes from an
  inner product if and only if it satisfies the
  _parallelogram identity_:
  $
    ||f + g||^2 + ||f - g||^2
    = 2 norm(f)^2 + 2 norm(g)^2, quad f, g in V.
  $
]

#definition[
  A _Hilbert space_ is a complete inner product space.
]

#example[
  If $(X, cal(S), mu)$ is any measure space,
  $L^2(X, d mu)$ is a Hilbert space with inner product
  given by
  $
    chevron.l f, g chevron.r = integral_X f overline(g) thin d mu, quad f, g in L^2(X, d mu).
  $
]

#definition[
  For a subset $U$ of a normed vector space $V$
  and $f in V$, define
  $
    dist(f, U)
    = inf_(g in U) norm(f - g).
  $
  We say that $U$ is _convex_ if
  for every $f_1, f_2 in U$ and $t in [0, 1]$,
  $
    t f_1 + (1 - t) f_2 in U.
  $
]

#theorem[
  Suppose $U$ is closed, convex subset of a Hilbert
  space $V$, and fix $f in V$. Then there exists a
  unique $g in U$ such that
  $dist(f, U) = norm(f - g)$.
]

#proof[
  For existence, let
  $g_k in U$ with $||f - g_k|| -> dist(f, U)$.
  The parallelogram identity gives
  $
    ||g_j - g_k||^2
    &= ||(f - g_k) - (f - g_j)||^2 \
    &= 2""||f - g_k||^2  + 2""||f - g_j||^2 - 4 norm(f - (g_k + g_j) / 2)^2 \
    &<= 2""||f - g_k||^2  + 2""||f - g_j||^2 - 4 dist(f, U)^2,
  $
  where $\(g_k + g_j\) slash 2 in U$ by convexity.
  Taking $k, j -> infinity$, we get
  $
    ||g_j - g_k||^2
    limits(stretch(->))_(k, j -> infinity)
    2 dist(f, U) + 2 dist(f, U) - 4 dist(f, U) = 0,
  $
  so $\{g_k\}_(k = 1)^infinity$ is Cauchy.
  Since $V$ is complete, we have $g_k -> g$, and
  $g in U$ since $U$ is closed. Then
  $
    ||f - g||
    <= ||f - g_k|| + ||g - g_k||
    limits(stretch(->))_(k -> infinity) dist(f, U) + 0,
  $
  so $||f - g|| = dist(f, U)$ (the reverse inequality
  $dist(f, U) <= ||f - g||$ is by definition).
  For uniqueness, suppose that
  $g$ and $tilde(g)$ are both minimizers,
  then by the parallelogram identity,
  $
    ||g - tilde(g)||^2
    &= 2""||f - g||^2 + 2""||f - tilde(g)||^2
    - 4 norm(f - (g + tilde(g)) / 2)^2 \
    &<= 2 dist(f, U) + 2 dist(f, U) - 4 dist(f, U)
    = 0,
  $
  where again $\(g + tilde(g)\) slash 2 in U$ since
  $U$ is convex.
]

#remark[
  The inner product space assumption is necessary
  (to use the parallelogram identity).
  Consider $V = C[0, 1]$ with the uniform norm (which
  is a Banach space), and set
  $
    U = { g in C[0, 1] : integral_0^1 g thin d x = 0 "and" g(1) = 0}.
  $
  Then $U$ is a closed subspace (hence also convex).
  Take $f(x) = 1 - x$. Note that
  $
    integral_0^1 f thin d x = 1 / 2,
  $
  so $||f - g|| >= 1 slash 2$ for all $g in U$ (and
  one can construct a sequence $g_k in U$ with
  $||f - g_k|| -> 1 slash 2$), but
  there is no $g in U$ with $||f - g|| = 1 slash 2$.
]

#definition[
  Let $U$ be a closed, convex subset of a
  Hilbert space $V$. The _orthogonal projection_
  of $f in V$ onto $U$ is
  $P_U f = g$, where $g in U$
  satisfies $||f - g|| = dist(f, U)$.
]

#remark[
  We have $P_U f = f$ if $f in U$ and
  $P_U compose P_U = P_U$.
]

#example[
  We have the following:
  + Consider $ell^2(ZZ^+)$ with the closed subspace $U$
    where the odd components are $0$. Then
    $
      P_U f = (0, f_2, 0, f_4, 0, f_6, dots)
    $
    and $dist(f, U) = (sum_(k = 1)^infinity \|f_(2k + 1)\|^2)^(1 slash 2)$.
    Note that $(f - P_U f) perp U$ and $P_U$ is linear.
  + Let $U = \{ x in ell^2(ZZ^+) : ||x||_2 <= 1 \} subset.eq ell^2(ZZ^+)$.
    Then $P_U f = f slash norm(f)_2$, since
    $
      ||f - g||_2 >= ||f||_2 - ||g||_2 >= ||f||_2 - 1
    $
    for all $g in U$, and
    $||f - (f slash norm(f)_2)||_2 = norm(f)_2 (1 - 1 slash norm(f)_2) = norm(f)_2 - 1$.
    Note that $f - P_U f$ is not
    always orthogonal to $U$ in this case, and
    $P_U$ is not linear.
]

#theorem[
  Let $U$ be a closed subspace in a Hilbert
  space $V$ and $f in V$. Then
  + $(f - P_U f) perp g$ for all $g in U$;
  + if $h in U$ with $(f - h) perp g$ for all $g in U$,
    then $P_U f = h$;
  + $P_U : V -> V$ is linear;
  + $||P_U f|| <= ||f||$ with equality if and only if $f in U$.
]

#proof[
  (1) Let $h = P_U f in U$, and take any $g in U$.
  Then for any $alpha in FF$,
  $
    ||f - h + alpha g||^2
    = norm(f - h)^2
    + overline(alpha) chevron.l f - h, g chevron.r
    + alpha chevron.l g, f - h chevron.r
    + abs(alpha)^2 norm(g)^2.
  $
  Choose $alpha = t e^(i theta)$ such that
  $overline(alpha) chevron.l f - h, g chevron.r + alpha chevron.l g, f - h chevron.r = -2 t\|chevron.l f - h, g chevron.r\|$.
  Then as $t -> 0$, if we had
  $chevron.l f - h, g chevron.r != 0$,
  then we can make the right-hand side of the above
  less than $||f - h||^2$, contradicting
  $h$ being the minimizer.

  (2) For any $g in U$, by the Pythagorean theorem,
  $
    ||f - h||^2 <= ||f - h||^2 + ||h - g||^2
    = ||f - g||^2
  $
  (since $h - g in U$). Thus $h = P_U f$ by the
  uniqueness of such a minimizer.

  (3) For $f_1, f_2 in V$, part (1) gives
  $chevron.l f_i - P_U f_i, g chevron.r = 0$ for
  all $g in U$, so
  $
    chevron.l f_1 + f_2 - P_U f_1 - P_U f_2, g chevron.r = 0, quad g in U.
  $
  Thus by part (2), $P_U (f_1 + f_2) = P_U f_1 + P_U f_2$.
  A similar argument shows $P_U (alpha f) = alpha P_U f$.

  (4) Write $f = P_U f + (f - P_U f)$. Then
  $P_U f perp (f - P_U f)$ by (1) since $P_U f in U$, so
  $
    ||f||^2 = ||P_U f||^2 + ||f - P_U f||^2
    >= ||P_u f||^2
  $
  by the Pythagorean theorem.
  Moreover, the above inequality
  shows that $||f|| = ||P_U f||$ if and only if
  $||f - P_U f|| = 0$, i.e.
  $f - P_U f = 0$, so
  $f = P_U f in U$.
]

#definition[
  Let $U$ be a subset of a Hilbert space $V$.
  The _orthogonal complement_ of $U$ is
  $
    U^perp = {f in V : chevron.l f, g chevron.r = 0 "for all" g in U}.
  $
]

#example[
  We have the following:
  + Consider $U = {"sequences with odd entries equal to" 0} subset.eq ell^2(ZZ^+)$. Then
    $
      U^perp = {"sequences with even entries equal to" 0}.
    $
  + Consider $U = { "constant functions" } subset.eq L^2([0, 1])$. Then
    $
      U^perp = {f in L^2([0, 1]) :
       integral_0^1 f thin d x = 0
    }.
    $
]

#proposition[
  Let $U$ be a subset of a Hilbert space $V$. Then
  + $U^perp$ is a closed subspace;
  + $U inter U^perp = {0}$ (if $0 in U$, and $U inter U^perp = emptyset$ otherwise);
  + if $W subset.eq U$, then $U^perp subset.eq W^perp$;
  + $\(overline(U)\)^perp = U^perp$;
  + $U subset.eq \(U^perp\)^perp$.
]

#proof[
  (1) If $f_1, f_2 in U^perp$, then
  $chevron.l f_i, g chevron.r = 0$ for all $g in U$,
  so $alpha f_1 + beta f_2 in U^perp$ for all
  $alpha, beta in FF$ by the linearity of the
  inner product. Now if $f_k -> f$ with
  $f_k in U^perp$, then for all $g in U$,
  $
    \|chevron.l f, g chevron.r\|
    = \|chevron.l f_k, g chevron.r\|
    + \|chevron.l f - f_k, g chevron.r\|
    = 
    \|chevron.l f - f_k, g chevron.r\|
    <= ||f - f_k||""norm(g) limits(stretch(->))_(k -> infinity) 0.
  $
  Thus $chevron.l f, g chevron.r = 0$ for all $g in U$,
  hence $f in U^perp$.

  (2) If $g in U inter U^perp$, then $chevron.l g, g chevron.r = 0$,
  so $g = 0$.

  (3) If $f in U^perp$, then
  $chevron.l f, g chevron.r$ for all $g in U supset.eq W$,
  so $f in W^perp$.

  (4) First, $U subset.eq overline(U)$ implies
  that $\(overline(U)\)^perp subset.eq U^perp$ by
  part (3). On the other hand, if $f in U^perp$, then we
  have
  $chevron.l f, g chevron.r = 0$ for all $g in U$.
  If $h in overline(U)$, then there exists
  $g_k -> h$ with $g_k in U$, and the same argument
  as in (1) shows that $chevron.l f, h chevron.r = 0$,
  hence $f in \(overline(U)\)^perp$ as well.

  (5) If $f in U$, then $chevron.l f, g chevron.r = 0$
  for all $g in U^perp$, so
  $f in \(U^perp\)^perp$.
]

#theorem[
  Suppose $U$ is a closed subspace of a Hilbert space
  $V$. Then every $f in V$ can be represented uniquely
  as a sum
  $
    f = P_U f + (f - P_U f), quad P_U f in U, f - P_U f in U^perp.
  $
  In other words, $V = U plus.o U^perp$ as vector spaces.
]

#proof[
  We have $P_U f in U$ by definition, and
  $chevron.l f - P_U f, g chevron.r = 0$ for all
  $g in U$, so
  $f - P_U f in U^perp$. For uniqueness, suppose
  that $f = g_1 + h_1 = g_2 + h_2$ with
  $g_i in U$ and $h_i in U^perp$. Then
  $
    g_1 - g_2 = h_2 - h_1 in U inter U^perp,
  $
  so $g_1 - g_2 = h_2 - h_1 = 0$, i.e.
  $g_1 = g_2$ and $h_1 = h_2$.
]

#proposition[
  Let $U$ be a closed subspace of a Hilbert space $V$.
  Then
  + $ran P_U = U$ and $ker P_U = U^perp$;
  + $ran P_(U^perp) = U^perp$ and $ker P_(U^perp) = U$;
  + $id - P_U = P_(U^perp)$;
  + $\(U^perp\)^perp = U$.
]

#proof[
  (1) We have $ran P_U subset.eq U$ by definition,
  and $P_U f = f$ for $f in U$, so $U subset.eq ran P_U$
  also. If $f in U^perp$, then $chevron.l f, g chevron.r = 0$
  for all $g in U$, so $P_U f = 0$ (since $(f - 0) perp g$
  for all $g in U$).
  On the other hand, $P_U f = 0$ implies
  $chevron.l f, g chevron.r = chevron.l f - P_U f, g chevron.r = 0$ for
  all $g in U$, so $f in U^perp$.

  (2) Part (1) implies $ran P_(U^perp) = U^perp$ and
  $ker P_(U^perp) = \(U^perp\)^perp$,
  so we will be done once we show (4).

  (3) Write $f = P_U f + (f - P_U f)$. Note that $P_(U^perp) f$
  is characterized by
  $
    chevron.l f - P_(U^perp) f, g chevron.r = 0, quad g in U^perp
  $
  and $chevron.l f - (f - P_U f), g chevron.r = chevron.l P_U f, g chevron.r = 0$
  for $g in U^perp$ since
  $P_U f in U$, so $P_(U^perp) f = f - P_U f$.

  (4) We already know that
  $U subset.eq \(U^perp\)^perp$. If $f in \(U^perp\)^perp$,
  then $P_U f in U subset.eq \(U^perp\)^perp$, so
  $f - P_U f in \(U^perp\)^perp$. But
  $f - P_U f = P_(U^perp) f in U^perp$, so we have
  $
    f - P_U f in U^perp inter \(U^perp\)^perp,
  $
  hence $f - P_U f = 0$, so $f = P_U f in U$.
]

#corollary[
  Suppose $U$ is a subspace of a Hilbert space $V$.
  Then $overline(U) = V$ if and only if $U^perp = {0}$.
]

#proof[
  $(=>)$ We have $\(overline(U)\)^perp = U^perp$, so
  if $overline(U) = V$, then $U^perp = V^perp = {0}$.

  $(arrow.double.l)$ If $\(overline(U)\)^perp = U^perp = {0}$,
  then $V = overline(U) plus.o \(overline(U)\)^perp$
  implies $overline(U) = V$.
]

#theorem("Riesz representation theorem")[
  Suppose $V$ is a Hilbert space and $phi$ is a bounded
  linear functional on $V$. Then there exists a
  unique $h in V$ such that
  $
    phi(f) = chevron.l f, h chevron.r, quad f in V.
  $
]

#proof[
  Assume without loss of generality that $phi != 0$
  (for $phi = 0$, we can take $h = 0$, and this is
  the only option since we would need
  $0 = phi(h) = chevron.l h, h chevron.r = ||h||^2$). Note
  that $ker phi$ is a closed subspace of $V$, and
  $ker phi != V$ since $phi != 0$. Thus
  $(ker phi)^perp != {0}$, so we can choose some
  $g in (ker phi)^perp$ with $||g|| = 1$. Define
  $h = overline(phi(g)) g$, with
  $
    phi(h) = overline(phi(g)) phi(g)
    = |phi(g)|^2
    = norm(h)^2.
  $
  For any $f in V$, we can write
  $
    f = (f - phi(f) / (||h||^2) h) +  phi(f) / (||h||^2) h,
  $
  where $f - (phi(f) slash norm(h)^2) h in ker phi$
  (apply $phi$ and use $phi(h) = norm(h)^2$).
  Since $h perp ker phi$, we get
  $
    chevron.l f, h chevron.r
    = 0 + 
    phi(f) / (norm(h)^2) chevron.l h, h chevron.r
    = phi(f).
  $
  Finally, for uniqueness, if
  $phi(f) = chevron.l f, h_1 chevron.r = chevron.l f, h_2 chevron.r$
  for all $f in V$, then
  $
    chevron.l h_1 - h_2, h_1 - h_2 chevron.r
    = chevron.l h_1 - h_2, h_1 chevron.r
    - chevron.l h_1 - h_2, h_2 chevron.r
    = phi(h_1 - h_2)
    - phi(h_1 - h_2) = 0,
  $
  so $||h_1 - h_2|| = 0$, and hence $h_1 = h_2$.
]
