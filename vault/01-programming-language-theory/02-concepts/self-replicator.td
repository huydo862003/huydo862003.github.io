---
_type: PltConcept
_label: 'Self-replicator'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'lambda calculus'
  - 'semantics'
---

⭐ ***(lambda calculus, semantics)*** A term built using a ${fref("/01-programming-language-theory/02-concepts/fixed-point-combinator.td")} to define a recursive function without explicit recursion in the lambda calculus.

Example:

$$
\text{fibo} = \text{fix}\ \lambda f.\ \lambda n.\ \text{if}\ n = 0\ \text{or}\ n = 1\ \text{then}\ 1\ \text{else}\ (f\ (n - 1)) + (f\ (n - 2))
$$
