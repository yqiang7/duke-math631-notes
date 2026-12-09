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

// == Total Variation
//
// == Decomposition Theorems
//
// == Measures on $RR$
