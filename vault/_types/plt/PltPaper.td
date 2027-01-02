---
_type: schema
_extends: Paper
properties:
  phase:
    type: Phase?
  tags:
    type: list['compiler implementation' | 'design philosophy' | 'language philosophy' | 'language theory' | 'logic & tools' | 'other mathematics' | 'programming language basic' | 'proof technique' | 'pure lambda calculus' | 'rocq programming language' | 'semantics' | 'set theory & relation' | 'simply-typed lambda calculus' | 'type theory']?
  concepts:
    type: list[PltConcept]?
  flashcards:
    type: list[PltFlashcard]?
---
