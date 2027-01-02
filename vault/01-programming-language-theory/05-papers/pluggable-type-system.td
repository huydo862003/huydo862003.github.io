---
_type: PltPaper
authors:
  - 'Gilad Bracha'
date: '2004-10-27'
url: "https://bracha.org/pluggableTypesPosition.pdf"
phase: fref("/01-programming-language-theory/phases/phase-01-foundations-of-program-specification-and-semantics.td")
concepts:
  - fref("/01-programming-language-theory/02-concepts/pluggable-type-system.td")
  - fref("/01-programming-language-theory/02-concepts/mandatory-type-system.td")
  - fref("/01-programming-language-theory/02-concepts/optional-type-system.td")
flashcards:
  - fref("/01-programming-language-theory/03-flashcards/what-is-the-main-conclusion-of-gilad-brachas-pluggable-type-systems-paper.td")
tags:
  - "compiler implementation"
  - "type theory"
---

See some discussions around this: https://x.com/HSVSphere/status/2138374646965637324

---

Traditionally:
  - **Statically typed** programming languages enforces a static **${fref("/01-programming-language-theory/02-concepts/mandatory-type-system.td")}**.
  - **Implications**: These languages come with prebuilt types and rules of the type system.
    - Programmers will have to write legal programs around these rules.
    - Programmers are essentially tied to whatever the constraints the type system enforces.
  - Example: C/C++.

The idea posed here is **${fref("/01-programming-language-theory/02-concepts/optional-type-system.td")}**:
  - Informally, it's like a layer on top of the core language (syntax/runtime semantic). The optional (static) type system is not required.
  - Example: mypy over Python.

An **extension** to this idea is: **${fref("/01-programming-language-theory/05-papers/pluggable-type-system.td")}**
  - Arbitrary type systems can be optionally enforced on programs written in the language (simultaneously or sequentially).

-> The point of this paper is to advocate for **pluggable type systems**.

## Mandatory Typing Considered Harmful

**${fref("/01-programming-language-theory/02-concepts/mandatory-type-system.td")}s** are widespread in **mainstream programming languages**.

The common rationales for these type systems are software reliability & security.
  > The author argues the otherwise, citing **system complexity & brittleness**.
  >
  > Some thoughts:
  > - Brittleness means a small intended change may require rewriting a large part of the program.
  > - Brittleness happens when the type system is too rigid and not expressive enough.
  > But is it an inherent property of **mandatory type systems**?

Acknowledged advantages of ${fref("/01-programming-language-theory/02-concepts/mandatory-type-system.td")}:
  - **Machine-checkable documentation**.
  - **Conceptual framework** to model problems.
  - Error detection.
  - Typed information for optimization.

Disadvantages of ${fref("/01-programming-language-theory/02-concepts/mandatory-type-system.td")} are not acknowledged as advantages:
  - Constrained language expressiveness.
    > Technically, most programming languages are **Turing-complete** expressiveness-wise.
    > However, on the other hand, ${fref("/01-programming-language-theory/02-concepts/mandatory-type-system.td")} does **limit** the number of **legal programs**.
  - Brittleness:
    - Type systems become basis for security/optimization.
    - If a type system fails to hold, it would defeat everything that assumes it.
    > While I find this point kind of over-exaggerating, but I think what it means is that once you optimized for a type system, it's hard to switch to another.
    - The authors clarify further on "type systems failing":
      > - Real type systems are too complex to be proven sound and complete.
      > - Often, simplification are made during formalization of the type systems, so correctness may be compromised.
      > - Implementations may have bugs.

## Optional Type Systems

Except for performance, the other advantages of static types can be had without the disadvantages of mandatory typing via an **optional type system**, defined as one that:

1. Has **no effect on the run-time semantics** of the language.
2. Does **not mandate type annotations** in the syntax.

> Property #1 is much more stringent than #2: stripping all type annotations and turning off the type checker must leave execution **identical**.
> This rules out static overloading resolution, type-driven implicit conversions/coercions, and any runtime behavior or checks driven by static types.

- **Optional type system** is the **only** way to extend a dynamically typed language with a static type system in a backward-compatible way (existing programs keep working unchanged).
  - Example: **Strongtalk** (optional type system for Smalltalk), mypy over Python.

