# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can a shortest reset of a DFA direct product always start with a shortest reset of the first factor?

## Original statement

    For a DFA $A_i=(Q_i,\Sigma,\delta_i)$ and a subset $S\subseteq Q_i$, a word $w\in\Sigma^*$ synchronizes $S$ if $\delta_i(S,w)=\{\delta_i(q,w):q\in S\}$ is a singleton. A reset word for $A_i$ synchronizes the full state set $Q_i$. In the direct product $A_1\times A_2$, each letter acts on both coordinates and the full state set is $Q_1\times Q_2$.
    
    For every such ordered pair of synchronizable DFAs, can one choose words $u,v\in\Sigma^*$ such that $u$ is a shortest reset word for $A_1$, $v$ is a shortest word synchronizing $\delta_2(Q_2,u)$ in $A_2$, and $uv$ is a shortest reset word for $A_1\times A_2$?

## Source or original work

    Henning Fernau and Igor Rystsov, Shortest Synchronizing Words on Product Automata, arXiv:2611.09136v1 (2026). §7, printed p. 19, fourth bullet, “Can we always rely on first synchronizing … optimally”. See §2, p. 3, for the DFA, reset, and direct product definitions and §3, pp. 5–6, for Lemmas 5–6 and Proposition 7.

## Definitions and assumptions

    The two complete deterministic automata share an arbitrary finite nonempty input alphabet $\Sigma$. Both state sets are finite and nonempty, and each automaton has a reset word. All minima range over finite words, including the empty word. The product minimum ranges over all product reset words.
