---
_type: PltConcept
_label: 'Beta reduction beta redex reducible expression'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'lambda calculus'
  - 'semantics'
  - 'syntax & grammar'
---

⭐ ***(lambda calculus, semantics)*** The act of reducing a ${fref("/01-programming-language-theory/02-concepts/beta-redex-reducible-expression.td")} by substituting the redex's argument into its function body.

⭐ ***(lambda calculus, syntax & grammar)*** A ${fref("/01-programming-language-theory/02-concepts/beta-redex-reducible-expression.td")} is a term of the form $(\lambda x.\ t_1)\ t_2$ - a lambda abstraction applied to an argument - which can be reduced by substituting $t_2$ for $x$ in $t_1$.
