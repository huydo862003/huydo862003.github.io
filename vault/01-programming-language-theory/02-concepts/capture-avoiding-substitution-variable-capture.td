---
_type: PltConcept
_label: 'Capture avoiding substitution variable capture'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'lambda calculus'
  - 'semantics'
---
⭐ ***(lambda calculus, semantics)*** A substitution $[s/x]$ that avoids capturing free variables: when substituting $s$ for $x$ in $\lambda y. t$, the bound variable $y$ is renamed if $y \in FV(s)$, ensuring no free variable of $s$ becomes accidentally bound.

Rules in ${fref("/01-programming-language-theory/02-concepts/pure-untyped-lambda-calculus.td")}:

- $[x\to s]x = s$
- $[x\to s ]y = y\ \text{if}\ x \neq y$
-
$$
\begin{gathered}
[x\to s]\lambda y.\ t = \begin{cases} \lambda y.\ [x\to s]t & \text{if}\ y \neq x \land y \notin FV(s) \\ \lambda y.\ t & \text{if}\ y = x \end{cases}
\end{gathered}
$$

- $[x \to s](t_1\ t_2) = [x \to s]t_1\ [x \to s]t_2$
- ${fref("/01-programming-language-theory/01-books/02-practical-foundations-for-programming-languages/index.td")} 's notation

    A substitution $[b / x]$ is a ${fref("/01-programming-language-theory/02-concepts/partial-function.td")} on the set of ${fref("/01-programming-language-theory/02-concepts/abstract-syntax-tree-ast.td")}s $\mathcal{A}$. Given the set of variables $\mathcal{X}$ and an AST $a \in \mathcal{A}$:

  - If $a = x \in \mathcal{X}$ then $[b/x]a = b$.
  - If $a = y \in \mathcal{X}$ and $y \neq x$ then $[b/x]y = y$.
  - $[b/x]o(\vec{x}_1.a_1; \ldots; \vec{x}_n.a_n) = o(\vec{x}_1.a'_1; \ldots; \vec{x}_n.a'_n)$, where for each $1 \leq i \leq n$, we require that $\vec{x}_i \notin b$, and we set $a'_i = [b/x]a_i$ if $x \notin \vec{x}_i$, and $a'_i = a_i$ otherwise.
