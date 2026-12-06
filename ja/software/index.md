@def title = "ソフトウェア"
@def review = "pending"
<!-- REVIEW: Japanese translation drafted by Claude on 2026-12-06, not yet reviewed by Isaia. Remove this comment and the review variable once checked. -->

# ソフトウェア

論文の計算は [Julia](https://julialang.org) で、主に中心・半径型の区間演算（ボール演算）で行っています。各数は中心と半径で表され、各演算は正確な結果を含むボールを返します。パッケージは公開されており、RigorousInvariantMeasures.jl、BallArithmetic.jl、CertifiedPseudospectra.jl は Julia の General レジストリに登録されていて、`] add` でインストールできます。

パッケージ、各論文のコード、その他のリポジトリの一覧は[このページの英語版](/software/)にあります。すべてのコードは [GitHub](https://github.com/orkolorko) にあります。
