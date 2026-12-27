---
_type: PltConcept
_label: 'Object pattern'
phase: fref("/01-programming-language-theory/phases/phase-01-foundations-of-program-specification-and-semantics.td")
journey: fref("/01-programming-language-theory/index.td")
status: 'mastered'
tags:
  - 'programming paradigm'
---

⭐ ***(programming paradigm)*** An encapsulation pattern using closures: an object is a dispatch function that takes a message name and returns the corresponding operation, with its state captured in the enclosing `let` bindings.

```scheme
(define o
	(let ([prop1 (...)]
				[prop2 (...)])
		(lambda (m)
			(case m
				[(first) (lambda () prop1)]
				[(second) (lambda () prop2)])))
```
