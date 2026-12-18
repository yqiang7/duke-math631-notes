#import "defs.typ": *

= Lebesgue Measure

== Lebesgue Outer Measure on $RR$

#definition[
  Let $A subset.eq RR$. The _(Lebesgue) outer measure_
  of $A$ is
  $
  |A| = inf_(\{I_k\}_(k = 1)^infinity \ A subset.eq union.big_(k = 1)^infinity I_k)
  sum_(k = 1)^infinity ell(I_k), quad I_k "bounded open intervals",
  $
  where $ell(I_k) = b_k - a_k$ if
  $I_k = (a_k, b_k)$ and $ell(emptyset) = 0$.
]

#remark[
  It follows from the definition
  that $|A| >= 0$ for any $A subset.eq RR$.
]

#proposition("Monotonicity of outer measure")[
  If $A, B subset.eq RR$ with $A subset.eq B$,
  then $|A| <= |B|$.
]

#proof[
  Any cover of $B$ by open intervals is also a cover
  of $A$.
]

#proposition("Translation invariance of outer measure")[
  Suppose $A subset.eq RR$ and $t in RR$. Then
  $
    |A| = |A + t|,
  $
  where $A + t = {y + t : y in A}$.
]

#proof[
  Fix $epsilon > 0$, and find $\{I_k\}_(k = 1)^infinity$
  such that $A subset.eq union.big_(k = 1)^infinity I_k$
  and $sum_(k = 1)^infinity ell(I_k) <= |A| + epsilon$.
  Then
  $
    A + t subset.eq union.big_(k = 1)^infinity (I_k + t),
  $
  and $sum_(k = 1)^infinity ell(I_k + t) = sum_(k = 1)^infinity ell(I_k) <= |A| + epsilon$,
  so $|A + t| <= |A| + epsilon$.
  Since $epsilon > 0$ was arbitrary, we get
  $|A + t| <= |A|$, and the
  reverse inequality follows by
  $|A| <= |(A + t) - t| <= |A + t|$.
]

#theorem("Subadditivity of outer measure")[
  Let $\{A_k\}_(k = 1)^infinity$ be a countable
  collection of subsets of $RR$. Then
  $
    abs(union.big_(k = 1)^infinity A_k)
    <= sum_(k = 1)^infinity |A_k|.
  $
]

#proof[
  Fix $epsilon > 0$. For each $A_k$, find
  $\{I_j^((k))\}_(j = 1)^infinity$ such that
  $A_k subset.eq union.big_(j = 1)^infinity I_j^((k))$
  and $sum_(j = 1)^infinity ell\(I_j^((k))\) <= |A_k| + epsilon slash 2^k$.
  Then we have
  $
    union.big_(k = 1)^infinity union.big_(j = 1)^infinity I_j^((k))
    supset.eq union.big_(k = 1)^infinity A_k,
  $
  so $abs(union.big_(k = 1)^infinity A_k) <= sum_(k = 1)^infinity sum_(j = 1)^infinity ell\(I_j^((k))\) <= sum_(k = 1)^infinity |A_k| + epsilon$.
  As $epsilon > 0$ was arbitrary, we are done.
]

#theorem[
  For $a, b in RR$ with $a <= b$,
  we have $|[a, b]| = b - a$.
]

#proof[
  By taking covers of $[a, b]$ by $(a - epsilon, b + epsilon)$
  and taking $epsilon -> 0$, we get
  $|[a, b]| <= b - a$.

  For the reverse inequality, let
  $\{I_k\}_(k = 1)^infinity$ be any cover
  of $[a, b]$. By the compactness of $[a, b]$,
  there is a finite subcover $I_1, dots, I_n$,
  and so it suffices to show that
  $
    sum_(k = 1)^n ell(I_k) >= b - a
    quad "if" [a, b] subset.eq union.big_(k = 1)^n I_k.
  $
  We show this by induction on $n$.
  It is clear for $n = 1$. Now take any
  $I_1, dots, I_(n + 1)$ covering $[a, b]$.
  By relabeling the $I_k$, we may assume
  $b in I_(n + 1) = (c, d)$. Then
  $[a, c]$ is covered by $I_1, dots, I_n$, so
  $
    sum_(k = 1)^n ell(I_k) >= c - a
  $
  by induction, and so
  $sum_(k = 1)^(n + 1) ell(I_k) >= c - a + (d - c) = d - a >= b - a$.
]

