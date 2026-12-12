# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fiber bifurcations in the complex region of the Kaup–Boussinesq reduction

## Original statement

    For every such $c$ and every real level $(E,J)$, classify the fiber $F_{E,J}$ up to homeomorphism and determine where the restricted momentum map is locally a topological product over a neighborhood of the level. Describe how nearby regular fibers degenerate at each critical point in $U$.
    
    For the fiber classification, let $b$ and $d$ count the distinct simple and multiple zeros of $P_{E,J}$ in the open upper half-plane, respectively. Write $a_j=(j+1)i$ for integers $j\ge 0$, and use the explicit comparison spaces
    $$
    Y_{k,l}=\left\{(\lambda,q)\in\mathbb C^2:\operatorname{Im}\lambda>0,\quad
    q^2=\prod_{j=0}^{k-1}(\lambda-a_j)\prod_{j=k}^{k+l-1}(\lambda-a_j)^2\right\},
    \qquad k,l\ge 0,\quad k+2l\le 3.
    $$
    Determine whether $b+2d\le 3$ and $F_{E,J}$ is homeomorphic to $Y_{k,l}$ precisely for $(k,l)=(b,d)$ among the indicated models.
    
    Determine whether the restricted map is locally a topological product over $(E,J)$ exactly when every complex root of $P_{E,J}$ is simple, including the real roots. Local product means that over some open neighborhood $V$ of $(E,J)$ there is a homeomorphism from $U\cap\Phi^{-1}(V)$ to $V\times F_{E,J}$ whose first coordinate is $\Phi$. At every critical point in $U$, determine whether there are local homeomorphisms in phase space and in the space of levels under which the map takes the form $(u,v)\mapsto uv$ over $\mathbb C$, with both centers sent to zero.

## Source or original work

    Alexey V. Bolsinov, Andrey Yu. Konyaev, and Vladimir S. Matveev. Research problems on relations of Integrable Systems, Liouville Foliations, and Nijenhuis Geometry. arXiv preprint 2611.39065, version 1, 2026. Section Four, subsection Four, Problem Twenty-Two, page Thirty-Three, the bifurcations question.

## Definitions and assumptions

    Let $c\in\mathbb R[s]$ be an arbitrary monic polynomial of degree six with six distinct real roots. Take $m(s)=1$ and use real canonical phase coordinates $(w,z,p_w,p_z)$ on $T^*\mathbb R^2$. Define $g_1s+g_2$ to be the remainder of $c(s)$ modulo $s^2+ws+z$. The momentum map is $\Phi=(h,f)$, where
    $$
    h=\tfrac12(2p_wp_z+wp_z^2)+g_1,\qquad
    f=\tfrac12(-p_w^2-2wp_wp_z+(z-w^2)p_z^2)-g_2.
    $$
    Restrict $\Phi$ to the open region $U=\{w^2-4z<0\}$. Its separation coordinates are a conjugate pair. For each $(E,J)\in\mathbb R^2$ define $P_{E,J}(s)=sE-J-c(s)$ and let $F_{E,J}=\{x\in U:\Phi(x)=(E,J)\}$, with the subspace topology.
