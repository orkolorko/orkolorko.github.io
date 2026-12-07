@def title = "ソフトウェア"

# ソフトウェア

論文の計算は [Julia](https://julialang.org) で、主に中点・半径形式のボール演算で行っています。各数は中心と半径で表され、各演算は正確な結果を含むボールを返します。パッケージは公開されており、[RigorousInvariantMeasures.jl](https://github.com/JuliaDynamics/RigorousInvariantMeasures.jl)、[BallArithmetic.jl](https://github.com/JuliaBallArithmetic/BallArithmetic.jl)、[CertifiedPseudospectra.jl](https://github.com/JuliaBallArithmetic/CertifiedPseudospectra.jl) は Julia の General レジストリに登録されていて、`] add` でインストールできます。

{{figures rim-w-map rim-induced-lsv rim-lorenz}}

ガウス写像の論文の計算コードは [GKWExperiments.jl](https://github.com/orkolorko/GKWExperiments.jl) にあります。

パッケージ、各論文のコード、その他のリポジトリの一覧は[このページの英語版](/software/)にあります。すべてのコードは [GitHub](https://github.com/orkolorko) にあります。
