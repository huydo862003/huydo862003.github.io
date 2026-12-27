---
_type: PltConcept
_label: 'Sum type union type'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'type theory'
  - 'language feature/design'
---

⭐ ***(type theory, language feature/design)*** An algebraic datatype with **multiple ${fref("/01-programming-language-theory/02-concepts/type-variant.td")}**s combined via "or" - a value is **one of** the variants, each with its own **${fref("/01-programming-language-theory/02-concepts/constructor-tag.td")}** (e.g., `BT = mt | node`).

⭐ ***(language feature/design, type theory)*** A ${fref("/01-programming-language-theory/02-concepts/union-type.td")} is an untagged, ad-hoc combination of existing independent types (e.g., TypeScript's `A | B`), unlike a sum type where variants are **tagged** and **defined together** as one algebraic type.
