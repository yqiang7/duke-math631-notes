#import "defs.typ": *

= Fourier Analysis

== Approximations of the Identity

#remark[
  Recall that there exist smooth bump functions,
  in particular there exist
  $eta in C_c^infinity \(RR^d\)$ with
  $eta >= 0$ and $integral_(RR^d) eta thin d x = 1$.
  For example, one can take a scaled version of
  $
    e^(-1 slash (1 - |x|^2)) chi_(B_1 (0))
    in C_c^infinity \(RR^d\).
  $
  We will also use the notation
  $eta_delta (x) := delta^(-d) eta(x slash delta)$.
]

#definition[
  A family $\{K_delta\}$ of $K_delta : RR^d -> RR$ is
  an _approximation of the
  identity_ if
  + $K_delta >= 0$;
  + $integral_(RR^d) K_delta (x) thin d x = 1$;
  + for every $epsilon > 0$ and $sigma > 0$,
    there exists $delta_0 > 0$ such that if
    $delta <= delta_0$, then
    $
      integral_(abs(x) >= sigma) K_delta (x) thin d x <= epsilon
    $
    and $|K_delta (x)| <= 1$ for $|x| >= sigma$.
]

#remark[
  If $eta in C_c^infinity \(RR^d\)$ with
  $eta >= 0$ and $integral_(RR^d) eta thin d x = 1$,
  then one can check that
  $\{eta_delta\}$ is an approximation
  of the identity.
]

#definition[
  The _convolution_ of two functions
  $f, g : RR^d -> RR$ is
  $
    (f * g)(x) = integral_(RR^d) f(x - y) g(y) thin d y,
    quad x in RR^d.
  $
]

#remark[
  One can check using a change of variables that
  $f * g = g * f$.
]

#proposition("Young's inequality")[
  Let $f in L^p \(RR^d\)$ with $1 <= p <= infinity$
  and $g in L^1 \(RR^d\)$. Then their convolution
  $f * g$ is defined for a.e. $x in RR$, and
  $
    ||f * g||_p <= ||f||_p||g||_1.
  $
]

#proof[
  Take any $h in L^(p')\(RR^d\)$. Then
  $
    integral_(RR^d) abs(g(y)) integral_(RR^d)
    abs(f(x - y)) abs(h(x)) thin d x thin d y
    <= norm(g)_1 norm(f)_p norm(h)_(p')
  $
  by H\u{f6}lder's inequality. By Tonelli's theorem,
  $|g(y) f(x - y) h(x)| in L^1 \(RR^d times RR^d\)$ and
  $
    integral_(RR^d) abs(h(x)) integral_(RR^d) abs(f(x - y) g(y)) thin d y thin d x
    <= norm(g)_1 norm(f)_p norm(h)_(p'),
  $
  so by the variational characterization of
  $norm(dot.c)_p$, we get
  $norm(f * g)_p <= norm(f)_p norm(g)_1$.
]

#proposition[
  If $f in L^p \(RR^d\)$ with $1 <= p <= infinity$
  and $eta in C_c^infinity \(RR^d\)$, then
  $f * eta in C^infinity \(RR^d\)$.
]

#proof[
  First, we already know that
  $f * eta in L^p \(RR^d\)$ by the
  previous result. For $h > 0$, we have
  $
    1 / h ((f * eta)(x + h e_j) - (f * eta)(x))
    = 
    integral_(RR^d) (eta(x - y + h e_j) - eta(x - y)) / h f(y) thin d y.
  $
  Now $eta$ has compact support, and
  $f in L^p \(RR^d\)$ implies $f in L^1_("loc") \(RR^d\)$,
  so
  $
    abs((eta(x - y + h e_j) - eta(x - y)) / h f(y))
    <= norm(nabla eta)_infinity abs(f(y)) chi_(B_R (y))
    in L^1 \(RR^d\)
  $
  for $R > 0$ sufficiently large, by the mean value
  theorem. Since $eta in C_c^infinity \(RR^d\)$,
  $
    (eta(x - y + h e_j) - eta(x - y)) / h
    limits(stretch(->))_(h -> 0)
    (partial_(x_j) eta) (x - y),
  $
  so by the dominated convergence theorem,
  $
    1 / h ((f * eta)(x + h e_j) - (f * eta)(x))
    limits(stretch(->))_(h -> 0)
    (partial_(x_j) eta * f)(x).
  $
  Since $eta in C_c^infinity \(RR^d\)$, we have
  $partial_(x_j) eta in C_c^infinity \(RR^d\)$, and then
  induction gives $f * eta in C^infinity \(RR^d\)$.
]

