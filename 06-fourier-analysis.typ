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

== Fourier Transform

#definition[
  Let $f in L^1 \(RR^d\)$. Its _Fourier transform_ is
  $
    (cal(F) f)(k)
    = hat(f)(k)
    = 1 / (2 pi)^(d slash 2) integral_(RR^d) f(x) e^(-i k x) thin d x, quad k in RR^d.
  $
  Here, we again use the notation $k x := k dot.c x$
  for $k, x in RR^d$.
]

#remark[
  It is immediate from the definition that
  $||hat(f)||_infinity <= (2 pi)^(-d slash 2) norm(f)_1$.
]
