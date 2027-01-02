---
_type: PltConcept
_label: "Optional Type System"
status: "learning"
tags:
  - "compiler implementation"
  - "type theory"
---

⭐ ***(compiler implementation, type theory)*** According to ${fref("/01-programming-language-theory/05-papers/pluggable-type-system.td")}, a type system that:
  1. Has **no effect on the run-time semantics** of the language.
  2. Does **not mandate type annotations** in the syntax.

  > Property #1 is much more stringent than #2: stripping all type annotations and turning off the type checker must leave execution **identical**. That rules out static overloading resolution, type-driven implicit conversions/coercions, and any runtime behavior or checks driven by static types.

  - It is the **only** way to extend a dynamically typed language with a static type system in a backward-compatible way (existing programs keep working unchanged).
  - Example: **Strongtalk** (optional type system for Smalltalk), mypy over Python.