#corollary[
  If $A subset.eq RR$ is countable, then $|A| = 0$.
]

#corollary[
  The set $RR$ is uncountable. In fact,
  $[a, b] subset.eq RR$ is uncountable for any $a < b$.
]

#theorem("Vitali")[
  Let $mu : 2^RR -> [0, infinity]$ satisfy
  - $mu([a, b]) = b - a$ for $a <= b$,
  - (monotonicity) $mu(A) <= mu(B)$ for $A subset.eq B$,
  - (countable subadditivity) $mu(union.big_(k = 1)^infinity A_k) <= sum_(k = 1)^infinity mu(A_k)$
    for $A_k subset.eq RR$,
  - (translation invariance) $mu(t + A) = mu(A)$ for all $A subset.eq RR$ and $t in RR$.
  Then there exist $A, B in RR$ with
  $A inter B = emptyset$ but
  $mu(A union B) != mu(A) + mu(B)$. In particular,
  there is no translation invariant measure
  on $(RR, 2^RR)$ which assigns any
  interval $[a, b]$ measure $b - a$.
]

#proof[
  Step 1. For $a in [-1, 1]$, define the sets
  $
  S_a = {s in [-1, 1] : a - s in QQ}.
  $
  Note that if $S_a inter S_b != emptyset$, then
  $S_a = S_b$: Indeed, if $s in S_a inter S_b$,
  then $a - s = r_1 in QQ$ and $b - s = r_2 in QQ$,
  hence $a - b = r_1 - r_2 in QQ$ and
  $b in S_a$. Note that
  $[-1, 1] = union.big_(a in [-1, 1]) S_a$.

  Step 2. By the axiom of choice, there exists a
  set $V subset.eq [-1, 1]$ (a _Vitali set_) containing exactly one element from
  distinct $S_a$. Note that
  $V$ is uncountable since
  each $S_a$ is countable
  but $[-1, 1] = union.big_(a in V) S_a$ is uncountable.

  Step 3. Let $\{r_k\}_(k = 1)^infinity$ be
  an enumeration of $QQ inter [-2, 2]$,
  and consider the sets $r_k + V$. Observe
  that these sets are disjoint: If
  $r_k + v_1 = r_j + v_2$
  for $v_1, v_2 in V$, then
  $v_2 - v_1 = r_k - r_j in QQ$,
  so $v_1, v_2 in S_a$ for some $a$. But $V$
  only contains one element of $S_a$,
  so $v_1 = v_2$ and thus $r_k = r_j$.
  Moreover, $union.big_(k = 1)^infinity (r_k + V) supset.eq [-1, 1]$:
  If $a in [-1, 1]$, we can find
  $v in V inter S_a$, then $a - v in QQ$
  and $|a - v| <= 2$, so we can find some $r_k$ with
  $a - v = r_k$. Thus
  $
    2 = mu([-1, 1])
    <= mu(union.big_(k = 1)^infinity (r_k + V))
    <= sum_(k = 1)^infinity mu(r_k + V)
     =sum_(k = 1)^infinity mu(V)
  $
  by the four assumptions on $mu$, used in order.
  In particular, $mu(V) > 0$.

  Step 4. Since $V subset.eq [-1, 1]$ and
  $r_k in [-2, 2]$, we have
  $union.big_(k = 1)^infinity (r_k + V) subset.eq [-3, 3]$.
  Thus
  $
    mu([-3, 3])
    >= mu(union.big_(k = 1)^n (r_k + V))
  $
  for every $n$ by monotonicity. Since the
  $r_k + V$ are disjoint, if finite additivity held,
  then
  $
    6 = mu([-3, 3]) >= sum_(k = 1)^n mu(r_k + V)
    = sum_(k = 1)^n mu(V)
    = n mu(V)
  $
  by translation invariance,
  which is a contradiction for $n > 1 / 6 mu(V)$.
]