#proposition[
  Let $f in C_c \(RR^d\)$ and $\{K_delta\}$ an
  approximation of the identity. Then
  $
    ||K_delta * f - f||_infinity
    limits(stretch(->))_(delta -> 0) 0.
  $
]

#proof[
  Since $integral_(RR^d) K_delta thin d x = 1$, we can
  write
  $
    D_delta (x) :=
    abs(integral_(RR^d) K_delta (x - y) f(y) thin d y - f(x))
    = 
    abs(integral_(RR^d) K_delta (x - y) (f(y) - f(x)) thin d y).
  $
  Fix $epsilon > 0$, and find $sigma > 0$ such that
  if $|x - y| <= sigma$, then
  $|f(x) - f(y)| < epsilon slash 2$ (this is possible
  since continuity on a compact set implies
  uniform continuity). Choose $delta_0 > 0$ such that
  $
    integral_(abs(x - y) >= delta) K_(delta) (x - y) thin d y
    < epsilon / (4 norm(f)_infinity)
  $
  for all $delta <= delta_0$. Then for any
  $x in RR$, we have
  $
    D_delta (x)
    &<= integral_(abs(x - y) < sigma) K_delta (x - y) abs(f(x) - f(y)) thin d y
    + integral_(abs(x - y) >= sigma) K_delta (x - y) abs(f(x) - f(y)) thin d y \
    &<= epsilon / 2 integral_(abs(x - y) < sigma) K_delta (x - y) thin d y
    + 2 norm(f)_infinity integral_(abs(x - y) >= sigma) K_delta (x - y) thin d y
    < epsilon / 2 + (2 norm(f)_infinity epsilon) / (4 norm(f)_infinity)
    = epsilon
  $
  for any $delta <= delta_0$, which gives
  $D_delta (x) -> 0$ uniformly as $delta -> 0$.
]

#theorem[
  Let $f in L^p \(RR^d\)$ with $1 <= p < infinity$
  and $eta in C_c^infinity \(RR^d\)$. Then
  $
    ||eta_delta * f - f||_p
    limits(stretch(->))_(delta -> 0) 0.
  $
  In particular, $C^infinity \(RR^d\)$ is dense in
  $L^p \(RR^d\)$ for $1 <= p < infinity$.
]

#proof[
  Fix $epsilon > 0$, and choose $g in C_c \(RR^d\)$
  such that $||g - f||_p < epsilon slash 3$. Then
  $
    ||eta_delta * f - f||_p
    &<= ||eta_delta * f - eta_delta * g||_p
    + ||eta_delta * g - g||_p + ||f - g||_p \
    &<= ||eta_delta||_1||f - g||_p + ||eta_delta * g - g||_p + epsilon / 3
    <= (2 epsilon) / 3 + ||eta_delta * g - g||_p
  $
  since $||eta_delta||_1 = 1$. Choose
  $R > 0$ large enough such that
  $supp g subset.eq B_R (0)$ and
  $supp eta subset.eq B_R (0)$. Then
  $eta_delta * g - g$ is supported in $B_(2 R) (0)$
  if $delta <= 1$. Choosing $0 < delta_0 <= 1$ small
  enough such that
  $
    ||eta_delta * g - g||_infinity
    <= epsilon / (3 (vol(B_(2 R) (0)))^(1 slash p))
  $
  for all $delta <= delta_0$, we get
  $||eta_delta * g - g||_p <= epsilon slash 3$.
]

#corollary[
  If $1 <= p < infinity$, then
  $C_c^infinity \(RR^d\)$ is dense in $L^p \(RR^d\)$.
]

#proof[
  Given $epsilon > 0$, find $R > 0$ with
  $||f - f chi_(B_R (0))||_p < epsilon slash 2$.
  Then $eta_delta * f chi_(B_R (0)) in C_c^infinity \(RR^d\)$,
  and $||eta_delta * f chi_(B_R (0)) - f chi_(B_R (0))||_p < epsilon slash 2$
  for small enough $delta > 0$ by the above.
]

== Fourier Series

