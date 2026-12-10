# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Generic Uniqueness of Insensitive Distributions for N ≤ m (Vega Coso)

## Original statement

    Let $N,m\ge 2$ be integers with $N\le m$. Take a real $N\times m$ matrix $A$ with strictly positive entries, a probability vector $\pi$ with all entries strictly positive, a real $\beta>0$, and $N$ linearly independent functions $f_\nu\colon(0,1)\to\mathbb R$. Write $\mathcal D=\{D\in\mathbb R^{N\times m}:D\pi=0\}$ and, for each $D\in\mathcal D$, put $B=\beta A+D$. Define
    $$
    u_z(\gamma)=\sum_{\nu=1}^N f_\nu(\gamma) A_{\nu z},
    \qquad
    s_z(\gamma)=\sum_{\nu=1}^N f_\nu(\gamma)(A_{\nu z}+B_{\nu z}).
    $$
    For a probability vector $q$ on the $m$ sites and a perturbation satisfying $s_z(\gamma)>0$ for every $z$ and $\gamma\in(0,1)$, define
    $$
    C_D(q,\gamma)=\frac{\sum_z q_z u_z(\gamma)}{\sum_z q_z s_z(\gamma)}.
    $$
    Is it true that for every such choice of $N,m,A,\pi,\beta$ and $(f_\nu)$, there is a relatively open dense set $G\subseteq\mathcal D$ whose complement has Lebesgue measure zero in $\mathcal D$, such that for each $D\in G$ satisfying the positivity condition above, every $q$ in the closed probability simplex with $C_D(q,\gamma)=c$ for all $\gamma\in(0,1)$ at some real level $c$ must satisfy $q=\pi$?
    
    The relation $D\pi=0$ gives $C_D(\pi,\gamma)=1/(1+\beta)$ under the same positivity condition.

## Source or original work

    Juan Antonio Vega Coso, Axioms and internal rigidity of spectral duality structures, arXiv:2610.16454v1 (12 October 2026), DOI 10.48550/arXiv.2610.16454. §9, “The exact role of full rank,” final sentence, p. 18 (PDF p. 18). The range refers to Proposition 4.16 in §4.6, p. 11.

## Definitions and assumptions

    (H1) is the stated real linear independence of the spectral functions. (H2) is the stated strict positivity of $s_z(\gamma)$ and is required for each perturbation to which uniqueness applies. The closed simplex includes vectors with zero entries. For the Lebesgue measure on $\mathcal D$, use the coordinates obtained by dropping the first column of $D$. The discarded column is uniquely determined by $D\pi=0$ because the first entry of $\pi$ is positive.
