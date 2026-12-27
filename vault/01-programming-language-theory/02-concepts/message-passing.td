---
_type: PltConcept
_label: 'Message passing'
journey: fref("/01-programming-language-theory/index.td")
status: 'mastered'
tags:
  - 'concurrency theory'
  - 'design principle'
  - 'programming paradigm'
---

⭐ ***(concurrency theory, design principle, programming paradigm)*** A style of inter-object or inter-process communication where behavior is invoked by sending named messages rather than calling methods directly, decoupling sender from receiver.

```scheme
(define msg (obj name . args)
	((obj name) args))
```