#remark[
  Let $TT = [-pi, pi]$ with endpoints $plus.minus pi$
  identified, and
  $e_k (x) = e^(i k x) in L^2(TT)$. One can check
  that the $e_k$ are orthogonal: We have
  $chevron.l e_k, e_m chevron.r = 2 pi delta_(k, m)$,
  where
  $
    chevron.l f, g chevron.r = integral_(TT) f(x) overline(g(x)) thin d x, quad f, g in L^2 (TT).
  $
  Do the $e_k$ form a basis in $L^2(TT)$? That is,
  for $f in L^2 (TT)$, do we have
  $
    f = 1 / sqrt(2 pi) sum_(k in ZZ) hat(f)_k e_k,
    quad hat(f)_k = (chevron.l f, e_k chevron.r) / sqrt(2 pi) = 1 / (sqrt(2 pi)) integral_(TT) f(x) e^(-i k x) thin d x
  $
  in some suitable sense? Note that the
  $e_k$ are orthogonal, so the coefficients $hat(f)_k$
  should be given by the orthogonal projection
  onto $e_k$.
]

#proposition[
  Suppose $f in C^n (TT)$. Then $|hat(f)_k| <= C abs(k)^(-n)$.
]

#proof[
  Integrating by parts, we have
  $
    |hat(f)_k|
    &= abs(1 / (sqrt(2 pi)) integral_(TT) f(x) e^(- i k x) thin d x)
    = abs(1 / (k sqrt(2 pi)) integral_(TT) f'(x) e^(- i k x) thin d x) \
    &= dots.c
    = abs(1 / (k^n sqrt(2 pi)) integral_(TT) f^((n))(x) e^(- i k x) thin d x)
    <= norm(f)_(C^n (TT)) / (sqrt(2 pi) k^n).
  $
  where the boundary terms vanish by periodicity.
]

#remark[
  We can write the partial sums of the Fourier
  series by
  $
    tilde(f)_N
    = 1 / (sqrt(2 pi)) sum_(abs(k) <= N) hat(f)_k e^(i k x)
    &= 1 / (2 pi) sum_(abs(k) <= N) integral_(TT) f(y) e^(i k (x - y)) thin d y \
    &= 1 / (2 pi) integral_(TT) f(y) sum_(abs(k) <= N) e^(i k (x - y)) thin d y
    = f * D_N,
  $
  where $D_N$ is the _Dirichlet kernel_ given by
  $
    D_N (x) = 1 / (2 pi) sum_(abs(k) <= N) e^(i k x)
    = 1 / (2 pi) (sin((N + 1 slash 2) x)) / (sin(x slash 2)).
  $
  However, note that $\{D_N\}$ is not an approximation
  of the identity, in fact $||D_N||_1 tilde log N$.
  We can instead consider sums with a smoother cutoff:
  $
    f_N
    = 1 / (sqrt(2 pi)) sum_(abs(k) <= N) (1 - abs(k) / N) hat(f)_k e^(i k x)
    = 1 / (2 pi) integral_(TT) f(y) sum_(abs(k) <= N) (1 - abs(k) / N) e^(i k (x - y)) thin d y
    = f * F_N,
  $
  where $f_N$ is the _Fej\u{e9}r kernel_ given by
  $
    F_N (x) = 1 / (2pi) sum_(abs(k) <= N) (1 - abs(k) / N) e^(i k x)
    = 1 / (2 pi (N + 1)) (sin((N + 1 slash 2) x) / (sin(x slash 2)))^2.
  $
  The latter formula can be checked by writing sine
  in its exponential form, multiplying by the denominator
  on both sides,
  and then computing Fourier coefficients on both sides
  (since both sides lie in the finite-dimensional
  subspace of $L^2(TT)$ spanned by $e^(i k x)$
  for $abs(k) <= N$).
]

#proposition[
  The Fej\u{e9}r kernel $\{F_N\}$ is an approximation
  of the identity.
]

#proof[
  Clearly $F_N >= 0$, and a computation using the
  sum formula for $F_N$ shows
  $integral_(-pi)^pi F_N thin d x = 1$ for every $N >= 1$.
  Finally, using the sine formula for $F_N$, one finds
  for any $sigma > 0$ that
  $
    integral_(abs(x) >= sigma) F_N thin d x
    <= 1 / (2 pi (N + 1)) 1 / (sin(sigma slash 2))^2
    limits(stretch(->))_(N -> infinity) 0. #qedhere
  $
]

#theorem[
  If $f in C(TT)$, then $||F_N * f - f||_infinity -> 0$
  as $N -> infinity$. If $f in L^p (TT)$ 
  with $1 <= p < infinity$, then
  $||F_N * f - f||_p -> 0$ as $N -> infinity$.
]

