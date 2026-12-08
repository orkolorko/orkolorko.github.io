# Figures on the research, software and home pages

Each file comes from the arXiv e-print source of the paper named, or from the
RigorousInvariantMeasures.jl documentation; captions and links are in `utils.jl`
(`FIGURES`). Fetched and converted on nighthawk, 2026-12-07.

| file | source | conversion |
|---|---|---|
| bz-lyapunov.png | arXiv:1702.07024, `data_table.tex` (Table 1) | redrawn with `bz_lyapunov.jl` (Plots/GR), 1200 px |
| nio-phase-diagram.jpg | arXiv:2607.18771, `fig4new.jpg` | re-encoded, JPEG q84 |
| nio-lyapunov-resonances.jpg | arXiv:2607.18771, `fig1new.jpg` | resized to 900 px, JPEG q84 |
| lasota-mackey-bifurcation.png | arXiv:2102.11715, `LE_beta130.png` | pngquant |
| equivariant-measures.png | arXiv:2606.02889, `equivariantmeasuredpanel.pdf` | panels (e), (f) cropped, pdftoppm, 1200 px |
| lorenz2d-measure.png | arXiv:1402.5918, `lorenz_16384x1024_10x10.pdf` | pdftoppm, 1000 px |
| intermittent-response.png | arXiv:2201.03923, `PBLR.png` | pngquant (native 600 px) |
| resolvent-map.png | arXiv:2610.30530, `figures/map_rdb800l.pdf` | pdftoppm, 1200 px |
| pseudospectrum.png | arXiv:2507.09021, `Pseudospectrum_example.png` | pngquant (native 600 px) |
| gkw-eigenfunctions.png | arXiv:2602.19435, `figures/eigenfunctions_1_6.pdf` | pdftoppm, 1200 px |
| lyapunov-sign-regions.png | arXiv:2508.03895, `new_NIO_cross_annotated_axis.png` | pngquant (native 600 px) |
| mixing-heatmap.png | arXiv:2508.03895, `log_mixing5_heat.png` | pngquant (native 600 px) |
| cr3bp-trajectory.jpg | arXiv:2404.00721, `f4_optimal_trajectory_CR3BP.pdf` | pdftoppm, 800 px, JPEG q84 |
| rim-w-map.svg | RigorousInvariantMeasures.jl `main`, `docs/src/examples/W_map-10.svg` | copied |
| rim-induced-lsv.svg | same, `docs/src/examples/Induced_LSV-6.svg` | copied |
| rim-contracting-lorenz.svg | same, `docs/src/examples/2DContractingLorenz-4.svg` | copied |
| lorenz-flow-cusp.png | arXiv:1701.08743, `L3Dcusp-eps-converted-to.pdf` (xfig, drawn by M. J. Pacifico) | pdftoppm, 1000 px, pngquant |
| contracting-lorenz-map.png | arXiv:1701.08743, `Rovella-uni.pdf` (xfig, drawn by M. J. Pacifico) | pdftoppm, mirrored as `\reflectbox` prints it in the paper, 600 px, pngquant |
| u2d-henon.png | arXiv:2612.06793, `dynamics.henon_attractor.d0b864a.ibis.pdf` and `figures.density_henon_a77-256_d12.fb62b20.ibis.pdf` | pdftoppm (700 and 800 px), set side by side, 1400 px, pngquant |
| u2d-lorenzlike.png | arXiv:2612.06793, `figures.density_lorenz_a51-512_d12.fb62b20.ibis.pdf` (ξ = 51/256) | pdftoppm, 1000 px, pngquant |
| u2d-contracting-lorenz.png | arXiv:2612.06793, `figures.density_mlorenz_rho18-5_a51-256_d12.fb62b20.ibis.pdf` (ξ = 51/128) | pdftoppm, 1000 px, pngquant |
| u2d-lorenzlike-large-noise.png | arXiv:2612.06793, `figures.density_lorenz_a77-256_d12.fb62b20.ibis.pdf` (ξ = 77/128) | pdftoppm, 1000 px, pngquant |
| diffusion-variance-noise.png | arXiv:2612.09220, `images/sigma2_vs_noise.pdf` | pdftoppm, 1200 px, pngquant |
| diffusion-clt-histograms.png | arXiv:2612.09220, `images/birkhoff_histograms.pdf` | pdftoppm, 1200 px, pngquant |
| diffusion-density-poisson.png | arXiv:2612.09220, `images/density_poisson.pdf` | pdftoppm, 1200 px, pngquant |
