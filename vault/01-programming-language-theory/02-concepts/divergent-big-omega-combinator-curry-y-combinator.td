---
_type: PltConcept
_label: 'Divergent big omega combinator curry y combinator'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'lambda calculus'
  - 'semantics'
---

⭐ ***(lambda calculus, semantics)*** Formula: $\Omega = (\lambda x.\ x\ x)\ (\lambda x.\ x\ x)$

⭐ ***(lambda calculus, semantics)*** The ${fref("/01-programming-language-theory/02-concepts/curry-y-combinator.td")} satisfies $\text{fix}\ g = g\ (\text{fix}\ g)$, enabling general recursion; unlike $\Omega$ which always diverges, $\text{fix}\ g$ only diverges if $g$ does not consume its argument.
