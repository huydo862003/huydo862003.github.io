---
_type: PltFlashcard
_label: 'What\'s the difference between reflexivity and simpl in rocq?'
concepts:
  - fref("/01-programming-language-theory/02-concepts/proof-by-simplification.td")
books:
  - fref("/01-programming-language-theory/01-books/03-software-foundations/01-logical-foundations/01-chapter-1-basics-functional-programming-in-rocq/index.td")
---

::: flashcard{deck="14-Rocq Programming Language"}
What's the difference between reflexivity and simpl in rocq?
=== key
`reflexivity` performs more simplification than `simpl`.

- `simpl` lazily unfolds the terms and does not finish the proof.
- `reflexivity` eagerly unfolds the terms then finishes the proof.
:::
