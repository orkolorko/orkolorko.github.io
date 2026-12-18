@def title = "Research"

# Research

I work on computer-assisted proofs in ergodic theory: certified computational methods that prove statements about the statistical properties of dynamical systems and stochastic processes, such as invariant and stationary measures, Lyapunov exponents, linear response and the spectra of transfer operators. The tools come from three places: dynamical systems and ergodic theory, functional analysis (discretisation schemes, spectral properties of regularising operators) and certified numerical analysis (certified linear algebra, certified methods for ODEs).

*A note on terminology.* I now write *certified* where I used to write *rigorous*. A certified computation returns each result together with an enclosure that provably contains the exact value: an interval or a ball computed with outward rounding, with proved bounds on the truncation and discretisation errors. *Rigorous* describes the standard of an argument, and every proof should meet it; *certified* names the guarantee attached to the numbers a computation outputs. Titles of papers and talks, and package names such as RigorousInvariantMeasures.jl, keep their original wording.

## Research interests

- [Noise-induced order](/research/noise-induced-order/): how adding noise to a chaotic system can make it more regular, from computer-assisted proofs of existence to proofs by hand and to the resonances behind its statistical periodicity.
- [Certified approximation of invariant measures](/research/invariant-measures/): Ulam-type discretisations of transfer operators with certified error bounds, linear response, diffusion coefficients and convergence to equilibrium.
- [Spectra of transfer operators](/research/transfer-operator-spectra/): certified enclosures of eigenvalues, resonances and pseudospectra, with the Gauss-Kuzmin-Wirsing operator as a test case.
- [Random dynamical systems and Lyapunov exponents](/research/random-dynamics/): stationary measures and Lyapunov exponents of random maps, and the structure of random maps driven by Markov noise.
- [Other work](/research/other/): holomorphic foliations, shrinking targets and the logarithm law, trajectory design.

The code behind these papers is on the [software](/software/) page.

## Preprints

