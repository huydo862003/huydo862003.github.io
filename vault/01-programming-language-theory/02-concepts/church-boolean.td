---
_type: PltConcept
_label: 'Church boolean'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'lambda calculus'
  - 'semantics'
---

⭐ ***(lambda calculus, semantics)*** The lambda-calculus encoding of booleans: $\text{tru} = \lambda f.\ \lambda s.\ f$ and $\text{fls} = \lambda f.\ \lambda s.\ s$, representing `if-then-else` as function application.

Encoding:

- $\text{tru} = \lambda f.\ \lambda s.\  f$
- $\text{fls} = \lambda f.\ \lambda s.\ s$
