---
_type: PltFlashcard
_label: "What is the main conclusion of Gilad Bracha's Pluggable Type Systems paper?"
concepts:
  - fref("/01-programming-language-theory/02-concepts/pluggable-type-system.td")
  - fref("/01-programming-language-theory/02-concepts/optional-type-system.td")
  - fref("/01-programming-language-theory/02-concepts/mandatory-type-system.td")
tags:
  - 'type theory'
  - 'compiler implementation'
---

::: flashcard{deck="Type Systems"}
What is the main conclusion of Gilad Bracha's *Pluggable Type Systems* paper?
=== key
The dichotomy between **statically typed** and **dynamically typed** languages is false and counterproductive. The real dichotomy is between **mandatory** and **optional** type systems:

1. Mandatory typing causes significant engineering problems.
2. Mandatory typing actually undermines security.
3. **Types should be optional**: runtime semantics must not depend on the static type system.
4. **Type systems should be pluggable**: multiple type systems for different needs.
:::
