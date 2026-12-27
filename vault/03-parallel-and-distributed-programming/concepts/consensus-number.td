---
_type: ParallelDistProgConcept
_label: 'Consensus Number'
journey: fref("/03-parallel-and-distributed-programming/index.td")
status: 'learning'
tags:
  - 'parallel programming'
depends_on:
  - fref("/03-parallel-and-distributed-programming/concepts/consensus-problem.td")
---

⭐ ***(parallel programming)*** The maximum number of processes for which a given synchronization primitive can solve the consensus problem in a wait-free manner. Defined by Herlihy's hierarchy.

⭐ ***(parallel programming)*** Examples: Read/write registers have consensus number 1. Fetch-and-Add and Fetch-and-Set have consensus number 2. Compare-and-Swap and Load-Link/Store-Conditional have consensus number ∞, making them universal.
