---
_type: PltFlashcard
_label: 'What\'s the most popular semantic style today? why?'
concepts:
  - fref("/01-programming-language-theory/02-concepts/small-step-structural-operational-semantics-sos.td")
  - fref("/01-programming-language-theory/02-concepts/operational-semantics.td")
  - fref("/01-programming-language-theory/02-concepts/denotational-semantics.td")
  - fref("/01-programming-language-theory/02-concepts/axiomatic-semantics.td")
books:
  - fref("/01-programming-language-theory/01-books/01-types-and-programming-languages/03-part-i-untyped-systems/01-chapter-3-untyped-arithmetic-expressions.td")
---

::: flashcard{deck="08-Language Theory"}
What's the most popular semantic style today? why?
=== key
Of the three:

- Operational semantics.
- Denotational semantics.
- Axiomatic semantics.

Operational semantics is the most popular.

Originally, operational semantics was deemed inelegant, mathematically weak and often used for quick-and-dirty purposes only.

However, now it's popular because it's flexible and can address many aspects of programming languages that cannot be comfortably addressed by denotational semantics (concurrency) and axiomatic semantics (procedure).
:::
