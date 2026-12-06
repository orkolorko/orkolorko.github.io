@def title = "不変測度の精度保証付き近似"
@def review = "pending"
<!-- REVIEW: Japanese translation drafted by Claude on 2026-12-06, not yet reviewed by Isaia. Remove this comment and the review variable once checked. -->

# 不変測度の精度保証付き近似

写像の転送作用素は、力学のもとで測度がどう変化するかを記述し、その不動点が不変測度です。ウラム法などの転送作用素の離散化と、計算された密度と真の密度との距離の精度保証付き評価を研究しています。これにより、系の統計量はそれを確実に含む区間として得られます。

- **方法。** Galatolo との共同研究で、不変測度の精度保証付き近似への初等的なアプローチを開発し、2次元ローレンツ型写像に適用しました。Galatolo、Saussol とは、平衡への収束の速さと脱出率に適用しました。Galatolo、Monge、Poloni とは、ラソタ・ヨーク不等式を満たす系に対する一般的な枠組みと coarse-fine 戦略を、混合時間の事後評価とともに与えました。これは [RigorousInvariantMeasures.jl](/ja/software/) に実装されています。
- **不変測度を超えて。** 線形応答（系のパラメータとともに不変測度がどう変わるか）を、拡大写像について Bahsoun、Galatolo、Niu と、間欠写像について Taylor-Crush と研究しました。ほかに拡大写像の拡散係数、反復関数系の定常測度、そして Galatolo、Lucarini と非自励系の同変測度と線形応答を研究しました。

論文とコードは[このページの英語版](/research/invariant-measures/)にあります。
