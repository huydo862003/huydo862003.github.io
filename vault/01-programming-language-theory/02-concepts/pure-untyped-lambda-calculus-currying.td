---
_type: PltConcept
_label: 'Pure untyped lambda calculus currying'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'lambda calculus'
  - 'language feature/design'
---
⭐ ***(lambda calculus, language feature/design)*** The technique of encoding multi-argument functions as a sequence of single-argument lambda abstractions in pure untyped lambda calculus, so that $f(x, y)$ becomes $(\lambda x.\ \lambda y.\ \ldots)\ x\ y$.

$$
\begin{array}{l r c l}
\textbf{term} \\
t & ::= & & x           \\
&    & & \lambda x.\ t\\
&    & & t\ t
\\ \\
\textbf{value}\\
v & ::= & & \lambda x.\ t \\ \\
\textbf{evaluation} \\
\dfrac{t_1 \to t_1'}{t_1\ t_2 \to t_1'\ t_2} \\ \\
\dfrac{t_2 \to t_2'}{v\ t_2 \to v\ t_2'} \\ \\
(\lambda x.\ t_1)\ t_2 \to [x \to t_2] t_1
\end{array}
$$
