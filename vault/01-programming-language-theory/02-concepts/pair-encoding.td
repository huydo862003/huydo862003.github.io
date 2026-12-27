---
_type: PltConcept
_label: 'Pair encoding'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'lambda calculus'
  - 'semantics'
---

⭐ ***(lambda calculus, semantics)*** The lambda-calculus encoding of ordered pairs: $\text{pair} = \lambda f.\ \lambda s.\ \lambda t.\ t\ f\ s$, with $\text{fst}$ and $\text{snd}$ projecting by applying to $\text{tru}$ and $\text{fls}$ respectively.

Encoding:

- $\text{pair} = \lambda f.\ \lambda s.\ \lambda t.\ t\ f\ s$
- $\text{fst} = \lambda p.\ p\  \text{tru}$
- $\text{snd} = \lambda p.\ p\ \text{fls}$
