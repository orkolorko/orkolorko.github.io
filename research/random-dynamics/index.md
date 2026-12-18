@def title = "Random dynamical systems and Lyapunov exponents"

# Random dynamical systems and Lyapunov exponents

A map perturbed by noise at each step is a random dynamical system, whose statistical behaviour is described by a stationary measure and by its Lyapunov exponents. I work on the certified computation of these quantities for families of systems, and on their structure when the noise is more general than an independent kick drawn from a fixed kernel.

- **The Lyapunov landscape.** With Galatolo, Lopez Vereau and Marangio we gave efficient methods to compute stationary measures and Lyapunov exponents for families of random dynamical systems with smooth additive noise.
- **Markov-driven noise.** With Barrientos, and with Barrientos and Malicet, we study random maps driven by Markov noise rather than by a fixed kernel, an integral representation of Lyapunov exponents, and the continuity of the top Lyapunov exponent.

{{figures diffusion-variance lyapunov-sign mixing u2d-contracting-lorenz}}

## Papers

- J. Lírio, I. Nisoli, S. Galatolo, *High-accuracy certified computation of diffusion coefficients for deterministic and random dynamical systems*, [arXiv:2612.09220](https://arxiv.org/abs/2612.09220), [data](https://doi.org/10.7910/DVN/Z47DGX) (2026).
- M. J. Pacifico, R. Bioni Liberalquino, I. Nisoli, *Stationary densities of random maps with additive BV noise: existence, regularity and certified Ulam approximation*, [arXiv:2612.06793](https://arxiv.org/abs/2612.06793), [data](https://doi.org/10.7910/DVN/2OTJ8O) (2026).
- P. G. Barrientos, I. Nisoli, D. Malicet, *(co)Quasi-irreducible and (co)expanding random maps*, [arXiv:2608.18372](https://arxiv.org/abs/2608.18372) (2026).
- P. G. Barrientos, I. Nisoli, *Integral representation of Lyapunov exponents*, [arXiv:2604.13376](https://arxiv.org/abs/2604.13376) (2026).
- S. Galatolo, C. Lopez Vereau, L. Marangio, I. Nisoli, *Efficient computation of stationary measures and the Lyapunov landscape for families of random dynamical systems with smooth additive noise*, SIAM J. Appl. Dyn. Syst. 25 (2026), [arXiv:2508.03895](https://arxiv.org/abs/2508.03895), [data](https://doi.org/10.7910/DVN/ULY0WR).
- A. Blumenthal, I. Nisoli, *Noise induced order for skew-products over a non-uniformly expanding base*, Nonlinearity 35 (2022), [arXiv:2109.12183](https://arxiv.org/abs/2109.12183).

{{howtocite}}

## Code

- [NoiseFourier.jl](https://github.com/orkolorko/NoiseFourier.jl): discretisation schemes using Fourier series for random dynamical systems on the torus.
- [SelfConsistentLogisticNoise.jl](https://github.com/orkolorko/SelfConsistentLogisticNoise.jl): fixed points of self-consistent noisy transfer operators for the logistic family.