#corollary[
  The outer measure is not a measure on $(RR, 2^RR)$.
  In fact, there exist
  $A, B subset.eq RR$ with $A inter B = emptyset$
  but $|A union B| != |A| + |B|$.
]

== Lebesgue Measurability

#proposition[
  Suppose $G subset.eq RR$ is open and
  $A subset.eq RR$ is disjoint from $G$. Then
  $
    |G union A| = |G| + |A|.
  $
]

#proof[
  Note that $|G union A| <= |G| + |A|$
  by subadditivity, so it suffices to show
  the reverse.

  Step 1. Consider $G = (a, b)$. Since
  $|{a, b}| = 0$, we can assume without loss of
  generality that $a, b in.not A$. Take
  any cover $\{I_n\}_(n = 1)^infinity$ of
  $G union A$, and let
  $
    J_n = I_n inter (-infinity, a), quad
    K_n = I_n inter (a, b), quad L_n = I_n inter (b, infinity).
  $
  Now $K_n, J_n, L_n$ are disjoint, so
  $ell(I_n) = ell(K_n) + ell(J_n) + ell(L_n)$ for
  every $n >= 1$, hence
  $
    sum_(n = 1)^infinity ell(I_n)
    = sum_(n = 1)^infinity ell(K_n)
    + sum_(n = 1)^infinity ell(J_n)
    + sum_(n = 1)^infinity ell(L_n)
    >= |G| + |A|
  $
  since $\{K_n\}_(n = 1)^infinity$ covers
  $G$ and $\{J_n\}_(n = 1)^infinity union \{L_n\}_(n = 1)^infinity$
  covers $A$. Taking the infimum over all
  possible covers
  $\{I_n\}_(n = 1)^infinity$ of $G union A$, we
  get $|G union A| >= |G| + |A|$.

  Step 2. Induction extends the above
  to any finite number of intervals.

  Step 3. Let $G = union.big_(n = 1)^infinity E_n$
  be a countable union of disjoint open intervals
  (the general case follows since any open set in
  $RR$ can be written in this form). Then
  $
    |G union A| >= abs(union.big_(n = 1)^N E_n union A)
    >= |A| + union.big_(n = 1)^N ell(E_n)
  $
  by the finite number of intervals case.
  Taking $N -> infinity$, we get
  $
    |G union A|
    >= |A| + sum_(n = 1)^infinity ell(E_n)
    >= |A| + |G|. #qedhere
  $
]

#proposition[
  Suppose $F subset.eq RR$ is closed and
  $A subset.eq RR$ is disjoint from $F$. Then
  $
    |F union A| = |F| + |A|.
  $
]

#proof[
  Again $|F union A| <= |F| + |A|$ is automatic
  by subadditivity. Suppose
  $\{I_n\}_(n = 1)^infinity$ is a cover of $F union A$,
  and let $G = union.big_(n = 1)^infinity I_n$,
  which is open. Then $G without F$ is an open set
  containing $A$, so
  $
    |G| = |G without F| + |F|
    >= |A| + |F|
  $
  since $G without F$ is open and $G without F$
  is disjoint from $F$. Since
  $|G| <= sum_(n = 1)^infinity ell(I_n)$,
  $
    sum_(n = 1)^infinity ell(I_n)
    >= |A| + |F|.
  $
  Taking the infimum over all covers
  $\{I_n\}_(n = 1)^infinity$ of $F union A$,
  we get $|F union A| >= |A| + |F|$.
]

#definition[
  We say that $A subset.eq RR$
  is _Lebesgue measurable_ if for every $epsilon > 0$,
  there exists a closed set $F subset.eq A$
  such that $|A without F| < epsilon$.
  We denote
  $
    cal(L)
    = { A subset.eq RR : A "is Lebesgue measurable" }.
  $
]

#proposition[
  The collection $cal(L)$ of Lebesgue measurable
  subsets of $RR$ is a $sigma$-algebra on $RR$
  containing all Borel sets.
]

