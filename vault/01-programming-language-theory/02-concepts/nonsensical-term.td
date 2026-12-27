---
_type: PltConcept
_label: 'Nonsensical term'
journey: fref("/01-programming-language-theory/index.td")
status: 'mastered'
tags:
  - 'semantics'
  - 'syntax & grammar'
---

⭐ ***(semantics, syntax & grammar)*** A syntactically valid term that matches no evaluation rule and is not a value, arising when operators are applied to arguments of the wrong kind (e.g., $\text{succ}\ \text{tru}$ in the untyped calculus of booleans and numbers).

Example: In the ${fref("/01-programming-language-theory/02-concepts/untyped-calculus-of-booleans-and-numbers.td")}, the followings are nonsensical:

- $\text{succ}\ \text{tru}$
- $\text{if}\ 1\ \text{then}\ ...$
