@def title = "Software"

# Software

The computations in my papers are done in [Julia](https://julialang.org), mostly in ball arithmetic: every number is a centre and a radius, and every operation returns a ball that contains the exact result. The packages below are public; the first three are registered in the Julia General registry and install with `] add`.

## Packages

- **[RigorousInvariantMeasures.jl](https://github.com/JuliaDynamics/RigorousInvariantMeasures.jl)**, in the JuliaDynamics organisation ([documentation](https://juliadynamics.github.io/RigorousInvariantMeasures.jl/stable/), [Zenodo](https://doi.org/10.5281/zenodo.24764929)).
  Certified approximation of the absolutely continuous invariant measures of one-dimensional maps, by the coarse-fine scheme with a posteriori estimates on the mixing time, as in the *Chaos, Solitons & Fractals* 2023 paper; also the Ulam scheme for systems with additive uniform noise.

{{figures rim-w-map rim-induced-lsv rim-lorenz}}

- **[BallArithmetic.jl](https://github.com/JuliaBallArithmetic/BallArithmetic.jl)**, with Luca Ferranti, in the JuliaBallArithmetic organisation ([documentation](https://juliaballarithmetic.github.io/BallArithmetic.jl/stable/)).
  Certified numerical linear algebra in midpoint-radius arithmetic: ball scalars, vectors and matrices stored as separate centre and radius arrays, so that BLAS can be used; verified matrix products, eigenvalue enclosures and singular value bounds following Rump, Miyajima, Ogita and Oishi; a certified FFT with a priori error bounds.

- **[CertifiedPseudospectra.jl](https://github.com/JuliaBallArithmetic/CertifiedPseudospectra.jl)**, in the JuliaBallArithmetic organisation ([documentation](https://juliaballarithmetic.github.io/CertifiedPseudospectra.jl/stable/)).
  Certified bounds on pseudospectra, resolvents and eigenvalue counts of matrices and of operators, built on BallArithmetic.jl: the companion code of *The reverse Ritz inclusion* ([arXiv:2610.30530](https://arxiv.org/abs/2610.30530)), and the certification of the resolvent on a circle used in the Gauss map paper.

- **[CertifiedRecords.jl](https://github.com/orkolorko/CertifiedRecords.jl)**.
  Records of certified computations: a header naming the script, machine, commit and parameters of a run, bounds written to file so that they are read back exactly, and the deposit of datasets on Dataverse.

- **[SetRoundingLLVM.jl](https://github.com/orkolorko/SetRoundingLLVM.jl)**.
  Sets the rounding mode for `Float64` through LLVM intrinsics.

- **[CamparyBindings.jl](https://github.com/orkolorko/CamparyBindings.jl)**.
  A Julia port of [Campary](https://homepages.laas.fr/mmjoldes/campary/): multiple precision through vectors of floating-point numbers and error-free transformations. Not production ready.

## Code of the papers

- [GKWExperiments.jl](https://github.com/orkolorko/GKWExperiments.jl): *Certified spectral approximation of transfer operators and the Gauss map*; data on Harvard Dataverse, [doi:10.7910/DVN/HKM3Y2](https://doi.org/10.7910/DVN/HKM3Y2).
- [RigorousUlam2D.jl](https://github.com/orkolorko/RigorousUlam2D.jl) ([documentation](https://orkolorko.github.io/RigorousUlam2D.jl/dev/), [Zenodo](https://doi.org/10.5281/zenodo.24709291)): certified Ulam approximation of the stationary density of a map of the two-torus with additive uniform noise, the computations of a paper with M. J. Pacífico and R. Bioni Liberalquino, *Stationary densities of random maps with additive BV noise: existence, regularity and certified Ulam approximation*; data on Harvard Dataverse, [doi:10.7910/DVN/2OTJ8O](https://doi.org/10.7910/DVN/2OTJ8O).

{{figures u2d-lorenzlike-large}}

- [DiffusionExperiments.jl](https://github.com/orkolorko/DiffusionExperiments.jl): certified enclosures of the asymptotic variance of Birkhoff sums, the computations of a paper with J. Lírio and S. Galatolo, *High-accuracy certified computation of diffusion coefficients for deterministic and random dynamical systems* ([arXiv:2612.09220](https://arxiv.org/abs/2612.09220)).
- [PlateauExperiment.jl](https://github.com/orkolorko/PlateauExperiment.jl): an experiment on the Plateau map, for C. Lopez Vereau's thesis.
- [UnimodalNIO](https://github.com/orkolorko/UnimodalNIO): the numerical experiments of *How does noise induce order?*
- [LinearResponseNonlinearity](https://github.com/orkolorko/LinearResponseNonlinearity): Sage code for *A rigorous computational approach to linear response*.
- [compinvmeas-python-release-noise](https://github.com/orkolorko/compinvmeas-python-release-noise): computation of stationary measures of random dynamical systems, the release files from Maurizio Monge's homepage.
- [NoiseFourier.jl](https://github.com/orkolorko/NoiseFourier.jl): Fourier discretisations for random dynamical systems on the torus.
- [SelfConsistentLogisticNoise.jl](https://github.com/orkolorko/SelfConsistentLogisticNoise.jl) ([documentation](https://orkolorko.github.io/SelfConsistentLogisticNoise.jl/dev/)): fixed points of self-consistent noisy transfer operators for the logistic family.

## Teaching material

- [HSI](https://github.com/orkolorko/HSI): lecture notes and notebooks for the Hokkaido Summer Institute school on dynamics and computation; earlier years in [HSI2025](https://github.com/orkolorko/HSI2025), [HSI2024](https://github.com/orkolorko/HSI2024), [HSI2023](https://github.com/orkolorko/HSI2023) and [HokkaidoSchool](https://github.com/orkolorko/HokkaidoSchool).

## Other repositories

Earlier experiments and tools, as they were left:

- [PseudoSpectra](https://github.com/orkolorko/PseudoSpectra): early work on the computation of pseudospectra; [ExperimentsPseudospectra.jl](https://github.com/orkolorko/ExperimentsPseudospectra.jl), [ResolventFormalism](https://github.com/orkolorko/ResolventFormalism).
- [Fourier2D](https://github.com/orkolorko/Fourier2D): discretisation of stationary measures by two-dimensional Fourier series.
- [ResponseManneville](https://github.com/orkolorko/ResponseManneville), [ThermodynamicalRigorous.jl](https://github.com/orkolorko/ThermodynamicalRigorous.jl), [KanekoExperimentsCesar.jl](https://github.com/orkolorko/KanekoExperimentsCesar.jl), [ODEBZ](https://github.com/orkolorko/ODEBZ) (ODE experiments on the Belousov-Zhabotinsky reaction), [NewtonExperiments](https://github.com/orkolorko/NewtonExperiments) (experiments on Newton's method).
- [DiffCheckNumbers.jl](https://github.com/orkolorko/DiffCheckNumbers.jl): sparse differentiation arithmetic for Julia.
- [MatrixChainMultiplication.jl](https://github.com/orkolorko/MatrixChainMultiplication.jl): algorithms for the matrix chain multiplication problem.
- [taylor](https://github.com/orkolorko/taylor): Taylor arithmetic for Sage.
- [JuliaPisa2024](https://github.com/orkolorko/JuliaPisa2024), [NuovoPacchettoPisa.jl](https://github.com/orkolorko/NuovoPacchettoPisa.jl), [ExperimentsMultithreading.jl](https://github.com/orkolorko/ExperimentsMultithreading.jl).
- [Historical](https://github.com/orkolorko/Historical): older C++ code from my research, collected in one place, untidy and probably not working.
- [latex-article-template](https://github.com/orkolorko/latex-article-template), [julia-pkgtemplate](https://github.com/orkolorko/julia-pkgtemplate), [calculo_template_administra](https://github.com/orkolorko/calculo_template_administra): templates.

All of it is on [GitHub](https://github.com/orkolorko).