#proof[
  It follows from definitions that closed
  sets lie in $cal(L)$. Since closed
  sets generate the Borel $sigma$-algebra, we
  automatically get that $cal(L)$ contains
  all Borel sets once we show it is a
  $sigma$-algebra.

  Step 1. We first check $cal(L)$ is closed
  under countable intersection.
  Suppose $B_n in cal(L)$. Fix $epsilon > 0$, and
  find $F_n subset.eq B_n$ closed such that
  $abs(B_n without F_n) < epsilon slash 2^n$.
  Then $inter.big_(n = 1)^infinity F_n$
  is closed, and
  $
    (inter.big_(n = 1)^infinity B_n)
    without (inter.big_(n = 1)^infinity F_n)
    subset.eq union.big_(n = 1)^infinity (B_n without F_n),
  $
  so by countable subadditivity,
  $
    abs((inter.big_(n = 1)^infinity B_n)
    without (inter.big_(n = 1)^infinity F_n))
    <= sum_(n = 1)^infinity |B_n without F_n| < epsilon.
  $
  It follows that $inter.big_(n = 1)^infinity B_n in cal(L)$, as desired.

  Step 2. Now we check $cal(L)$ is closed
  under complement. Let $B in cal(L)$, and
  first assume $|B| < infinity$.
  Fix $epsilon > 0$ and find $F subset.eq B$
  closed with $|B without F| < epsilon slash 2$.
  Find $G supset.eq B$ open with
  $|G| - |B| < epsilon slash 2$ (this exists
  by the definition of outer measure). Note that
  $
    (RR without B) without (RR without G)
    = G without B subset.eq G without F,
  $
  so by the additivity property for the closed set $F$,
  $
    |(RR without B) without (RR without G)|
    &<= |G without F|
    = |G| - |F| \
    &= |G| - |B| + |B| - |F|
    <= epsilon / 2 + |B without F|
    < epsilon / 2 + epsilon / 2
    = epsilon
  $
  Since $RR without G$ is closed, we get
  $RR without B in cal(L)$. Now assume
  $|B| = infinity$, and consider
  $
    B_k = B inter [-k, k] in cal(L)
  $
  (since $cal(L)$ is closed under intersection
  by Step 1). Then
  $RR without B_k in cal(L)$ by the
  finite measure case,
  hence $RR without B = RR without union.big_(k = 1)^infinity B_k = inter.big_(k = 1)^infinity (RR without B_k) in cal(L)$
  by Step 1.
]

#proposition[
  Let $B subset.eq RR$ be Lebesgue measurable and
  $A subset.eq RR$ disjoint from $B$. Then
  $
    |A union B| = |A| + |B|.
  $
]

#proof[
  As always, we have $|A union B| <= |A| + |B|$
  by subadditivity. Fix $epsilon > 0$. Since
  $B in cal(L)$, we can find $F subset.eq B$
  closed such that $|B without F| < epsilon$. Then
  $
    |A union B| >= |A union F|
    = |A| + |F| >= |A| + |B| - epsilon
  $
  by the additivity property for closed sets.
  Since $epsilon > 0$ was arbitrary,
  $|A union B| >= |A| + |B|$.
]

#remark[
  The above result shows the Vitali set
  is not Lebesgue measurable (hence not Borel).
]

#theorem[
  The outer measure is a measure on
  $(RR, cal(L))$, called the _Lebesgue measure_ on $RR$.
]

#proof[
  It just remains to prove countable additivity.
  Suppose $A_n in cal(L)$ are disjoint.
  We have
  $abs(union.big_(n = 1)^infinity A_n)
    <= sum_(n = 1)^infinity |A_n|$
  by countable subadditivity, and
  $
    abs(union.big_(n = 1)^infinity A_n)
    >= abs(union.big_(n = 1)^N A_n)
    = sum_(n = 1)^N |A_n|
  $
  for every $N >= 1$ by finite additivity.
  Taking $N -> infinity$, we get the reverse inequality.
]

#remark[
  We will denote the Lebesgue measure on $RR$
  by $lambda$, and write
  $cal(L)^1(RR) := cal(L)^1(RR, d lambda)$.
]

