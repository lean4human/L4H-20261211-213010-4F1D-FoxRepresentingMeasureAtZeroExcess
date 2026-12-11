# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karp–Prilepkina Conjecture on the Fox H Representing Measure at Zero Excess

## Original statement

    Define the gamma ratio and the left endpoint of the proposed representing measure by
    
    $$
    W(s)=\frac{\prod_{i=1}^{p}\Gamma(A_i s+a_i)}{\prod_{j=1}^{q}\Gamma(B_j s+b_j)},
    \qquad t_0=\log(1/\rho).
    $$
    
    For $0<z<\rho$, use the Fox function defined by the left-loop Mellin–Barnes integral.
    
    $$
    H(z)=H_{q,p}^{p,0}\!\left(z\,\middle|\,\begin{matrix}(B,b)\\(A,a)\end{matrix}\right)
    =\frac{1}{2\pi\mathrm{i}}\int_{L_-} W(s)\exp(-s\log z)\,ds.
    $$
    
    The contour is the limit of the oriented path from $-R-\mathrm{i}$ through $1-\mathrm{i}$ and $1+\mathrm{i}$ to $-R+\mathrm{i}$ as $R\to+\infty$.
    
    Show that this integral converges to a real nonnegative value for every $0<z<\rho$ and that the Bernstein representing measure of $W$ is the sum of a positive endpoint atom and the Fox-function density. More precisely, show that there exists $C>0$, independent of $x$, such that the measure is
    
    $$
    d\nu(t)=C\,d\delta_{t_0}(t)+\mathbf{1}_{(t_0,\infty)}(t)\,H(e^{-t})\,dt.
    $$
    
    Here $\delta_{t_0}$ is unit point mass at $t_0$. For every real $x>0$ the density term in the following Laplace transform is integrable and the identity holds.
    
    $$
    W(x)=C e^{-t_0x}+\int_{t_0}^{\infty} e^{-tx}H(e^{-t})\,dt.
    $$

## Source or original work

    D. B. Karp and E. G. Prilepkina, Completely monotonic gamma ratio and infinitely divisible H-function of Fox, arXiv preprint, second version, April 2015. Section Four, printed page Fifteen, Conjecture Two.

## Definitions and assumptions

    Let $p,q$ be positive integers. For every $1\le i\le p$ and $1\le j\le q$, take real parameters $A_i,B_j>0$ and $a_i,b_j\ge 0$. Define
    
    $$
    \begin{aligned}
    \mu &= \sum_{j=1}^{q} b_j-\sum_{i=1}^{p} a_i+\frac{p-q}{2},\\
    \rho &= \frac{\prod_{i=1}^{p} A_i^{A_i}}{\prod_{j=1}^{q} B_j^{B_j}},\\
    P(u) &= \sum_{i=1}^{p}\frac{\exp(-a_i u/A_i)}{1-\exp(-u/A_i)}
         - \sum_{j=1}^{q}\frac{\exp(-b_j u/B_j)}{1-\exp(-u/B_j)}.
    \end{aligned}
    $$
    
    Assume
    
    $$
    \mu=0,\qquad
    \sum_{i=1}^{p} A_i=\sum_{j=1}^{q} B_j,\qquad
    \rho\le 1,\qquad
    P(u)\ge 0\quad\text{for all }u>0.
    $$
    
    The scale balance, the upper bound on the scale product and the kernel inequality are the paper’s criterion for logarithmic complete monotonicity of the gamma ratio.
