---
_type: PltConcept
_label: 'Union type retrofitted type system'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'type theory'
  - 'language feature/design'
---
⭐ ***(type theory, language feature/design)*** A union type added to a language whose type system was not originally designed for it: an untagged, ad-hoc combination of independent types (e.g., `A | B` in TypeScript), unlike ${fref("/01-programming-language-theory/02-concepts/sum-type.td")} where variants are tagged and defined together.

**Union type:** An **untagged**, **ad-hoc** combination of existing independent types (e.g., `(U mt node)`) - unlike ${fref("/01-programming-language-theory/02-concepts/sum-type.td")} (${fref("/01-programming-language-theory/02-concepts/algebraic-data-type.td")}) where ${fref("/01-programming-language-theory/02-concepts/type-variant.td")} are **tagged** and **defined together** as part of one type.
