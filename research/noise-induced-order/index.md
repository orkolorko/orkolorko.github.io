@def title = "Noise-induced order"

# Noise-induced order

Adding noise to a chaotic system can make it more regular: the Lyapunov exponent, positive for the deterministic system, becomes negative when noise of the right size is added. Matsumoto and Tsuda observed this numerically in a model of the Belousov-Zhabotinsky reaction; it is not obviously a theorem, and much of my work follows this one phenomenon.

- **Existence, by a computer-assisted proof.** With Galatolo and Monge we proved that noise-induced order exists in the Matsumoto-Tsuda model. The same method applied to the Lasota-Mackey map gave multiple sign changes of the Lyapunov exponent as the noise varies.
- **A proof by hand.** A computer-assisted proof gives the stationary measure and the exponent with certified errors, but not an argument that carries over to other systems; in *How does noise induce order?* I gave sufficient conditions in terms of the noise kernel and the shape of the map near the critical point.
- **How far it reaches.** With Blumenthal we proved noise-induced order for skew-products over a non-uniformly expanding base.
- **Statistical periodicity.** With Sato we relate the pseudoperiodic behaviour observed in noise-induced order to the Ruelle-Pollicott resonances of the annealed transfer operator, independently of dynamical stability; turning that into a mathematical theorem is what the work on [spectra of transfer operators](/research/transfer-operator-spectra/) is for.
- **More general noise.** With Barrientos and Malicet we study random maps driven by Markov noise rather than by a fixed kernel, and the continuity of the top Lyapunov exponent: see [random dynamical systems](/research/random-dynamics/).

{{figures bz-lyapunov nio-phase-diagram nio-lyapunov-resonances lasota-mackey}}

## Papers

- Y. Sato, I. Nisoli, *Statistical periodicity in noise-induced order from Ruelle-Pollicott resonances*, [arXiv:2607.18771](https://arxiv.org/abs/2607.18771) (2026).
- A. Blumenthal, I. Nisoli, *Noise induced order for skew-products over a non-uniformly expanding base*, Nonlinearity 35 (2022), [arXiv:2109.12183](https://arxiv.org/abs/2109.12183).
- T. Chihara, Y. Sato, I. Nisoli, S. Galatolo, *Existence of multiple noise-induced transitions in Lasota–Mackey maps*, Chaos 32 (2022), [arXiv:2102.11715](https://arxiv.org/abs/2102.11715).
- I. Nisoli, *How does noise induce order?*, J. Stat. Phys. 190 (2022), [arXiv:2003.08422](https://arxiv.org/abs/2003.08422).
- S. Galatolo, M. Monge, I. Nisoli, *Existence of noise induced order, a computer aided proof*, Nonlinearity 33 (2020), [arXiv:1702.07024](https://arxiv.org/abs/1702.07024).

{{howtocite}}

## Code

- [UnimodalNIO](https://github.com/orkolorko/UnimodalNIO): the numerical experiments of *How does noise induce order?*
- [compinvmeas-python-release-noise](https://github.com/orkolorko/compinvmeas-python-release-noise): code for the computation of stationary measures of random dynamical systems, from the release files on Maurizio Monge's homepage.