#proposition[
  Let $A subset.eq RR$. The following are equivalent:
  + $A$ is Lebesgue measurable;
  + there exists an $F_sigma$ set $F subset.eq A$
    such that $|A without F| = 0$;
  + for every $epsilon > 0$, there exists an open
    set $G subset.eq A$ such that $|G without A| < epsilon$;
  + there exists a $G_delta$ set
    $G supset.eq A$ such that $|G without A| = 0$.
]

// == The Cantor Set
//

== Approximation in $cal(L)^1(RR)$

#definition[
  We say that $g : RR -> RR$ is a _step function_
  on $RR$ if
  $
    g(x) = sum_(k = 1)^n a_k chi_(I_k) (x)
  $
  for some $a_k in RR$ and bounded intervals $I_k$.
]

#remark[
  We may assume without loss of generality
  that the $I_k$ are disjoint, then
  $
    norm(g)_1 = sum_(k = 1)^n abs(a_k) abs(I_k).
  $
]

#proposition[
  Suppose $f in cal(L)^1(RR)$. Then for every
  $epsilon > 0$, there exists a step function $g$
  such that
  $norm(f - g)_1 < epsilon$.
]

#proof[
  First, find a simple function
  $h = sum_(k = 1)^n a_k chi_(A_k)$
  with $A_k in cal(L)$ (and $|A_k| < infinity$) such that
  $
  norm(h - f)_1 < epsilon / 2.
  $
  Since the $A_k$ are Lebesgue measurable,
  we can find open sets $G_k supset.eq A_k$
  such that
  $
    abs(G_k without A_k) < epsilon / (4n abs(a_k)).
  $
  Now each $G_k$ is a countable union of intervals, so
  we can find sets $E_k subset.eq G_k$
  which are each a finite union of intervals such that
  $
    abs(G_k without E_k) < epsilon / (4n abs(a_k)).
  $
  Therefore, we can bound
  $
    ||chi_(A_k) - chi_(E_k)||_1
    = ||chi_(G_k without A_k) + chi_(G_k without E_k)||_1
    <= abs(G_k without A_k) + abs(G_k without E_k)
    <= epsilon / (2n abs(a_k)).
  $
  So for the step function
  $g = sum_(k = 1)^n a_k chi_(E_k)$, we have
  $
    norm(h - g)_1
    <= sum_(k = 1)^n abs(a_k) dot.c epsilon / (2n abs(a_k))
    = epsilon / 2,
  $
  so $norm(f - g)_1 <= norm(f - h)_1 + norm(h - g)_1 < epsilon slash 2 + epsilon slash 2 = epsilon$.
]

#theorem[
  Suppose $f in cal(L)^1(RR)$. Then for every $epsilon > 0$,
  there exists a continuous function $g$ such that
  $norm(f - g)_1 < epsilon$. Moreover, $g$ can be
  chosen to be compactly supported.
]

#proof[
  Fix $epsilon > 0$, and choose a step
  function $h = sum_(k = 1)^n a_k chi_(I_k)$
  such that $norm(f - h)_1 < epsilon slash 2$.
  Note that for any $delta > 0$ and finite interval
  $I$, we can find a continuous
  $eta$ with
  $||eta - chi_I||_1 < delta$ and
  $eta = 0$ outside $I$ (for example, take
  $eta$ to be a trapezoid supported inside $I$). So
  for each $I_k$, we can find $g_k$ continuous
  such that $||g_k - chi_(I_k)||_1 < epsilon slash (2 abs(a_k) n)$ and
  $g_k = 0$ outside $I_k$. Then the
  function $g = sum_(k = 1)^n a_k g_k$ is continuous,
  and
  $
    norm(h - g)_1
    = norm(sum_(k = 1)^n a_k (g_k - chi_(I_k)))_1
    <= sum_(k = 1)^n a_k ||a_k - chi_(I_k)||_1
    <= epsilon / 2.
  $
  Therefore,  $norm(f - g)_1 <= norm(f - h)_1 + norm(h - g)_1 < epsilon$.
]

