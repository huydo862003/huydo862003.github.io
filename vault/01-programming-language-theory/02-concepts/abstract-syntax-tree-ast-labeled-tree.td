---
_type: PltConcept
_label: 'Abstract syntax tree ast labeled tree'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'syntax & grammar'
---

⭐ ***(syntax & grammar)*** According to ${fref("/01-programming-language-theory/01-books/02-practical-foundations-for-programming-languages/index.td")} , a tree representation of a term's essential structure (not necessarily a program), omitting superficial syntactic details like parentheses, delimiters, and keywords. Can be of some specified Sorts.

Structure-wise, an ordered tree whose:

- Leaves are Variables/Operators.
- Internal nodes are Operators.
- Operators have ${fref("/01-programming-language-theory/02-concepts/actual-parameter-argument.td")}s as children.
