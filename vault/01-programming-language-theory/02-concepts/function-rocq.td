---
_type: PltConcept
_label: 'Function rocq'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'proof/reason technique'
  - 'language feature/design'
---
⭐ ***(proof/reason technique, language feature/design)*** In Rocq, recursive functions are defined with `Fixpoint`; Rocq's termination checker ensures all recursion is structurally decreasing.

Use the `Fixpoint` definition. For example:

```coq
Fixpoint even (n : nat) : bool :=
	match n with
		| O => true
		| S O => false
		| S (S n') => even n'
	end.
```