- **High-accuracy certified computation of diffusion coefficients for deterministic and random dynamical systems** (2026)
  J. Lírio, I. Nisoli, S. Galatolo
  [arXiv:2612.09220](https://arxiv.org/abs/2612.09220) | [Data](https://doi.org/10.7910/DVN/Z47DGX)

- **Stationary densities of random maps with additive BV noise: existence, regularity and certified Ulam approximation** (2026)
  M. J. Pacifico, R. Bioni Liberalquino, I. Nisoli
  [arXiv:2612.06793](https://arxiv.org/abs/2612.06793) | [Data](https://doi.org/10.7910/DVN/2OTJ8O)

- **The reverse Ritz inclusion: computable bounds on the pseudospectra of an operator by those of a finite-rank compression** (2026)
  I. Nisoli
  [arXiv:2610.30530](https://arxiv.org/abs/2610.30530) | [Data](https://doi.org/10.7910/DVN/HOZFS8)

- **(co)Quasi-irreducible and (co)expanding random maps** (2026)
  P. G. Barrientos, I. Nisoli, D. Malicet
  [arXiv:2608.18372](https://arxiv.org/abs/2608.18372)

- **Statistical periodicity in noise-induced order from Ruelle-Pollicott resonances** (2026)
  Y. Sato, I. Nisoli
  [arXiv:2607.18771](https://arxiv.org/abs/2607.18771)

- **Integral representation of Lyapunov exponents** (2026)
  P. G. Barrientos, I. Nisoli
  [arXiv:2604.13376](https://arxiv.org/abs/2604.13376)

- **Certified spectral approximation of transfer operators and the Gauss map** (2026)
  I. Nisoli
  [arXiv:2602.19435](https://arxiv.org/abs/2602.19435) | [Data](https://doi.org/10.7910/DVN/HKM3Y2)

- **A pseudospectral approach to rigorous numerical estimation of resonances of transfer operators** (2025)
  A. Blumenthal, I. Nisoli, T. Taylor-Crush
  To appear in *Foundations of Computational Mathematics*
  [arXiv:2507.09021](https://arxiv.org/abs/2507.09021) | Data: [perturbed doubling map](https://doi.org/10.7910/DVN/AKKVZT), [Blaschke product](https://doi.org/10.7910/DVN/QFAIJL)

## Published papers

- **Ulam approximation for nonautonomous systems: equivariant measures and linear response** (2027)
  S. Galatolo, V. Lucarini, I. Nisoli
  *Journal of Computational Physics* 570, 115583
  [doi](https://doi.org/10.1016/j.jcp.2026.115583) | [arXiv:2606.02889](https://arxiv.org/abs/2606.02889)

- **Efficient computation of stationary measures and the Lyapunov landscape for families of random dynamical systems with smooth additive noise** (2026)
  S. Galatolo, C. Lopez Vereau, L. Marangio, I. Nisoli
  *SIAM Journal on Applied Dynamical Systems* 25, 1397–1438
  [doi](https://doi.org/10.1137/25m1786441) | [arXiv:2508.03895](https://arxiv.org/abs/2508.03895) | [Data](https://doi.org/10.7910/DVN/ULY0WR)

- **Designing robust trajectories by lobe dynamics in low-dimensional Hamiltonian systems** (2024)
  N. Hiraiwa, M. Bando, I. Nisoli, Y. Sato
  *Physical Review Research* 6, L022046
  [doi](https://doi.org/10.1103/physrevresearch.6.l022046) | [arXiv:2404.00721](https://arxiv.org/abs/2404.00721)

- **Rigorous computation of linear response for intermittent maps** (2023)
  I. Nisoli, T. Taylor-Crush
  *Journal of Statistical Physics* 190, 192
  [doi](https://doi.org/10.1007/s10955-023-03174-8) | [arXiv:2201.03923](https://arxiv.org/abs/2201.03923) | [PDF](/assets/papers/linearresponseintermittent.pdf)

- **A general framework for the rigorous computation of invariant densities and the coarse-fine strategy** (2023)
  S. Galatolo, M. Monge, I. Nisoli, F. Poloni
  *Chaos, Solitons & Fractals* 170, 113329
  [doi](https://doi.org/10.1016/j.chaos.2023.113329) | [arXiv:2212.05017](https://arxiv.org/abs/2212.05017) | [PDF](/assets/papers/coarse-fine.pdf)

- **How does noise induce order?** (2022)
  I. Nisoli
  *Journal of Statistical Physics* 190, 22
  [doi](https://doi.org/10.1007/s10955-022-03041-y) | [arXiv:2003.08422](https://arxiv.org/abs/2003.08422) | [PDF](/assets/papers/howdoesnoise.pdf)

- **Noise induced order for skew-products over a non-uniformly expanding base** (2022)
  A. Blumenthal, I. Nisoli
  *Nonlinearity* 35, 5481–5504
  [doi](https://doi.org/10.1088/1361-6544/ac87e8) | [arXiv:2109.12183](https://arxiv.org/abs/2109.12183) | [PDF](/assets/papers/nio_lorenz.pdf)

- **Existence of multiple noise-induced transitions in Lasota–Mackey maps** (2022)
  T. Chihara, Y. Sato, I. Nisoli, S. Galatolo
  *Chaos* 32, 013117
  [doi](https://doi.org/10.1063/5.0070198) | [arXiv:2102.11715](https://arxiv.org/abs/2102.11715) | [PDF](/assets/papers/lasotamackey.pdf)

- **Existence of noise induced order, a computer aided proof** (2020)
  S. Galatolo, M. Monge, I. Nisoli
  *Nonlinearity* 33, 4237–4276
  [doi](https://doi.org/10.1088/1361-6544/ab86cd) | [arXiv:1702.07024](https://arxiv.org/abs/1702.07024) | [PDF](/assets/papers/NIOCAP.pdf)

- **Decay of correlations, quantitative recurrence and logarithm law for contracting Lorenz attractors** (2018)
  S. Galatolo, I. Nisoli, M. J. Pacifico
  *Journal of Statistical Physics* 170, 862–882
  [doi](https://doi.org/10.1007/s10955-018-1972-6) | [arXiv:1701.08743](https://arxiv.org/abs/1701.08743) | [PDF](/assets/papers/contracting_lorenz.pdf)

- **A rigorous computational approach to linear response** (2018)
  W. Bahsoun, S. Galatolo, I. Nisoli, X. Niu
  *Nonlinearity* 31, 1073–1109
  [doi](https://doi.org/10.1088/1361-6544/aa9a88) | [arXiv:1506.08661](https://arxiv.org/abs/1506.08661) | [PDF](/assets/papers/response.pdf)

- **Rigorous approximation of diffusion coefficients for expanding maps** (2016)
  W. Bahsoun, S. Galatolo, I. Nisoli, X. Niu
  *Journal of Statistical Physics* 163, 1486–1503
  [doi](https://doi.org/10.1007/s10955-016-1523-y) | [arXiv:1409.6909](https://arxiv.org/abs/1409.6909) | [PDF](/assets/papers/diffusion.pdf)

- **Rigorous approximation of stationary measures and convergence to equilibrium for iterated function systems** (2016)
  S. Galatolo, M. Monge, I. Nisoli
  *Journal of Physics A: Mathematical and Theoretical* 49, 274001
  [doi](https://doi.org/10.1088/1751-8113/49/27/274001) | [PDF](/assets/papers/ifs.pdf)

- **Rigorous computation of invariant measures and fractal dimension for maps with contracting fibers: 2D Lorenz-like maps** (2016)
  S. Galatolo, I. Nisoli
  *Ergodic Theory and Dynamical Systems* 36, 1865–1891
  [doi](https://doi.org/10.1017/etds.2014.145) | [arXiv:1402.5918](https://arxiv.org/abs/1402.5918) | [PDF](/assets/papers/rigorous_computation_of_invariant_measures_and_fractal_dimension_for_maps_with_contracting_fibers_2d_lorenzlike_maps.pdf)

- **An elementary way to rigorously estimate convergence to equilibrium and escape rates** (2015)
  S. Galatolo, I. Nisoli, B. Saussol
  *Journal of Computational Dynamics* 2, 51–64
  [doi](https://doi.org/10.3934/jcd.2015.2.51) | [arXiv:1404.7113](https://arxiv.org/abs/1404.7113) | [PDF](/assets/papers/convergence.pdf)

- **Towards a Morse theory on Banach spaces via ultrafunctions** (2015)
  V. Benci, I. Nisoli
  *Arab Journal of Mathematical Sciences* 21, 144–158
  [doi](https://doi.org/10.1016/j.ajmsc.2015.05.004) | [arXiv:1504.03346](https://arxiv.org/abs/1504.03346) | [PDF](/assets/papers/morse.pdf)

- **An elementary approach to rigorous approximation of invariant measures** (2014)
  S. Galatolo, I. Nisoli
  *SIAM Journal on Applied Dynamical Systems* 13, 958–985
  [doi](https://doi.org/10.1137/130911044) | [arXiv:1109.2342](https://arxiv.org/abs/1109.2342) | [PDF](/assets/papers/elementary.pdf)

- **Probability, statistics and computation in dynamical systems** (2014)
  S. Galatolo, I. Nisoli, C. Rojas
  *Mathematical Structures in Computer Science* 24, e240304
  [doi](https://doi.org/10.1017/s0960129512000758) | [PDF](/assets/papers/probability_statistics_and_computation_in_dynamical_systems.pdf)

- **Partial holomorphic connections and extension of foliations** (2012)
  I. Nisoli
  *Kyoto Journal of Mathematics* 52, 517–555
  [doi](https://doi.org/10.1215/21562261-1625190) | [arXiv:1010.3450](https://arxiv.org/abs/1010.3450) | [PDF](/assets/papers/partial_holomorphic.pdf)

- **Shrinking targets in fast mixing flows and the geodesic flow on negatively curved manifolds** (2011)
  S. Galatolo, I. Nisoli
  *Nonlinearity* 24, 3099–3113
  [doi](https://doi.org/10.1088/0951-7715/24/11/005) | [arXiv:1101.0486](https://arxiv.org/abs/1101.0486) | [PDF](/assets/papers/shrinking.pdf)

## Book chapter

- **Holomorphic foliations and holonomy** (2009)
  I. Nisoli
  In *Local Dynamics of Singular Holomorphic Foliations*, ETS, Pisa, 9–29
