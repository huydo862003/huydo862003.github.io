---
_type: PltFlashcard
_label: 'What\'s special about the church encoding of numbers and lists?'
concepts:
  - fref("/01-programming-language-theory/02-concepts/church-numeral.td")
books:
  - fref("/01-programming-language-theory/01-books/01-types-and-programming-languages/03-part-i-untyped-systems/03-chapter-5-the-untyped-pure-lambda-calculus.td")
---

::: flashcard{deck="12-Pure Lambda Calculus"}
What's special about the church encoding of numbers and lists?
=== key
- Both have a base value:
  - Number: 0.
  - List: Empty list.
- Both have an operation to "step" up a value that can cover the whole value universe of the type:
  - Number: +1.
  - List: cons with a value.
- With this, we can encode numbers and lists as:
  - Number: $\lambda a.\ \lambda z.\ a\ (a\ (a\ ...\ z))$.
    - $a$ stands for increment.
    - $z$ stands for zero.

        -> A number $n$ roughly means applying increment $n$ times to zero.

  - List: $\lambda c.\ \lambda l.\ c\ e_0\ (c\ e_1\ (c\ e_2 \ ...\ l))$ .
    - $c$ stands for cons.
    - $l$ stands for empty list.

        -> A list roughly means applying cons with a value $n$ times to the empty list.
:::
