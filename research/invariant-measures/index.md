@def title = "Certified approximation of invariant measures"

# Certified approximation of invariant measures

The transfer operator of a map describes how measures evolve under the dynamics, and its fixed points are the invariant measures. I work on discretisations of transfer operators, such as the Ulam scheme, together with certified bounds on the distance between the computed density and the true one, so that statistical quantities of the system come out as intervals guaranteed to contain them.

- **The method.** With Galatolo I developed an elementary approach to the certified approximation of invariant measures, and applied it to two-dimensional Lorenz-like maps; with Galatolo and Saussol, to the speed of convergence to equilibrium and to escape rates. With Galatolo, Monge and Poloni we gave a general framework and the coarse-fine strategy, for systems satisfying a Lasota-Yorke inequality, with a posteriori estimates on the mixing time; it is implemented in [RigorousInvariantMeasures.jl](/software/).
- **Beyond invariant measures.** Linear response (how the invariant measure changes with a parameter of the system), for expanding maps with Bahsoun, Galatolo and Niu and for intermittent maps with Taylor-Crush; diffusion coefficients for expanding maps; stationary measures of iterated function systems; and, with Galatolo and Lucarini, equivariant measures and linear response for nonautonomous systems.

{{figures u2d-henon u2d-lorenzlike diffusion-clt diffusion-poisson equivariant-measures lorenz2d intermittent}}

## Papers

- J. Lírio, I. Nisoli, S. Galatolo, *High-accuracy certified computation of diffusion coefficients for deterministic and random dynamical systems*, [arXiv:2612.09220](https://arxiv.org/abs/2612.09220), [data](https://doi.org/10.7910/DVN/Z47DGX) (2026).
- M. J. Pacifico, R. Bioni Liberalquino, I. Nisoli, *Stationary densities of random maps with additive BV noise: existence, regularity and certified Ulam approximation*, [arXiv:2612.06793](https://arxiv.org/abs/2612.06793), [data](https://doi.org/10.7910/DVN/2OTJ8O) (2026).
- S. Galatolo, V. Lucarini, I. Nisoli, *Ulam approximation for nonautonomous systems: equivariant measures and linear response*, J. Comput. Phys. 570 (2027), [arXiv:2606.02889](https://arxiv.org/abs/2606.02889).
- I. Nisoli, T. Taylor-Crush, *Rigorous computation of linear response for intermittent maps*, J. Stat. Phys. 190 (2023), [arXiv:2201.03923](https://arxiv.org/abs/2201.03923).
- S. Galatolo, M. Monge, I. Nisoli, F. Poloni, *A general framework for the rigorous computation of invariant densities and the coarse-fine strategy*, Chaos Solitons Fractals 170 (2023), [arXiv:2212.05017](https://arxiv.org/abs/2212.05017).
- W. Bahsoun, S. Galatolo, I. Nisoli, X. Niu, *A rigorous computational approach to linear response*, Nonlinearity 31 (2018), [arXiv:1506.08661](https://arxiv.org/abs/1506.08661).
- W. Bahsoun, S. Galatolo, I. Nisoli, X. Niu, *Rigorous approximation of diffusion coefficients for expanding maps*, J. Stat. Phys. 163 (2016), [arXiv:1409.6909](https://arxiv.org/abs/1409.6909).
- S. Galatolo, M. Monge, I. Nisoli, *Rigorous approximation of stationary measures and convergence to equilibrium for iterated function systems*, J. Phys. A 49 (2016).
- S. Galatolo, I. Nisoli, *Rigorous computation of invariant measures and fractal dimension for maps with contracting fibers: 2D Lorenz-like maps*, Ergodic Theory Dynam. Systems 36 (2016), [arXiv:1402.5918](https://arxiv.org/abs/1402.5918).
- S. Galatolo, I. Nisoli, B. Saussol, *An elementary way to rigorously estimate convergence to equilibrium and escape rates*, J. Comput. Dyn. 2 (2015), [arXiv:1404.7113](https://arxiv.org/abs/1404.7113).
- S. Galatolo, I. Nisoli, *An elementary approach to rigorous approximation of invariant measures*, SIAM J. Appl. Dyn. Syst. 13 (2014), [arXiv:1109.2342](https://arxiv.org/abs/1109.2342).
- S. Galatolo, I. Nisoli, C. Rojas, *Probability, statistics and computation in dynamical systems*, Math. Structures Comput. Sci. 24 (2014).

{{howtocite}}

## Code

- [RigorousInvariantMeasures.jl](https://github.com/JuliaDynamics/RigorousInvariantMeasures.jl), see the [software](/software/) page.
- [LinearResponseNonlinearity](https://github.com/orkolorko/LinearResponseNonlinearity): Sage code for *A rigorous computational approach to linear response*.