== Differentiation

#proposition("Markov's inequality")[
  Let $(X, cal(S), mu)$ be a measure space,
  and let $f in cal(L)^1(X, d mu)$. Then
  for every $c > 0$, we have
  $
    mu({x in X : abs(f(x)) >= c})
    <= norm(f)_1 / c.
  $
]

#proof[
  We can write
  $
    norm(f)_1
    = integral_X abs(f) thin d mu
    >= integral_({x : abs(f(x)) >= c}) abs(f) thin d mu
    >= integral_{x : abs(f(x)) >= c} c thin d mu
    = c mu({x : abs(f(x)) >= c}). #qedhere
  $
]

#theorem("Simple Vitali covering")[
  Suppose $I_1, dots, I_n subset.eq RR$ are open
  intervals. Then there exist
  $k_1, dots, k_m in {1, dots, n}$ such that
  $\{I_(k_j)\}_(j = 1)^m$ are disjoint and
  $
    union.big_(k = 1)^n I_k subset.eq union.big_(j = 1)^m 3 * I_(k_j),
  $
  where $3 * I$ denotes the interval with length
  $3 abs(I)$ about the same center as $I$.
]

#proof[
  Choose $I_(k_1)$ to be an interval of maximal length,
  and inductively choose $I_(k_(j + 1))$ to be an interval
  of maximal length among those disjoint from
  $I_(k_1), dots, I_(k_j)$. This procedure terminates
  since there are only finitely many $I_j$.
  Say we end up with the collection
  $\{I_(k_j)\}_(j = 1)^m$.
  
  The intervals $I_(k_j)$ are disjoint by construction.
  Now consider $I_ell$. Then
  $
    I_ell inter union.big_(j = 1)^m I_(k_j) != emptyset
  $
  since the procedure above terminated, so consider
  the smallest index $s$ such that
  $I_ell inter I_(k_s) != emptyset$.
  By the way we picked $I_(k_s)$, we must
  have $|I_ell| <= |I_(k_s)|$, hence
  $I_ell subset.eq 3 * I_(k_s)$.
]

#definition[
  Let $h : RR -> RR$ measurable.
  The _Hardy-Littlewood maximal function_ of $h$ is
  $
    h^*(x) := sup_(t > 0) 1 / (2 t) integral_(x - t)^(x + t) abs(h(s)) thin d s.
  $
]

#remark[
  We have the following:
  + If $|h(x)| <= c$, then $h^*(x) <= c$.
  + For $h = chi_([0, 1])$, one can check that
    $
      h^*(x) =
      cases(
        1 quad & "if" 0 < x < 1\,,
        1 slash 2 quad & "if" x = 0\, 1\,,
        1 slash (2x) quad & "if" x > 1\,,
        1 slash (2(1 - x)) quad & "if" x < 0
      ).
    $
    Note that $h^*$ need not be integrable, but
    $h^*$ is always measurable (see (3) below).
  + (Exercise)
    ${x in RR : h^*(x) > c}$ is open for every $c > 0$
    (i.e. $h^*$ is _lower semicontinuous_).
]

#theorem("Hardy-Littlewood maximal inequality")[
  Let $h in cal(L)^1(RR)$.
  Then for every $c > 0$,
  $
    |{x in RR : h^*(x) > c}|
    <= (3 norm(h)_1) / c.
  $
  In other words, $h^*$ is _weak-$L^1$_.
]

#proof[
  Fix $c > 0$. For all $x$ such that
  $h^*(x) > c$, we can find $t_x > 0$ such that
  $
    1 / (2 t_x) integral_(x - t_x)^(x + t_x) abs(h(s)) thin d s > c.
  $
  Let $E = {x : h^*(x) > c}$, and
  $F$ any compact subset of $E$. Now
  $F subset.eq union.big_(x in F) (x - t_x, x + t_x)$,
  so by the compactness of $F$ we can find a
  subcollection of intervals $I_1, dots, I_n$
  with $F subset.eq union.big_(k = 1)^n I_k$.
  By the Vitali covering lemma, we can choose disjoint
  $I_(k_j)$ such that
  $F subset.eq union.big_(j = 1)^m 3 * I_(k_j)$.
  Then
  $
    |I_(k_j)|
    < 1 / c integral_(I_(k_j)) abs(h(x)) thin d x
  $
  by construction, so
  $|F| <= sum_(j = 1)^m |3 I_(k_j)| = 3 sum_(j = 1)^m |I_(k_j)| <= 3 norm(h)_1 slash c$
  by the above bound and disjointness.
  Taking the supremum over $F subset.eq E$ compact,
  we get $|E| <= 3 norm(h)_1 slash c$.
]

