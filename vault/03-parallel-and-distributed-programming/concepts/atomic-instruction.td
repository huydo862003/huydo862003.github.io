---
_type: ParallelDistProgConcept
_label: 'Atomic Instruction'
journey: fref("/03-parallel-and-distributed-programming/index.td")
status: 'learning'
tags:
  - 'parallel programming'
---

⭐ ***(parallel programming)*** A machine-level operation that executes indivisibly. From the perspective of any other thread or process, an atomic instruction either has not started or has fully completed; there is no observable intermediate state.

⭐ ***(parallel programming)*** Atomic instructions are the primitive building blocks for non-blocking concurrent algorithms. Common examples include read, write, Fetch-and-Add, Compare-and-Swap, and Load-Link/Store-Conditional.
