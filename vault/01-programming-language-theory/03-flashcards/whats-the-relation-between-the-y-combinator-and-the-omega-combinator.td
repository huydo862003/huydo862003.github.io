---
_type: PltFlashcard
_label: 'What\'s the relation between the y-combinator and the omega combinator?'
concepts:
  - fref("/01-programming-language-theory/02-concepts/divergent-big-omega-combinator.td")
books:
  - fref("/01-programming-language-theory/01-books/01-types-and-programming-languages/03-part-i-untyped-systems/03-chapter-5-the-untyped-pure-lambda-calculus.td")
---

::: flashcard{deck="12-Pure Lambda Calculus"}
What's the relation between the y-combinator and the omega combinator?
=== key
The small omega combinator:

$$
\omega = \lambda x.\ x\ x
$$

The big omega combinator:

$$
\Omega = (\lambda x.\ x\ x)
\ (\lambda x.\ x\ x)
$$

The Y-combinator:

$$
Y = \lambda f.\ (\lambda x.\ f\ x\ x)\ (\lambda x.\ f\ x\ x)
$$

Some similarities in structure:

- Each term in the Y-combinator's body is a slightly modified version of the small omega combinator - $\lambda x.\ f\ x\ x$ vs $\lambda x.\ x\ x$.
- Self-application pattern.
:::
