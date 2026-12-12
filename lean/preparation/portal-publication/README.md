# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    APN functions and large affine subspaces (Conjecture 3.1)

## Original statement

    Let $n$ be a positive integer and let $K=\mathbb{F}_{2^n}$. A map $F\colon K\to K$ is almost perfect nonlinear (APN) if, for every $a\in K\setminus\{0\}$ and every $b\in K$, the equation $F(x+a)+F(x)=b$ has at most two solutions $x\in K$.
    
    A $k$-flat is a translate $c+V$ of a $k$-dimensional $\mathbb{F}_2$-linear subspace $V$ of $K$. A map $F$ is $k$-breaking if, for every $k$-flat $A$, the image set $F(A)$ is not an affine subspace of $K$ over $\mathbb{F}_2$ of any dimension.
    
    Every APN map $F\colon K\to K$ is $k$-breaking for every integer $k$ satisfying $\lfloor n/2\rfloor+1\le k\le n-1$.

## Source or original work

    René Rodríguez-Aldama et al., “On Different Notions Related to APN Mappings,” arXiv:2609.22394v2, §3.1, Conjecture 3.1, p. 10.

## Definitions and assumptions

    All affine subspaces are over $\mathbb{F}_2$. The APN hypothesis applies to arbitrary self-maps of $K$, including maps with repeated values.

## Source attribution

Authors: René Rodríguez-Aldama, Ajla Šehović, Enes Pasalic, Sadmir Kudin

Location: arXiv:2609.22394v2. §3.1, Conjecture 3.1, printed and PDF p. 10. The conjecture is restated in §5, p. 26.

The four paper authors state Conjecture 3.1. Trureturing contributors formalized a refutation using a three-dimensional affine subspace of the field with sixteen elements.

Previous manuscript commit: `c7286c5fc1ed257a922fe07dcec43c9c787401c6`

## 中文题面

设 $n$ 为正整数，$K=\mathbb{F}_{2^n}$。若对每个 $a\in K\setminus\{0\}$ 和每个 $b\in K$，方程 $F(x+a)+F(x)=b$ 在 $K$ 中至多有两个解，则称映射 $F\colon K\to K$ 为几乎完美非线性（APN）函数。

$k$ 维仿射子空间是 $K$ 中某个 $k$ 维 $\mathbb{F}_2$ 线性子空间 $V$ 的平移 $c+V$。若对每个 $k$ 维仿射子空间 $A$，像集 $F(A)$ 都不是 $K$ 中任何维数的 $\mathbb{F}_2$ 仿射子空间，则称 $F$ 具有 $k$ 维破坏性（$k$-breaking）。

任意 APN 函数 $F\colon K\to K$，对每个满足 $\lfloor n/2\rfloor+1\le k\le n-1$ 的整数 $k$，都具有 $k$ 维破坏性。
