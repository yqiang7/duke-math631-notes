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
    and $|K_delta (x)| <= 1$ for $|x| >= delta$.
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
  Now $eta$ has compute support, and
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

== Fourier Series

== Fourier Transform
