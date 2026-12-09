# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fernau–Rystsov’s question on intermediate reset thresholds of DFA direct products

## Original statement

    Let $r,s,m$ be nonnegative integers with
    $$
    \max(r,s)\le m\le r+s.
    $$
    For every such triple, do there exist two complete deterministic finite automata $A_1$ and $A_2$ over a common alphabet such that
    $$
    \operatorname{rt}(A_1)=r,\qquad
    \operatorname{rt}(A_2)=s,\qquad
    \operatorname{rt}(A_1\times A_2)=m?
    $$

## Source or original work

    Henning Fernau and Igor Rystsov. Shortest Synchronizing Words on Product Automata. arXiv:2611.09136v1 (2026). DOI 10.48550/arXiv.2611.09136. §7, p. 19, second bullet. Proposition 7 gives the bounds. Proposition 24 of the same version states attainment with partially ordered factors.

## Definitions and assumptions

    The common alphabet $\Sigma$ and the two state sets $Q_1,Q_2$ are finite and nonempty. Each transition function $\delta_i:Q_i\times\Sigma\to Q_i$ is total. The synchronous direct product has states $Q_1\times Q_2$ and applies the same letter $a$ in both coordinates, sending $(q_1,q_2)$ to $(\delta_1(q_1,a),\delta_2(q_2,a))$. The reset threshold $\operatorname{rt}(A)$ is the minimum length of a word that maps the entire state set of $A$ to a singleton. The empty word is allowed.
