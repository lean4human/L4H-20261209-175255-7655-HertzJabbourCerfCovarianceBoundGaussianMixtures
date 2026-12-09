# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hertz–Jabbour–Cerf covariance-corrected entropy-power uncertainty relation for finite one-mode Gaussian mixtures

## Original statement

    Does the covariance-corrected entropy-power uncertainty relation hold for every finite mixture of physical one-mode Gaussian states satisfying the assumptions below? In units with $\hbar=1$, the relation takes the following entropic form, Eq. (25) of Hertz, Jabbour and Cerf.
    
    $$h(W_x)+h(W_p)-\frac12\ln\!\left(\frac{\gamma_{xx}\gamma_{pp}}{\det\gamma}\right)\ge\ln(\pi e),\qquad \det\gamma=\gamma_{xx}\gamma_{pp}-\gamma_{xp}^{2}.$$

## Source or original work

    Anaelle Hertz, Michael G. Jabbour and Nicolas J. Cerf, Entropy-power uncertainty relations: towards a tight inequality for all Gaussian pure states, J. Phys. A: Math. Theor. 50 (2017), 385301. DOI 10.1088/1751-8121/aa852f. arXiv:1702.07286v2 (31 August 2017). §III.B, p. 5, Eq. (25), equivalent entropy-power form Eq. (26), and the all-state assertion immediately after Eq. (25).

## Definitions and assumptions

    Let $n$ be a natural number and $w_i,\mu_{xi},\mu_{pi},a_i,b_i,c_i$ be real parameters indexed by $i\in\mathrm{Fin}(n)$. Assume $w_i\ge0$, $\sum_i w_i=1$, $a_i>0$, $c_i>0$, and $\Delta_i=a_ic_i-b_i^2\ge1/4$. The component Wigner densities and their mixture are given by
    
    $$G_i(x,p)=\frac{1}{2\pi\sqrt{\Delta_i}}\exp\!\left(-\frac{c_i(x-\mu_{xi})^2-2b_i(x-\mu_{xi})(p-\mu_{pi})+a_i(p-\mu_{pi})^2}{2\Delta_i}\right),\qquad W(x,p)=\sum_i w_iG_i(x,p).$$
    
    The quadrature densities are $W_x(x)=\int_{\mathbb R} W(x,p)\,dp$ and $W_p(p)=\int_{\mathbb R} W(x,p)\,dx$. The Shannon differential entropy is $h(f)=-\int_{\mathbb R} f(t)\ln f(t)\,dt$, with $0\ln 0=0$. Write $(\bar x,\bar p)=\int_{\mathbb R^2}(x,p)\,W(x,p)\,dx\,dp$ for the phase-space means. The covariance entries of the mixture are
    
    $$\gamma_{xx}=\int_{\mathbb R^2}(x-\bar x)^2W(x,p)\,dx\,dp,\qquad \gamma_{pp}=\int_{\mathbb R^2}(p-\bar p)^2W(x,p)\,dx\,dp,$$
    
    $$\gamma_{xp}=\int_{\mathbb R^2}(x-\bar x)(p-\bar p)W(x,p)\,dx\,dp.$$
    
    All integrals use Lebesgue measure. Assume that $W_x\ln W_x$ and $W_p\ln W_p$ are integrable on $\mathbb R$ and that $(x^2+p^2)W(x,p)$ is integrable on $\mathbb R^2$.
