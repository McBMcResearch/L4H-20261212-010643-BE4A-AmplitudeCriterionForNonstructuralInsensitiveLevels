# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Amplitude criterion for excluding nonstructural insensitive levels

## Original statement

    Write $r=\sqrt K$ and $C^\ast=1/(1+r)$. Let $A(z)=(A_\nu(z))_{\nu=1}^N$ and $B(z)=(B_\nu(z))_{\nu=1}^N$. The closed probability simplex is $\overline{\Delta}=\{\pi:Z\to[0,\infty)\mid\sum_{z\in Z}\pi_z=1\}$. For $\pi\in\overline{\Delta}$, define $u_z(\gamma)=\sum_{\nu=1}^{N}f_\nu(\gamma)A_\nu(z)$ and
    $$
    C(\pi,\gamma)=\frac{\sum_{z\in Z}\pi_z u_z(\gamma)}{\sum_{z\in Z}\pi_z s_z(\gamma)}.
    $$
    A distribution is insensitive at a real level $c$ when $C(\pi,\gamma)=c$ for every $\gamma\in(0,1)$.
    
    Find a necessary and sufficient criterion in terms of the amplitudes for the exclusion of insensitivity at every real level $c\ne C^\ast$ and for every distribution in $\overline{\Delta}$. This includes distributions on the boundary. With $T x=\sum_{z\in Z}x_z A(z)$ and $(L_c x)_{\sigma z}=(1-c)x_{\sigma z}-c\kappa(z)x_z$, Lemma Two dot Three expresses the condition to be characterized as
    $$
    T L_c\pi=\sum_{z\in Z}\pi_z\bigl((1-c)A(z)-cB(z)\bigr)\ne 0
    \qquad(\pi\in\overline{\Delta},\ c\in\mathbb R,\ c\ne C^\ast).
    $$
    
    The Lean target asks for both directions of an explicit finite linear feasibility criterion. For each nonempty set $S\subseteq Z$ with $\sigma(S)=S$, form the following system with real unknowns $a_z,b_z$ indexed by $S$.
    $$
    a_z\ge 1\quad(z\in S),\qquad
    \sum_{z\in S}a_z\left(A(z)+\frac{B(z)}{r}\right)=
    \sum_{z\in S}b_z\left(A(z)-\frac{B(z)}{r}\right).
    $$
    Establish that the exclusion property holds exactly when every system in this finite family is infeasible.

## Source or original work

    Juan Antonio Vega Coso, Axioms and internal rigidity of spectral duality structures, 2026. Section Nine, page eighteen, the first question in The exact role of full rank paragraph.

## Definitions and assumptions

    Let $Z$ be a finite nonempty set of sites. Let $\sigma:Z\to Z$ be an involution and let $\kappa:Z\to\mathbb R$ satisfy $\kappa(z)>0$ and $\kappa(z)\kappa(\sigma z)=K$ for every $z\in Z$, with the same real constant $K$. Let $A_\nu,B_\nu:Z\to\mathbb R$ be real amplitudes for $\nu=1,\dots,N$, with $B_\nu(z)=\kappa(z)A_\nu(\sigma z)$ for every mode and site. The amplitude columns may be linearly dependent.
    
    Let $f_1,\dots,f_N:(0,1)\to\mathbb R$ be linearly independent as real functions. Require
    $$
    s_z(\gamma)=\sum_{\nu=1}^{N} f_\nu(\gamma)\bigl(A_\nu(z)+B_\nu(z)\bigr)>0
    \quad\text{for every }z\in Z\text{ and }\gamma\in(0,1).
    $$
