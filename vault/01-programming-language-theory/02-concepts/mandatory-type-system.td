---
_type: PltConcept
_label: "Mandatory Type System"
status: "learning"
tags:
  - "compiler implementation"
  - "type theory"
---

⭐ ***(compiler implementation, type theory)*** According to ${fref("/01-programming-language-theory/05-papers/pluggable-type-system.td")}, a type system that is **enforced by the language** and cannot be bypassed:
  - Programs come with prebuilt types and typing rules; programmers must write legal programs around them.
  - Often coupled with the language's **syntax** and **run-time semantics** (and used as a basis for optimization and security).
  - Contrasted with ${fref("./optional-type-system.td")}. Example: C/C++.
