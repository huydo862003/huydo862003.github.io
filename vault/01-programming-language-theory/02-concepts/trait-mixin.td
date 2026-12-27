---
_type: PltConcept
_label: 'Trait mixin'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'programming paradigm'
  - 'language feature/design'
---

⭐ ***(programming paradigm, language feature/design)*** Note: Trait in this sense is different from Rust’s traits.

- Mixin: A ${fref("/01-programming-language-theory/02-concepts/class-extension.td")} that does not get bound to a specific superclass. Effectively, it’s a class-extension function that transforms some specific classes into other classes. Because the mixin generally assume the class to conform to an interface, this encourages good abstractions.
- Trait: A generalization of mixins, in that multiple extensions are applied at once, with a well-define conflict resolution.