#proof[
  Similar to before, the result for
  $\{eta_delta\}$ holds for any approximation of the
  identity.
]

#corollary[
  Trigonometric polynomials are dense in
  $C(TT)$ and $L^p (TT)$ for $1 <= p < infinity$.
]

#proof[
  This follows since $F_N * f = f_N$
  is a trigonometric polynomial.
]

#theorem[
  The $\{e_k\}_(k in ZZ)$ form a basis in $L^2(TT)$:
  If $hat(f)_k = 0$ for all $k in ZZ$,
  then $f = 0$. Also,
  $
    tilde(f)_N = sum_(abs(k) <= N) hat(f)_k e^(i k x)
    limits(stretch(->))_(N -> infinity)^(L^2)
    f, quad f in L^2 (TT).
  $
]

#proof[
  Suppose $hat(f)_k = 0$ for every $k in ZZ$, then
  $f_N = 0$ for all $N >= 1$. But $f_N -> f$ in
  $L^2(TT)$, so it follows that $f = 0$. For the
  latter statement,
  observe that
  $
    chevron.l f - tilde(f)_N, tilde(f)_N chevron.r = 0
  $
  (since $chevron.l f - tilde(f)_N, e_k chevron.r = 0$
  for all $abs(k) <= N$), so by the Pythagorean theorem,
  $
    ||f||_2^2
    = ||tilde(f)_N||_2^2 + ||f - tilde(f)_N||_2^2
    = sum_(abs(k) <= N) |hat(f)_k|^2 + ||f - tilde(f)_N||_2^2.
  $
  Thus $sum_(abs(k) <= N) |hat(f)_k|^2$
  converges, which implies that $\{tilde(f)_N\}$
  is Cauchy. So $tilde(f)_N -> h in L^2 (TT)$, and
  $
    \(hat(tilde(f)_N)\)_k
    limits(stretch(->))_(N -> infinity) hat(h)_k, quad
    k in ZZ
  $
  by H\u{f6}lder's inequality. As
  $hat(f)_k = \(hat(tilde(f)_N)\)_k$ for $abs(k) <= N$,
  we get $hat(h)_k = hat(f)_k$ for all $k in ZZ$, so
  $h = f$.
]

#corollary("Parseval's identity")[
  For $f in L^2 (TT)$, we have
  $||f||_2^2 = sum_(k in ZZ) |hat(f)_k|^2$.
]

== Fourier Transform

#definition[
  Let $f in L^1 \(RR^d\)$. Its _Fourier transform_ is
  $
    (cal(F) f)(k)
    = hat(f)(k)
    = 1 / (2 pi)^(d slash 2) integral_(RR^d) f(x) e^(-i k x) thin d x, quad k in RR^d.
  $
  Here, we use the notation $k x := k dot.c x$
  for $k, x in RR^d$.
]

#remark[
  It is immediate from the definition that
  $||hat(f)||_infinity <= (2 pi)^(-d slash 2) norm(f)_1$.
]

#definition[
  The _Schwartz space_ on $RR^d$ is
  $
    cal(S)\(RR^d\)
    := { f in C\(RR^d\) : (1 + |x|^2)^N abs(D^alpha f) "bounded for all" N >= 1, "multi-index" alpha }.
  $
]

#remark[
  We have $C_c^infinity \(RR^d\) subset.eq cal(S)\(RR^d\)$,
  and $e^(-abs(x)^2) in cal(S)\(RR^d\) without C_c^infinity \(RR^d\)$.
]

#proposition[
  If $f in cal(S)\(RR^d\)$, then $hat(f) in cal(S)\(RR^d\)$.
]

#proof[
  This follows from $cal(F)\(x_j f\) = i partial_(k_j) hat(f)$
  and $cal(F)\(partial_(x_j) f\) = i k_j hat(f)$
  (integrate by parts).
]

#proposition[
  For any $a > 0$, we have
  $cal(F)\(e^(-a abs(x)^2)\) = (2 a)^(-d slash 2) e^(-abs(k)^2 slash 4 a)$.
]

