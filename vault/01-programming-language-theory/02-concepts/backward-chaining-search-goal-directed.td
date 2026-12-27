---
_type: PltConcept
_label: 'Backward chaining search goal directed'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'logic'
  - 'proof/reason technique'
  - 'data structure & algorithm'
---

⭐ ***(logic, proof/reason technique)*** A search strategy for a ${fref("/01-programming-language-theory/02-concepts/derivation.td")} of some ${fref("/01-programming-language-theory/02-concepts/judgment.td")} that starts from the desired Judgment as the initial goal, picks a rule at each step with the conclusion as the current goal, adds its premises as subgoals into a queue & continues until all subgoals are ${fref("/01-programming-language-theory/02-concepts/axiom.td")}s.

⭐ ***(data structure & algorithm)*** ${fref("/01-programming-language-theory/02-concepts/goal-directed.td")} search: an algorithm that is aware of its goal and uses it to guide each step - backward chaining search is goal-directed because it starts from the desired conclusion and works backwards.