#theorem("Lebesgue differentiation theorem")[
  Let $f in cal(L)^1(RR)$.
  For a.e. $x in RR$,
  $
    lim_(t arrow.br 0) 1 / (2t) integral_(x - t)^(x + t) abs(f(s) - f(x)) thin d s = 0.
  $
  The points for which the above limit holds are
  called the _Lebesgue points_ of $f$.
]

#proof[
  Let $delta > 0$, and choose continuous functions $h_k$
  such that
  $
    ||f - h_k||_1 < delta / (k 2^k).
  $
  Define $E_k = { x : |f - h_k| <= 1 slash k} inter { x : (f - h_k)^* <= 1 slash k }$, then
  $
    RR without E_k
    = { x : |f - h_k| > 1 slash k} union { x : (f - h_k)^* > 1 slash k}.
  $
  By Markov's inequality and the
  Hardy-Littlewood maximal inequality,
  $
    |{x : |f - h_k| > 1 slash k}|
    &<= k""||f - h_k||_1 = delta / (2^k), \
    |{x : (f - h_k)^* > 1 slash k}|
    &<= 3 k""||f - h_k||_1 = (3 delta) / (2^k),
  $
  so $|RR without E_k| <= delta slash 2^(k - 2)$.
  Thus for $E = inter.big_(k = 1)^infinity E_k$, we have
  $
    |RR without E| = abs(union.big_(k = 1)^infinity (RR without E_k))
    <= 4 delta.
  $
  We claim that for all $x in E$, the desired
  convergence holds: For any $k >= 1$,
  $
    1 / (2t) integral_(x - t)^(x + t) |f(s) - f(x)| thin d s
    &<= 1 / (2t) integral_(x - t)^(x + t) |f(s) - h_k (s)| thin d s
     1 / (2t) integral_(x - t)^(x + t) |h_k (s) - h_k (x)| thin d s \
    &quad quad quad
    "" + 1 / (2t) integral_(x - t)^(x + t) |h_k (x) - f(x)| thin d s \
    &<= (f - h_k)^*(x)
    + 1 / (2t) integral_(x - t)^(x + t) |h_k (s) - h_k (x)| thin d s \
    &quad quad quad "" + abs(h_k (x) - f(x)) \
    &<= 2 / k
    + 1 / (2t) integral_(x - t)^(x + t) abs(h_k (s) - h_k (x)) thin d s.
  $
  Now given $epsilon > 0$, choose $k$ large enough
  such that $1 slash k < epsilon$,
  and choose (by continuity of $h_k$)
  $tau > 0$ such that $|h_k (s) - h_k (x)| < 1 slash k$
  for all $s$ with $|s - x| < tau$.
  Then for all $t < tau$,
  $
    1 / (2t) integral_(x - t)^(x + t) |f(s) - f(x)| thin d s
    <= 2 / k + 1 / k
    = 3 / k < epsilon,
  $
  and so we get the desired convergence
  for $x in E$.
  Finally, let $A$ be the set on which the desired
  convergence does not hold. The above argument
  shows $A subset.eq RR without E$,
  so $|A| <= |RR without E| <= 4 delta$.
  As $delta$ was arbitrary, we get $|A| = 0$,
  so the desired convergence holds a.e.
]

#corollary[
  Let $f in cal(L)^1(RR)$. Then for a.e.
  every $x in RR$,
  $
    1 / (2t) integral_(x - t)^(x + t) f(s) thin d s
    limits(stretch(->))_(t arrow.br 0) f(x).
  $
]