#proof[
  By Fubini's theorem, we can write
  $
    cal(F)\(e^(-a abs(x)^2)\)
    = 1 / (2 pi)^(d slash 2) integral_(RR^d) e^(-i k x) e^(-a abs(x)^2) thin d x
    = product_(j = 1)^d 1 / (sqrt(2 pi)) integral_(RR) e^(-i k_j x_j - a x_j^2) thin d x_j,
  $
  so it suffices to compute the integral in
  one dimension. We have
  $
   integral_(RR) e^(-i k_j x_j - a x_j^2) thin d x_j
   = integral_(RR) e^(-a \(x_j + i k_j slash 2 a\)^2 - k_j^2 slash 4 a) thin d x_j.
  $
  Viewing this as a contour integral along
  the line $x_j + i k_j slash 2 a$ (parametrized by
  $x_j$) and using the rapid decay as
  $|x_j| -> infinity$, we may deform
  the contour to the line $x_j$ by Cauchy's theorem:
  $
    integral_(RR) e^(-i k_j x_j - a x_j^2) thin d x_j
    = e^(-k_j^2 slash 4 a) integral_(RR) e^(-a x_j^2) thin d x_j
    = sqrt(pi / a) e^(-k_j^2 slash 4 a). #qedhere
  $
]

#theorem("Fourier inversion formula")[
  Suppose $f in cal(S)\(RR^d\)$. Then
  $
    f(x) = 1 / (2 pi)^(d slash 2) integral_(RR^d) hat(f)(k) e^(i k x) thin d k.
  $
  Moreover, we have $||f||_2 = ||hat(f)||_2$ (_Plancherel's identity_).
]

#proof[
  Since $hat(f) in cal(S)\(RR^d\)$, by the dominated
  convergence theorem we can write
  $
    integral_(RR^d) e^(i k x) hat(f)(k) thin d k
    = lim_(epsilon -> 0)
    integral_(RR^d) e^(i k x - epsilon abs(k)^2) hat(f)(k) thin d k
    = lim_(epsilon -> 0)
    integral_(RR^d) e^(i k x - epsilon abs(k)^2) integral_(RR^d) f(y) e^(-i k y) thin d y thin d k.
  $
  Now there is sufficient integrability in $k$ to
  apply Fubini's theorem:
  $
    integral_(RR^d) e^(i k x) hat(f)(k) thin d k
    &= lim_(epsilon -> 0)
    integral_(RR^d) f(y) integral_(RR^d) e^(i k (x - y) - epsilon abs(k)^2) thin d k thin d y \
    &= lim_(epsilon -> 0)
    integral_(RR^d) f(y) 1 / (4 pi epsilon)^(d slash 2) e^(- abs(x - y)^2 slash 4 epsilon) thin d y,
  $
  using the formula for the Fourier transform
  of a Gaussian. One can check
  $\{e^(-abs(x)^2 slash 4 epsilon) slash (4 pi epsilon)^(d slash 2)\}$
  is an approxmation of the identity, so the
  above convolution converges to $f(x)$ as
  $epsilon -> 0$.

  For Plancherel's identity, use a similar trick
  and the inversion formula on
  $abs(f(x))^2 = f(x) overline(f(x))$:
  $
    ||f||_2^2
    = lim_(epsilon -> 0) integral_(RR^d) abs(f(x))^2 e^(-epsilon abs(x)^2) thin d x
    = lim_(epsilon -> 0) integral_(RR^d) e^(-epsilon abs(x)^2)
     integral_(RR^d) e^(i k x) hat(f)(k) thin d k
     integral_(RR^d) e^(-i tau x) overline(hat(f)(tau)) thin d tau thin d x.
  $
  Now use Fubini's theorem to exchange orders:
  $
    ||f||_2^2
    = lim_(epsilon -> 0) integral_(RR^d) integral_(RR^d) hat(f)(k) overline(hat(f)(tau)) integral_(RR^d) e^(-epsilon abs(x)^2 - i(k - tau) x) thin d x thin d tau thin d k
    = integral_(RR^d) |hat(f)(k)|^2 thin d k. #qedhere
  $
]

#remark[
  Since $cal(S)\(RR^d\)$ is dense in $L^2 \(RR^d\)$
  (this is already true of $C_c^infinity \(RR^d\)$) and
  the Fourier transform preserves the $L^2$-norm
  on $cal(S)\(RR^d\)$, we can use this to extend the
  Fourier transform to $L^2 \(RR^d\)$. Given
  $f in L^2 \(RR^d\)$, choose $f_n in cal(S) \(RR^d\)$
  such that $f_n -> f$ in $L^2 (RR^d)$. Then
  $\{hat(f)_n\}_(n = 1)^infinity$ is Cauchy
  in $L^2 \(RR^d\)$ by Plancherel's identity, so we
  may define (limit in $L^2 \(RR^d\)$)
  $
    cal(F) f := lim_(n -> infinity) hat(f)_n.
  $
]
