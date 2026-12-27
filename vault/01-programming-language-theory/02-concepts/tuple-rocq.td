---
_type: PltConcept
_label: 'Tuple rocq'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'type theory'
  - 'language feature/design'
---

⭐ ***(type theory, language feature/design)*** Multiple fields inside a constructor.

```coq
Inductive nybble : Type :=
	| bits (b1 b2 b3 b4 : bit)
```
