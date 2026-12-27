---
_type: PltConcept
_label: 'Pure untyped lambda calculus pair encoding'
journey: fref("/01-programming-language-theory/index.td")
status: 'learning'
tags:
  - 'lambda calculus'
  - 'semantics'
---
⭐ ***(lambda calculus, semantics)*** The Church encoding of pairs in pure untyped lambda calculus: $\text{pair} = \lambda f.\ \lambda s.\ \lambda b.\ b\ f\ s$, with $\text{fst} = \lambda p.\ p\ \text{tru}$ and $\text{snd} = \lambda p.\ p\ \text{fls}$.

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
