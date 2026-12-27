---
_type: PltConcept
_label: 'Recursive let'
phase: fref("/01-programming-language-theory/phases/phase-01-foundations-of-program-specification-and-semantics.td")
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'language feature/design'
  - 'syntax & grammar'
---

⭐ ***(language feature/design, syntax & grammar)*** A let form (e.g. `letrec` in Scheme) where the bound name is in scope within its own definition, enabling recursive and mutually recursive function definitions in a single binding block.

```scheme
(letrec ([fact (lambda (n)
                 (if (= n 0) 1 (* n (fact (- n 1)))))])
  (fact 5))
; => 120
```