### Performance Counterpoint

One of the main reasons people use statically typed languages is performance, but the author argues:

> Rebuttal to the "mandatory types are needed for performance" argument:
>
>  - **Dynamic dispatch is competitive**: in OOP, method dispatch is the dominant operation. With heavy optimization (e.g., inline caching), dynamically typed dispatch is competitive with the vtable-based dispatch used in statically typed OOP languages in most applications.
>  - **Performance itself is often overstated**: for a wide range of applications, raw performance is not enough to justify the constraints of mandatory typing.
>  - **Caveat**: this does not hold universally, especially in numeric applications with large vectors or matrices (where memory layout and unboxed primitives matter).

### Excluded Constructs

Common constructs **excluded** by property #1 (dynamic semantics independent of types):
  1. **Public fields**:
    - Without knowing the object's type in advance, you can't access fields directly by offset.
    - Access must go through a dynamic lookup (essentially a method call).
  2. **Class-based encapsulation**:
    - Example: `c.secret` inside
      ```java
      class C {
        private int secret;
        public int expose(C c) {
          return c.secret;
        }
      }`
      ```
      is disallowed because checking access without static types would require a costly dynamic check.
    - Languages use **object-based encapsulation** instead (as in Smalltalk or Self).
  3. **Static type-based overloading**: e.g., having both `draw(Cowboy c)` and `draw(Shape s)` in the same class is disallowed because there is no static type info at the call site to pick between them.

> Bracha argues these exclusions are a **benefit, not a limitation**: optional typing forces a simpler, more minimalist language design.
>
> - **Public fields**:
>   - Break encapsulation and representation independence (callers depend on internal layout).
>   - Prevent invariant enforcement or side effects on read/write.
>   - Make debugging/interception harder.
>   - Weaken polymorphism since subclasses can't override a field.
> - **Static overloading**: makes call resolution depend on static types (subtle and surprising with subtyping/coercions), hurts readability since the target method isn't obvious from the name alone, and breaks when static types are erased or optional.
> - **Object-based vs class-based encapsulation**: class-based encapsulation relies critically on complex, fragile typecheckers and verifiers.
>
>   Object-based encapsulation can be enforced by a **context-free grammar** alone, and parsers are far better understood and less buggy than typecheckers.

### Language Evolution & Modularity

- Language complexity tends to grow exponentially with features because features interact with one another.

  Normally there is a **circular dependency**:

  - The type system depends on the language (kind of?).
  - *And* the language's semantics depend on the type system (casts, overloading, accessibility).

  -> Eliminating the reverse dependency (semantics depending on types) makes the language more modular and easier to evolve.

- **Independent evolution**:
  - The type system can evolve faster than the language.
  - Previously untypeable programs can become type-checkable while being guaranteed to run the exact same way as before.

### Lambda Calculus & Optional Type System

- The most common theoretical models of programming languages already use optional typing.
  - In typed $\lambda$-calculi, evaluation rules do **not** depend on typing rules; they almost always share the evaluation rules of the **untyped $\lambda$-calculus**.
  - The type system only serves to reject programs whose derivations might (or might not) "fail".

## Toward Pluggable Types

Once the **runtime semantics** are _independent_ of the **type system**, type systems can be treated as **plug-ins**:

  - A program can have **zero, one, or many** type systems enabled at the same time, each suited to a different purpose.
  - A wide range of static analyses can be cast as type systems (e.g., **aliasing**, **ownership**, **information flow**, as well as traditional types).
  - It is impractical to bake all of these into a single mandatory language, which is why most stay as exotic research projects.
  - With a general plug-in framework, programmers can opt into specialized analyses that integrate cleanly with their code.

> Real-world parallel in **C++**: not strictly pluggable type systems (since C++ still has mandatory typing and runtime semantics coupled to types), but we can see the same trend of **opt-in safe subsets/extra static checks** layered on top of an existing language:
>
> - **C++ Profiles** (Stroustrup/Sutter): opt-in rule sets enforcing extra static checks (e.g., bounds, type, lifetime) on selected scopes.
> - **C++ Core Guidelines / Lifetime Profile**: annotation- and analyzer-based lifetime/aliasing checks (implemented in tools like Clang and MSVC).
> - **Safe C++** (Sean Baxter / Circle): an opt-in subset adding Rust-style borrow checking and ownership rules.
> - **Clang Thread Safety Analysis** (`-Wthread-safety`) and **MSVC SAL annotations**: opt-in annotation-driven static analyses for concurrency and contracts.

### Open Research Problem: How to integrate multiple type systems?

- One approach: treat **types as metadata** via user-defined annotations attached to the program's AST (as supported in Java and C#).
- Tools can then independently choose which metadata to display, how to display it, and which checks to run on it.

Challenges with the metadata/annotation approach:

- **Incomplete AST coverage**: mainstream languages don't conveniently allow attaching metadata to every node of the AST.
- **Syntactic clutter**: with plain ASCII editors, every annotation from every type system is shown inline all at once, quickly drowning the actual code (unlike a richer editor that could toggle/filter annotations per type system):

  ```java
  @ThreadSafe
  @NonNull @ReadOnly @Owned
  List<@NonNull @Tainted String> process(@NonNull @Borrowed @GuardedBy("lock") Map<String, Object> ctx)
  ```
- **Namespace & version management**: annotations from different analyzers need clean scoping and versioning.

## Type Inference Is to Type Checking as Type Checking Is to Execution

| Relationship | Lower layer (must not depend on upper) | Upper layer (should be optional) |
|---|---|---|
| **Type Checking -> Execution** | Runtime execution | Static type checking |
| **Type Inference -> Type Checking** | Type checking (the type system) | Type inference |

- Type inference should be **optional**, just like type checking: Mandating type inference in a "soft" type system repeats the same mistake as mandating static type checking in a language.
- **Why mandatory inference hurts**:
  - It restricts the **expressiveness** of the type system (just as mandatory type checking restricts the executable language).
  - Making the type system depend on the inference mechanism adds **brittleness and complexity** (just as making runtime semantics depend on the type checker does).

- **Classic example**: **Hindley-Milner** (used in ML) cannot support **polymorphic recursion** because doing so makes full type inference undecidable.

- **Better approach**: implement type inference as a **separate IDE tool** invoked on demand, so programmers can get inferred annotations without constraining the type system itself.

- **Pluggable type inference**: once the type system no longer depends on the inferencer:
  - Inferencers **don't have to be sound**; they can use **heuristics** (e.g., inferring types from variable names) that occasionally fail.
  - Multiple inferencers using different techniques can coexist, and developers choose whichever fits the task.

> Clarification: this is about **global/mandatory type inference** (like Hindley-Milner) constraining the type system itself, not forbidding simple local propagation.
>
> - Without global inference, a checker verifies local rules bottom-up from explicit annotations (e.g., `let y = f(x)` gets `Bool` from `f: Int -> Bool` without needing to annotate every intermediate sub-expression).
> - Decoupling means the **type system** stays expressive (e.g., allowing polymorphic recursion with explicit annotations), while **inferencers** (including unsound heuristics or IDE quick fixes) can propose annotations that the checker then verifies or rejects.

## Related Work

- **Common Lisp**: syntactically optional type annotations used to guide optimizations, but **unchecked** and able to affect semantics (wrong annotations can cause unpredictable behavior).
- **Soft typing** (Scheme, `[CF91]`; Erlang, Marlow & Wadler `[MW97]`): optional typing coupled with a type inference system that was not truly optional with respect to the type checker.
- **Cecil** (`[Lit98, Lit03]`): explored ideas similar to Strongtalk.
- **JavaScript** (`[AD02]`): proposed optional type system.
- **Meijer & Drayton** (`[MD04]`): explored combining static and dynamic typing, but remained based on mandatory type systems.

## Conclusions

The dichotomy between **statically typed** and **dynamically typed** languages is false and counterproductive.

The real dichotomy is between **mandatory** and **optional** type systems.

1. Mandatory typing causes significant engineering problems.
2. Mandatory typing actually undermines security.
3. **Types should be optional**: runtime semantics must not depend on the static type system.
4. **Type systems should be pluggable**: multiple type systems for different needs.