#proof[
  At any Lebesgue point $x in RR$ of $f$,
  $
    abs(1 / (2t) integral_(x - t)^(x + t) (f(s) - f(x)) thin d s)
    <= 1 / (2t) integral_(x - t)^(x + t) abs(f(s) - f(x)) thin d s
    limits(stretch(->))_(t arrow.br 0) 0. #qedhere
  $
]

#theorem("Fundamental theorem of calculus I")[
  Let $f in cal(L)^1(RR)$ and define
  $
    g(x) := integral_(-infinity)^x f(s) thin d s.
  $
  If $f$ is continuous at $b in RR$, then
  $g$ is differentiable at $b$ and
  $g'(b) = f(b)$.
]

#proof[
  Write $g(x + t) - g(x) = integral_(-infinity)^(x + t) f(s) thin d s - integral_(-infinity)^x f(s) thin d s = integral_x^(x + t) f(s) thin d s$.
  By continuity,
  $
    1 / t integral_x^(x + t) |f(s) - f(x)| thin d s
    <= sup_({s : abs(s - x) <= abs(t)}) |f(s) - f(x)|
    limits(stretch(->))_(t -> 0) 0,
  $
  and therefore we have the convergence
  $
    (g(x + t) - g(x)) / t
    = 1 / t integral_x^(x + t) f(s) thin d s
    limits(stretch(->))_(t -> 0) f(x).
    #qedhere
  $
]

#theorem("Fundamental theorem of calculus II")[
  Let $f in L^1(RR)$ and define
  $
    g(x) := integral_(-infinity)^x f(s) thin d s.
  $
  Then $g$ is differentiable for a.e.
  $x in RR$, and $g'(x) = f(x)$ at such points.
]

#proof[
  For any Lebesgue point $x in RR$ of $f$, we have
  $
    abs((g(x + t) - g(x)) / t - f(x))
    &= abs(1 / t integral_x^(x + t) (f(s) - f(x)) thin d s) \
    &<= 1 / t integral_x^(x + t) abs(f(s) - f(x))
    thin d s
    <= 1 / t integral_(x - t)^(x + t) abs(f(s) - f(x)) thin d s
    limits(stretch(->))_(t arrow.br 0) 0.
  $
  The same limit holds for $t arrow.tr 0$
  (we get the integral from $x - t$ to $x$ instead).
]

#example[
  Does there exist a measurable set $E subset.eq RR$
  such that
  $
    abs(E inter [0, b])
    = b / 2
  $
  for every $0 <= b <= 1$? The answer is no. Suppose
  there were such a set $E$, and consider
  $
    g(b) = integral_0^b chi_E thin d s
    = abs(E inter [0, b]) = b / 2,
  $
  so $g'(b) = 1 slash 2$ for all $b$.
  But by the fundamental theorem of calculus,
  $g'(b) = chi_E (b) = 0$ or $1$ for a.e. $b in RR$,
  which is a contradiction.
]

#definition[
  Let $E subset.eq RR$ be measurable. The _density_
  of $E$ at $x in RR$ is
  $
    lim_(t arrow.br 0) 1 / (2t) abs(E inter (x - t, x + t)).
  $
]

#proposition[
  Let $E subset.eq RR$ be measurable. Then the
  density of $E$ is $1$ at a.e. $x in E$
  and $0$ at a.e. $x in.not E$.
]

#proof[
  First assume $|E| < infinity$, so
  $chi_E in cal(L)^1(RR)$. Then by the Lebesgue
  differentiation theorem,
  $
    1 / (2t) abs(E inter (x - t, x + t))
    = 1 / (2t) integral_(x - t)^(x + t) chi_E (s) thin d s
    limits(stretch(->))_(t arrow.br 0) chi_E (x)
  $
  for a.e. $x in RR$, which proves the result
  for $|E| < infinity$.

  If $|E| = infinity$, then
  write $E = union.big_(k = 1)^infinity (E inter (-k, k))$
  and apply the finite measure case, noting that
  a countable union of measure zero sets
  is still measure zero.
]
