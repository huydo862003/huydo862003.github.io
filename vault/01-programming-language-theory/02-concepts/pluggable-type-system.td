---
_type: PltConcept
_label: "Pluggable Type System"
status: "learning"
tags:
  - "language feature/design"
  - "type theory"
---

⭐ ***(language feature/design, type theory)*** According to ${fref("/01-programming-language-theory/05-papers/pluggable-type-system.td")}, an extension of ${fref("./optional-type-system.td")} where **runtime semantics are independent of the type system**, allowing type systems to be treated as **plug-ins**:
  - A program can have **zero, one, or many** type systems enabled simultaneously or sequentially, each suited to a different purpose (e.g., traditional types, aliasing, ownership, information flow).
  - Tradeoff: decoupling semantics from typing makes the language more modular, but allows constructs that are hard or impossible to type check soundly (e.g., `eval`, heavy metaprogramming); individual checkers can reject, approximate, or ignore them.
