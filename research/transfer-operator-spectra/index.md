@def title = "Spectra of transfer operators"

# Spectra of transfer operators

Beyond the invariant measure, the spectrum of the transfer operator carries the rates of mixing and the Ruelle-Pollicott resonances, which govern how correlations decay and, in [noise-induced order](/research/noise-induced-order/), the statistical periodicity of the system. I work on certified enclosures of these eigenvalues and resonances, computed from finite-dimensional discretisations in ball arithmetic.

- **Resonances through pseudospectra.** With Blumenthal and Taylor-Crush we gave a pseudospectral approach to the certified numerical estimation of resonances of transfer operators.
- **The Gauss map.** For the transfer operator of the Gauss map, the Gauss-Kuzmin-Wirsing operator, I certified the first 50 nonzero eigenvalues to at least 90 decimal digits.
- **Pseudospectra from a compression.** Computable bounds on the pseudospectra of an operator in terms of those of a finite-rank compression.

{{figures resolvent-map pseudospectrum gkw}}

## Papers

- I. Nisoli, *The reverse Ritz inclusion: computable bounds on the pseudospectra of an operator by those of a finite-rank compression*, [arXiv:2610.30530](https://arxiv.org/abs/2610.30530), [data](https://doi.org/10.7910/DVN/HOZFS8) (2026).
- I. Nisoli, *Certified spectral approximation of transfer operators and the Gauss map*, [arXiv:2602.19435](https://arxiv.org/abs/2602.19435), [data](https://doi.org/10.7910/DVN/HKM3Y2) (2026).
- A. Blumenthal, I. Nisoli, T. Taylor-Crush, *A pseudospectral approach to rigorous numerical estimation of resonances of transfer operators*, to appear in Found. Comput. Math., [arXiv:2507.09021](https://arxiv.org/abs/2507.09021), data: [perturbed doubling map](https://doi.org/10.7910/DVN/AKKVZT), [Blaschke product](https://doi.org/10.7910/DVN/QFAIJL) (2025).

{{howtocite}}

## Code

- [BallArithmetic.jl](https://github.com/JuliaBallArithmetic/BallArithmetic.jl) and [CertifiedPseudospectra.jl](https://github.com/JuliaBallArithmetic/CertifiedPseudospectra.jl), see the [software](/software/) page.
- [GKWExperiments.jl](https://github.com/orkolorko/GKWExperiments.jl): the computations of the Gauss map paper; the data are on Harvard Dataverse, [doi:10.7910/DVN/HKM3Y2](https://doi.org/10.7910/DVN/HKM3Y2).
