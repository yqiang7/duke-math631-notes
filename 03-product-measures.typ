#import "defs.typ": *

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
  Let $(X, cal(S), mu)$ and $(Y, cal(T), nu)$ be
  $sigma$-finite measure spaces, and suppose that
  $f : X times Y -> [0, infinity]$ is measurable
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
  Let $(X, cal(S), mu)$ and $(Y, cal(T), nu)$ be $sigma$-finite
  measure spaces, and suppose that
  $f in cal(L)^1(X times Y, d(mu times nu))$.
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
