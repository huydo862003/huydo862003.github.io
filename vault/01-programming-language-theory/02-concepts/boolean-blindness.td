---
_type: PltConcept
_label: 'Boolean blindness'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'design principle'
  - 'type theory'
---

⭐ ***(design principle, type theory)*** The information loss that occurs when a richer structural type is collapsed to a boolean - once you have a `bool`, the witness that produced it is discarded, forcing later code to re-derive what was already known.

-> The boolean discards it; you must later \"remember\" what it meant.

- Elaboration
  - Constructive types preserve the witness; booleans erase it.
  - When you compute `isZero n`, you learn one bit.
  - But you had richer information-the structure of `n`.

    -> The boolean discards it; you must later "remember" what it meant.

    -> As Robert Harper puts it: to use a boolean you must know its provenance, but you've blinded yourself by reducing information to a bit.

- Example
  - Boolean approach (blind)

        ```
        f = if isZero n then y else f (pred n)
        ```

        -> Information is collapsed to a bit, branched, then had to recover what you lost - `pred` must re-check that `n` is non-zero.

  - Constructive approach (witnessing)

        ```
        f = case n of
          Zero   -> y
          Succ m -> f m
        ```

        The pattern match *is* the proof of non-zero-ness. The witness `m` is the predecessor-extracted, not recomputed.
