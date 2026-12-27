---
_type: PltConcept
_label: 'Constant'
journey: fref("/01-programming-language-theory/index.td")
status: 'mastered'
tags:
  - 'compiler implementation'
  - 'language feature/design'
  - 'program analysis'
  - 'semantics'
  - 'syntax & grammar'
---

⭐ ***(compiler implementation, language feature/design, program analysis, semantics, syntax & grammar)*** The token itself *is* the value-the parser can extract it directly without consulting any environment or performing computation

- Requires no evaluation or name lookup.
- Examples: `42`, `"hello"`, `true`, `3.14`.
- Also called: ${fref("/01-programming-language-theory/02-concepts/literal.td")}, *self-evaluating expression.*

⭐ ***(semantics, language feature/design, program analysis)*** (a.k.a **semantic constant**) A declaration that restricts mutability of a binding and/or its value.

- **Constant binding**: Name cannot be reassigned to a different reference (JavaScript `const`, Java `final`).
- **Constant value**: The underlying data cannot be modified (C++ `const`, Rust default).
- Some languages enforce both; others only one.
