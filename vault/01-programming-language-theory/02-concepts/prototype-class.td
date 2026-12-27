---
_type: PltConcept
_label: 'Prototype class'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'programming paradigm'
  - 'language feature/design'
---

⭐ ***(programming paradigm)*** Create a prototype object that contains all the shared methods and default properties.

⭐ ***(language feature/design)*** When you need an instance, create a new empty object and link it to that prototype so it delegates property lookups there.

⭐ ***(programming paradigm)*** Add a factory function or constructor that creates these linked objects and initializes their individual properties.

⭐ ***(language feature/design)*** For ${fref("/01-programming-language-theory/02-concepts/inheritance.td")}, create a child prototype that itself delegates to the parent prototype, forming a chain.

⭐ ***(programming paradigm)*** Instances of the child delegate to the child prototype, which in turn delegates to the parent prototype, giving access to methods from both.
