---
_type: PltConcept
_label: 'Autoboxing'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'language feature/design'
  - 'runtime'
  - 'semantics'
---

⭐ ***(language feature/design, runtime, semantics)*** The implicit conversion of a primitive value to its corresponding wrapper/object type (and vice versa), performed automatically by the language runtime when an operation expects the object type.

Example:

```tsx
const primNum: number = 3;

console.log(
	primNum.toString() // primNum is implicitly converted to `Number`
);
```
