# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the J-Möbius polynomial a matroid valuation?

## Original statement

    Does the inclusion–exclusion identity
    $$
    \mathcal M(M,t)=\sum_{\varnothing\ne I\subseteq\{1,\ldots,k\}}(-1)^{|I|-1}f(P_I)
    $$
    hold in $\mathbb Z[t]$ for every finite matroid $M$ and every matroid subdivision of its base polytope?

## Source or original work

    John Johnson and Max Wakefield, A non-associative incidence near-ring with a generalized Möbius function, arXiv preprint version 1, 14 April 2022, page 22, Question 6.26, first sentence.

## Definitions and assumptions

    Let $M$ be any matroid on a finite ground set $E$. Its base polytope is $P(M)=\operatorname{conv}\{\mathbf{1}_B:B\text{ is a basis of }M\}\subseteq\mathbb R^E$, where $\mathbf{1}_B$ is the incidence vector of $B$. A matroid subdivision has finitely many maximal pieces $P(M_1),\ldots,P(M_k)$ on the same ground set $E$. They cover $P(M)$, their vertices are vertices of $P(M)$, and the nonempty intersection of any two distinct pieces is a proper face of both. For each nonempty index set $I\subseteq\{1,\ldots,k\}$ put $P_I=\bigcap_{i\in I}P(M_i)$. If $P_I\ne\varnothing$, write $P_I=P(M_I)$ for its matroid on $E$.
    
    Let $L(N)$ denote the flats of a matroid $N$ ordered by inclusion, let $r_N$ be its rank function, and let $\mu$ be the ordinary Möbius function of $L(N)$. It is determined by $\mu(x,x)=1$ and $\sum_{x\le u\le y}\mu(x,u)=0$ for $x<y$. The J-Möbius polynomial is
    $$
    \mathcal M(N,t)=\sum_{\substack{x,y,z\in L(N)\\x\le y\le z}}\mu(x,y)\mu(y,z)t^{\,3r_N(E)-r_N(x)-r_N(y)-r_N(z)}\in\mathbb Z[t].
    $$
    Define $f(P_I)=\mathcal M(M_I,t)$ when $P_I\ne\varnothing$ and $f(\varnothing)=0$.
    
    Use the standard inclusion–exclusion signs, with a positive sign for a singleton index set. This corrects the displayed sign in Definition 6.24 of the cited preprint.
