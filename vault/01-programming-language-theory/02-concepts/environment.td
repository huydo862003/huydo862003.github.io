---
_type: PltConcept
_label: 'Environment'
phase: fref("/01-programming-language-theory/phases/phase-01-foundations-of-program-specification-and-semantics.td")
journey: fref("/01-programming-language-theory/index.td")
status: 'mastered'
tags:
  - 'compiler implementation'
  - 'lambda calculus'
  - 'runtime'
  - 'semantics'
---

⭐ ***(compiler implementation, lambda calculus, runtime, semantics)*** (${fref("/01-programming-language-theory/02-concepts/lambda-calculus.td")}, Semantics) A finite map from variables to values, used to track substitutions during evaluation.

- Written as: `\{x ↦ 5, y ↦ 3\}` or `[x := 5, y := 3]`.
- Extended when entering a function body: `env[x ↦ v]`.
- Consulted when evaluating a variable: `env(x)`.
