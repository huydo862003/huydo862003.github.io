---
_type: PltConcept
_label: 'Call by name'
journey: fref("/01-programming-language-theory/index.td")
status: 'mastered'
tags:
  - 'language feature/design'
  - 'semantics'
---

⭐ ***(language feature/design, semantics)*** An evaluation strategy that is ${fref("/01-programming-language-theory/02-concepts/normal-order.td")} but ${fref("/01-programming-language-theory/02-concepts/beta-reduction.td")} inside ${fref("/01-programming-language-theory/02-concepts/lambda-abstraction.td")} is not allowed.

⭐ ***(language feature/design, semantics)*** In pure lambda calculus, **call-by-name** is defined by the following rules:

- $\displaystyle \frac{t_1 \to t_1'}{t_1\ t_2 \to t_1'\ t_2}$
- $(\lambda x.\ t_1)\ t_2 \to [x \to t_2] t_1$
