---
_type: PltConcept
_label: 'Cascading/Sequential let'
phase: fref("/01-programming-language-theory/phases/phase-01-foundations-of-program-specification-and-semantics.td")
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'language feature/design'
  - 'syntax & grammar'
---

⭐ ***(language feature/design, syntax & grammar)*** A let form (e.g. `let*` in Scheme) where each binding is in scope for all subsequent bindings in the same block, allowing later bindings to refer to earlier ones.

```scheme
(let* ([x 1]
       [y (+ x 1)]   ; sees x bound to 1
       [z (+ y 1)])  ; sees y bound to 2
  z)
; => 3
```
