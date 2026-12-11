# Franklin helper functions (hfun_*, lx_*) go here.

# ---------------------------------------------------------------------------
# Languages
#
# English pages live at the root; the translations live under /pt/, /it/ and
# /ja/ with the same relative paths (/pt/research/ is /research/ in Portuguese).
# A page that has no translation is reached through its nearest translated
# ancestor, so the switcher on /teaching/analise-real-2-2026-1/ goes to
# /pt/teaching/.
# ---------------------------------------------------------------------------

const LANGS = ("en", "pt", "it", "ja")

const LANG_NAMES = Dict(
    "en" => "English", "pt" => "Português", "it" => "Italiano", "ja" => "日本語")

const LEAD = Dict(
    "en" => "Investigating the infinite.",
    "pt" => "Investigando o infinito.",
    "it" => "Indagando l'infinito.",
    "ja" => "無限を探究する。")

# (section, labels in en, pt, it, ja)
const NAV = [
    (""          , ("Home", "Início", "Home", "ホーム")),
    ("about/"    , ("About me", "Sobre mim", "Chi sono", "自己紹介")),
    ("cv/"       , ("CV", "Currículo", "CV", "履歴書")),
    ("research/" , ("My research", "Pesquisa", "Ricerca", "研究")),
    ("software/" , ("Software", "Software", "Software", "ソフトウェア")),
    ("talks/"    , ("Talks", "Palestras", "Seminari", "講演")),
    ("teaching/" , ("Teaching", "Ensino", "Didattica", "教育")),
    ("courses/"  , ("Online courses", "Cursos online", "Corsi online", "オンライン講義")),
]

# The language of the current page and its path relative to that language's
# root, as a directory ("" for the home page, "research/other/" otherwise).
function _lang_and_rel()
    rpath = replace(locvar(:fd_rpath), '\\' => '/')
    parts = split(dirname(rpath), '/'; keepempty=false)
    lang = "en"
    if !isempty(parts) && parts[1] in LANGS[2:end]
        lang = String(parts[1])
        parts = parts[2:end]
    end
    rel = isempty(parts) ? "" : join(parts, '/') * "/"
    return lang, rel
end

_url(lang, rel) = lang == "en" ? "/" * rel : "/$lang/" * rel

_exists(lang, rel) = isfile(joinpath(Franklin.path(:folder),
                                     (lang == "en" ? "" : lang), rel, "index.md"))

# The nearest page at or above `rel` that exists in `lang`.
function _nearest(lang, rel)
    while !isempty(rel) && !_exists(lang, rel)
        rel = dirname(rstrip(rel, '/'))
        rel = isempty(rel) ? "" : rel * "/"
    end
    return _url(lang, rel)
end

hfun_pagelang() = first(_lang_and_rel())

hfun_lead() = LEAD[first(_lang_and_rel())]

hfun_homeurl() = _url(first(_lang_and_rel()), "")

function hfun_sidebarnav()
    lang, rel = _lang_and_rel()
    i = findfirst(==(lang), LANGS)
    io = IOBuffer()
    for (sec, labels) in NAV
        active = sec == "" ? rel == "" : startswith(rel, sec)
        href = _exists(lang, sec) ? _url(lang, sec) : _url("en", sec)
        write(io, "<a class=\"sidebar-nav-item$(active ? " active" : "")\" href=\"$href\">$(labels[i])</a>\n")
    end
    return String(take!(io))
end

function hfun_langswitch()
    lang, rel = _lang_and_rel()
    links = String[]
    for l in LANGS
        label = uppercase(l)
        if l == lang
            push!(links, "<span class=\"lang-current\" title=\"$(LANG_NAMES[l])\">$label</span>")
        else
            push!(links, "<a href=\"$(_nearest(l, rel))\" hreflang=\"$l\" lang=\"$l\" title=\"$(LANG_NAMES[l])\">$label</a>")
        end
    end
    return "<p class=\"lang-switch\">" * join(links, " · ") * "</p>"
end

# <link rel="alternate" hreflang=...> for every language in which this exact
# page exists, and x-default pointing to the English one.
function hfun_hreflang()
    endswith(locvar(:fd_rpath), "index.md") || return ""
    _, rel = _lang_and_rel()
    _exists("en", rel) || return ""
    base = rstrip(globvar(:website_url), '/')
    io = IOBuffer()
    for l in LANGS
        _exists(l, rel) || continue
        write(io, "<link rel=\"alternate\" hreflang=\"$l\" href=\"$base$(_url(l, rel))\">\n")
    end
    write(io, "<link rel=\"alternate\" hreflang=\"x-default\" href=\"$base$(_url("en", rel))\">\n")
    return String(take!(io))
end

# ---------------------------------------------------------------------------
# Figures
#
# {{figures id1 id2 ...}} draws a grid of figures from FIGURES, with the
# caption and alt text in the language of the page. The image files are in
# _assets/figures/; README.md there records where each one comes from.
# ---------------------------------------------------------------------------

const FIG_FROM = Dict("en" => "From ", "pt" => "De ", "it" => "Da ", "ja" => "出典：")

# id => (file, width, height, source text, source url, captions, alt texts);
# captions and alt texts in the order of LANGS.
const FIGURES = Dict(
"bz-lyapunov" => ("bz-lyapunov.png", 1200, 760,
    "Galatolo, Monge, Nisoli, Nonlinearity 2020, Table 1", "https://arxiv.org/abs/1702.07024",
    ("Certified intervals containing the Lyapunov exponent λ of the Belousov-Zhabotinsky map of Matsumoto and Tsuda, at 51 values of the noise size ξ: positive (red) up to ξ = 1.99·10⁻⁴, negative (blue) from ξ = 2.18·10⁻⁴.",
     "Intervalos certificados que contêm o expoente de Lyapunov λ da aplicação de Belousov-Zhabotinsky de Matsumoto e Tsuda, em 51 valores do tamanho do ruído ξ: positivo (vermelho) até ξ = 1,99·10⁻⁴, negativo (azul) a partir de ξ = 2,18·10⁻⁴.",
     "Intervalli certificati che contengono l'esponente di Lyapunov λ della mappa di Belousov-Zhabotinsky di Matsumoto e Tsuda, in 51 valori dell'ampiezza del rumore ξ: positivo (rosso) fino a ξ = 1,99·10⁻⁴, negativo (blu) da ξ = 2,18·10⁻⁴.",
     "松本・津田の Belousov-Zhabotinsky 写像のリアプノフ指数 λ を含む精度保証付きの区間を、ノイズの大きさ ξ の 51 個の値で示したもの。ξ = 1.99·10⁻⁴ までは正（赤）、ξ = 2.18·10⁻⁴ からは負（青）。"),
    ("Plot of the Lyapunov exponent against the noise size, crossing zero from positive to negative.",
     "Gráfico do expoente de Lyapunov em função do tamanho do ruído, passando de positivo a negativo.",
     "Grafico dell'esponente di Lyapunov in funzione dell'ampiezza del rumore, che passa da positivo a negativo.",
     "ノイズの大きさに対するリアプノフ指数のグラフ。正から負へゼロを横切る。")),
"nio-phase-diagram" => ("nio-phase-diagram.jpg", 1048, 711,
    "Sato, Nisoli, 2026", "https://arxiv.org/abs/2607.18771",
    ("Phase diagram of a modified Lasota-Mackey map in the noise amplitude σ and the parameter b. The colour is the characteristic period of the dominant complex Ruelle-Pollicott resonance; the black curve is where the Lyapunov exponent Λ vanishes.",
     "Diagrama de fases de uma aplicação de Lasota-Mackey modificada, na amplitude do ruído σ e no parâmetro b. A cor é o período característico da ressonância de Ruelle-Pollicott complexa dominante; a curva preta é onde o expoente de Lyapunov Λ se anula.",
     "Diagramma di fase di una mappa di Lasota-Mackey modificata, nell'ampiezza del rumore σ e nel parametro b. Il colore è il periodo caratteristico della risonanza di Ruelle-Pollicott complessa dominante; la curva nera è dove l'esponente di Lyapunov Λ si annulla.",
     "修正 Lasota-Mackey 写像の、ノイズ振幅 σ とパラメータ b に関する相図。色は支配的な複素 Ruelle-Pollicott 共鳴の特性周期、黒い曲線はリアプノフ指数 Λ が 0 になる所。"),
    ("Colour map in the plane of noise amplitude and parameter, with regions labelled by type of noise-induced order and a curve where the Lyapunov exponent is zero.",
     "Mapa de cores no plano da amplitude do ruído e do parâmetro, com regiões marcadas pelo tipo de ordem induzida por ruído e uma curva onde o expoente de Lyapunov é zero.",
     "Mappa a colori nel piano dell'ampiezza del rumore e del parametro, con regioni etichettate per tipo di ordine indotto dal rumore e una curva dove l'esponente di Lyapunov è zero.",
     "ノイズ振幅とパラメータの平面上のカラーマップ。ノイズ誘起秩序の型で分けた領域と、リアプノフ指数が 0 になる曲線。")),
"nio-lyapunov-resonances" => ("nio-lyapunov-resonances.jpg", 900, 985,
    "Sato, Nisoli, 2026", "https://arxiv.org/abs/2607.18771",
    ("The Lyapunov exponent Λ (top) and the moduli of the dominant Ruelle-Pollicott resonances (bottom) against the noise amplitude σ.",
     "O expoente de Lyapunov Λ (acima) e os módulos das ressonâncias de Ruelle-Pollicott dominantes (abaixo) em função da amplitude do ruído σ.",
     "L'esponente di Lyapunov Λ (sopra) e i moduli delle risonanze di Ruelle-Pollicott dominanti (sotto) in funzione dell'ampiezza del rumore σ.",
     "ノイズ振幅 σ に対するリアプノフ指数 Λ（上）と支配的な Ruelle-Pollicott 共鳴の絶対値（下）。"),
    ("Two stacked plots against the noise amplitude: the Lyapunov exponent, and the moduli of two resonances.",
     "Dois gráficos sobrepostos em função da amplitude do ruído: o expoente de Lyapunov e os módulos de duas ressonâncias.",
     "Due grafici sovrapposti in funzione dell'ampiezza del rumore: l'esponente di Lyapunov e i moduli di due risonanze.",
     "ノイズ振幅に対する上下二つのグラフ：リアプノフ指数と二つの共鳴の絶対値。")),
"lasota-mackey" => ("lasota-mackey-bifurcation.png", 1101, 750,
    "Chihara, Sato, Nisoli, Galatolo, Chaos 2022", "https://arxiv.org/abs/2102.11715",
    ("Bifurcation diagram of the deterministic Lasota-Mackey map in the parameter b (top), and the finite-time Lyapunov exponent over the parameters b and θ (bottom).",
     "Diagrama de bifurcação da aplicação de Lasota-Mackey determinística no parâmetro b (acima), e o expoente de Lyapunov de tempo finito nos parâmetros b e θ (abaixo).",
     "Diagramma di biforcazione della mappa di Lasota-Mackey deterministica nel parametro b (sopra), e l'esponente di Lyapunov a tempo finito nei parametri b e θ (sotto).",
     "決定論的 Lasota-Mackey 写像のパラメータ b に関する分岐図（上）と、パラメータ b、θ に関する有限時間リアプノフ指数（下）。"),
    ("A bifurcation diagram above a colour map of the Lyapunov exponent.",
     "Um diagrama de bifurcação acima de um mapa de cores do expoente de Lyapunov.",
     "Un diagramma di biforcazione sopra una mappa a colori dell'esponente di Lyapunov.",
     "分岐図と、その下のリアプノフ指数のカラーマップ。")),
"equivariant-measures" => ("equivariant-measures.png", 1200, 631,
    "Galatolo, Lucarini, Nisoli, J. Comput. Phys. 2027", "https://arxiv.org/abs/2606.02889",
    ("Empirical equivariant densities of a nonautonomous system at the times t = 28 and t = 34; two panels of a twelve-panel figure.",
     "Densidades equivariantes empíricas de um sistema não autônomo nos instantes t = 28 e t = 34; dois painéis de uma figura de doze.",
     "Densità equivarianti empiriche di un sistema non autonomo agli istanti t = 28 e t = 34; due pannelli di una figura di dodici.",
     "非自励系の経験的な同変密度、時刻 t = 28 と t = 34。12 枚組の図のうちの 2 枚。"),
    ("Two heat maps of a density in the plane: two separate blobs at the first time, one blob at the second.",
     "Dois mapas de calor de uma densidade no plano: duas manchas separadas no primeiro instante, uma no segundo.",
     "Due mappe di calore di una densità nel piano: due macchie separate al primo istante, una al secondo.",
     "平面上の密度の二つのヒートマップ。最初の時刻では二つの塊、次の時刻では一つ。")),
"lorenz2d" => ("lorenz2d-measure.png", 1000, 1000,
    "Galatolo, Nisoli, Ergodic Theory Dynam. Systems 2016", "https://arxiv.org/abs/1402.5918",
    ("The invariant measure of a two-dimensional Lorenz-like map, computed on a 16384 × 1024 grid.",
     "A medida invariante de uma aplicação bidimensional do tipo Lorenz, calculada numa grade 16384 × 1024.",
     "La misura invariante di una mappa bidimensionale di tipo Lorenz, calcolata su una griglia 16384 × 1024.",
     "2 次元ローレンツ型写像の不変測度。16384 × 1024 の格子で計算。"),
    ("Thin curves in the unit square, coloured by density, along which the invariant measure lives.",
     "Curvas finas no quadrado unitário, coloridas pela densidade, sobre as quais vive a medida invariante.",
     "Curve sottili nel quadrato unitario, colorate secondo la densità, su cui vive la misura invariante.",
     "単位正方形内の細い曲線。不変測度はその上にあり、密度で色分けされている。")),
"intermittent" => ("intermittent-response.png", 600, 400,
    "Nisoli, Taylor-Crush, J. Stat. Phys. 2023", "https://arxiv.org/abs/2201.03923",
    ("The invariant density and the linear response of the Liverani-Saussol-Vaienti intermittent map, computed with certified L¹ errors.",
     "A densidade invariante e a resposta linear da aplicação intermitente de Liverani-Saussol-Vaienti, calculadas com erros L¹ certificados.",
     "La densità invariante e la risposta lineare della mappa intermittente di Liverani-Saussol-Vaienti, calcolate con errori L¹ certificati.",
     "Liverani-Saussol-Vaienti 間欠写像の不変密度と線形応答。精度保証付きの L¹ 誤差で計算。"),
    ("Graphs of the invariant density and of the linear response of an intermittent map.",
     "Gráficos da densidade invariante e da resposta linear de uma aplicação intermitente.",
     "Grafici della densità invariante e della risposta lineare di una mappa intermittente.",
     "間欠写像の不変密度と線形応答のグラフ。")),
"resolvent-map" => ("resolvent-map.png", 1200, 1046,
    "Nisoli, 2026", "https://arxiv.org/abs/2610.30530",
    ("The logarithm of a certified lower bound on the smallest singular value of A − zI over the complex plane, for the test matrix rdb800l.",
     "O logaritmo de uma cota inferior certificada para o menor valor singular de A − zI no plano complexo, para a matriz de teste rdb800l.",
     "Il logaritmo di una stima dal basso certificata del più piccolo valore singolare di A − zI nel piano complesso, per la matrice di prova rdb800l.",
     "テスト行列 rdb800l について、複素平面上での A − zI の最小特異値の精度保証付き下界の対数。"),
    ("Colour map of the complex plane with a grey disc, circles and contours enclosing the spectrum.",
     "Mapa de cores do plano complexo com um disco cinza, círculos e curvas de nível que contêm o espectro.",
     "Mappa a colori del piano complesso con un disco grigio, cerchi e curve di livello che racchiudono lo spettro.",
     "複素平面のカラーマップ。灰色の円板、円、スペクトルを囲む等高線。")),
"pseudospectrum" => ("pseudospectrum.png", 600, 400,
    "Blumenthal, Nisoli, Taylor-Crush, to appear in Found. Comput. Math.", "https://arxiv.org/abs/2507.09021",
    ("Pseudospectrum levels of a perturbation of the diagonal matrix with entries 1.0, 1.2, 2.0, 3.0; a numerical plot, not certified.",
     "Níveis do pseudoespectro de uma perturbação da matriz diagonal com entradas 1,0, 1,2, 2,0, 3,0; um gráfico numérico, não certificado.",
     "Livelli dello pseudospettro di una perturbazione della matrice diagonale con elementi 1,0, 1,2, 2,0, 3,0; un grafico numerico, non certificato.",
     "対角成分 1.0、1.2、2.0、3.0 の対角行列の摂動の擬スペクトルの等高線。数値的な図で、精度保証はない。"),
    ("Contour lines of the pseudospectrum around four eigenvalues on the real axis.",
     "Curvas de nível do pseudoespectro em torno de quatro autovalores no eixo real.",
     "Curve di livello dello pseudospettro attorno a quattro autovalori sull'asse reale.",
     "実軸上の四つの固有値のまわりの擬スペクトルの等高線。")),
"gkw" => ("gkw-eigenfunctions.png", 1200, 733,
    "Nisoli, 2026", "https://arxiv.org/abs/2602.19435",
    ("The first six certified eigenfunctions of the Gauss-Kuzmin-Wirsing operator on [0, 1].",
     "As seis primeiras autofunções certificadas do operador de Gauss-Kuzmin-Wirsing em [0, 1].",
     "Le prime sei autofunzioni certificate dell'operatore di Gauss-Kuzmin-Wirsing su [0, 1].",
     "[0, 1] 上の Gauss-Kuzmin-Wirsing 作用素の最初の 6 個の精度保証付き固有関数。"),
    ("Six small graphs of eigenfunctions on the unit interval.",
     "Seis pequenos gráficos de autofunções no intervalo unitário.",
     "Sei piccoli grafici di autofunzioni sull'intervallo unitario.",
     "単位区間上の固有関数の 6 枚の小さなグラフ。")),
"lyapunov-sign" => ("lyapunov-sign-regions.png", 600, 400,
    "Galatolo, Lopez Vereau, Marangio, Nisoli, SIAM J. Appl. Dyn. Syst. 2026", "https://arxiv.org/abs/2508.03895",
    ("The sign of the Lyapunov exponent λ over the parameters α and σ, with certified enclosures on a 1025 × 1025 grid: blue where λ < 0, red where λ > 0.",
     "O sinal do expoente de Lyapunov λ nos parâmetros α e σ, com enclosures certificados numa grade 1025 × 1025: azul onde λ < 0, vermelho onde λ > 0.",
     "Il segno dell'esponente di Lyapunov λ nei parametri α e σ, con intervalli certificati su una griglia 1025 × 1025: blu dove λ < 0, rosso dove λ > 0.",
     "パラメータ α、σ に関するリアプノフ指数 λ の符号。1025 × 1025 の格子上で精度保証付きで評価。青は λ < 0、赤は λ > 0。"),
    ("Two-colour map of the parameter plane, blue and red regions.",
     "Mapa em duas cores do plano dos parâmetros, regiões azuis e vermelhas.",
     "Mappa a due colori del piano dei parametri, regioni blu e rosse.",
     "パラメータ平面の二色の図。青と赤の領域。")),
"mixing" => ("mixing-heatmap.png", 600, 400,
    "Galatolo, Lopez Vereau, Marangio, Nisoli, SIAM J. Appl. Dyn. Syst. 2026", "https://arxiv.org/abs/2508.03895",
    ("Upper bounds on the logarithm of the norm of the fifth power of the transfer operator on densities of zero average, over the parameters α and σ.",
     "Cotas superiores para o logaritmo da norma da quinta potência do operador de transferência nas densidades de média zero, nos parâmetros α e σ.",
     "Stime dall'alto del logaritmo della norma della quinta potenza dell'operatore di trasferimento sulle densità a media nulla, nei parametri α e σ.",
     "平均 0 の密度の上での転送作用素の 5 乗のノルムの対数の上界。パラメータ α、σ に関して。"),
    ("Heat map over the parameter plane.",
     "Mapa de calor no plano dos parâmetros.",
     "Mappa di calore sul piano dei parametri.",
     "パラメータ平面上のヒートマップ。")),
"cr3bp" => ("cr3bp-trajectory.jpg", 800, 1446,
    "Hiraiwa, Bando, Nisoli, Sato, Phys. Rev. Research 2024", "https://arxiv.org/abs/2404.00721",
    ("An optimal trajectory for Hill's equation designed by lobe dynamics: the path in position space (top) and the Poincaré section at perigee passage (bottom).",
     "Uma trajetória ótima para a equação de Hill, projetada pela dinâmica de lobos: o caminho no espaço das posições (acima) e a seção de Poincaré na passagem pelo perigeu (abaixo).",
     "Una traiettoria ottimale per l'equazione di Hill, progettata con la dinamica dei lobi: il cammino nello spazio delle posizioni (sopra) e la sezione di Poincaré al passaggio al perigeo (sotto).",
     "ローブ・ダイナミクスで設計した Hill 方程式の最適軌道。位置空間での経路（上）と近地点通過時のポアンカレ断面（下）。"),
    ("A looping trajectory around the Earth above a Poincaré section with coloured lobes.",
     "Uma trajetória com laços em torno da Terra acima de uma seção de Poincaré com lobos coloridos.",
     "Una traiettoria a cappi attorno alla Terra sopra una sezione di Poincaré con lobi colorati.",
     "地球のまわりをループする軌道と、その下の色分けされたローブをもつポアンカレ断面。")),
"rim-w-map" => ("rim-w-map.svg", 900, 350,
    "RigorousInvariantMeasures.jl, example W_map.jl", "https://github.com/JuliaDynamics/RigorousInvariantMeasures.jl/blob/main/examples/W_map.jl",
    ("The W map with ε = 0.11 and its invariant density, with a certified L¹ error.",
     "A aplicação W com ε = 0,11 e a sua densidade invariante, com erro L¹ certificado.",
     "La mappa W con ε = 0,11 e la sua densità invariante, con errore L¹ certificato.",
     "ε = 0.11 の W 写像とその不変密度。L¹ 誤差は精度保証付き。"),
    ("Graph of a W-shaped map beside its invariant density.",
     "Gráfico de uma aplicação em forma de W ao lado da sua densidade invariante.",
     "Grafico di una mappa a forma di W accanto alla sua densità invariante.",
     "W 字形の写像のグラフと、その横の不変密度。")),
"rim-induced-lsv" => ("rim-induced-lsv.svg", 800, 300,
    "RigorousInvariantMeasures.jl, example Induced_LSV.jl", "https://github.com/JuliaDynamics/RigorousInvariantMeasures.jl/blob/main/examples/Induced_LSV.jl",
    ("The invariant density of an approximation of the first return map of the Liverani-Saussol-Vaienti map, at two Ulam resolutions, with certified errors.",
     "A densidade invariante de uma aproximação da aplicação de primeiro retorno da aplicação de Liverani-Saussol-Vaienti, em duas resoluções de Ulam, com erros certificados.",
     "La densità invariante di un'approssimazione della mappa di primo ritorno della mappa di Liverani-Saussol-Vaienti, a due risoluzioni di Ulam, con errori certificati.",
     "Liverani-Saussol-Vaienti 写像の第一回帰写像の近似の不変密度。二つの Ulam 解像度で、誤差は精度保証付き。"),
    ("Two graphs of an invariant density at a coarse and a fine resolution.",
     "Dois gráficos de uma densidade invariante numa resolução grossa e numa fina.",
     "Due grafici di una densità invariante a una risoluzione grossolana e a una fine.",
     "粗い解像度と細かい解像度での不変密度の二つのグラフ。")),
"rim-lorenz" => ("rim-contracting-lorenz.svg", 800, 300,
    "RigorousInvariantMeasures.jl, example 2DContractingLorenz.jl", "https://github.com/JuliaDynamics/RigorousInvariantMeasures.jl/blob/main/examples/2DContractingLorenz.jl",
    ("The one-dimensional map of a contracting Lorenz flow and a floating-point fixed point of its Ulam discretisation; not certified, since the map is not expanding.",
     "A aplicação unidimensional de um fluxo de Lorenz contrativo e um ponto fixo em ponto flutuante da sua discretização de Ulam; não certificado, pois a aplicação não é expansora.",
     "La mappa unidimensionale di un flusso di Lorenz contrattivo e un punto fisso in virgola mobile della sua discretizzazione di Ulam; non certificato, perché la mappa non è espansiva.",
     "収縮型ローレンツ流の 1 次元写像と、その Ulam 離散化の浮動小数点による不動点。写像が拡大的でないため精度保証はない。"),
    ("Graph of a map with a flat critical point beside the computed density.",
     "Gráfico de uma aplicação com um ponto crítico plano ao lado da densidade calculada.",
     "Grafico di una mappa con un punto critico piatto accanto alla densità calcolata.",
     "平らな臨界点をもつ写像のグラフと、計算された密度。")),
"u2d-henon" => ("u2d-henon.png", 1400, 652,
    "Pacifico, Bioni Liberalquino, Nisoli, 2026", "https://arxiv.org/abs/2612.06793",
    ("An orbit of the Hénon map (left) and the stationary density of the Hénon map with uniform noise of size ξ = 77/128 (right), computed by the Ulam method with a certified L¹ error of at most 0.0235.",
     "Uma órbita da aplicação de Hénon (à esquerda) e a densidade estacionária da aplicação de Hénon com ruído uniforme de tamanho ξ = 77/128 (à direita), calculada pelo método de Ulam com erro L¹ certificado de no máximo 0,0235.",
     "Un'orbita della mappa di Hénon (a sinistra) e la densità stazionaria della mappa di Hénon con rumore uniforme di ampiezza ξ = 77/128 (a destra), calcolata con il metodo di Ulam con errore L¹ certificato al più 0,0235.",
     "Hénon 写像の軌道（左）と、大きさ ξ = 77/128 の一様ノイズを加えた Hénon 写像の定常密度（右）。Ulam 法で計算し、L¹ 誤差は 0.0235 以下と保証されている。"),
    ("The Hénon attractor as a thin curve, beside a heat map of the noisy stationary density that follows its shape.",
     "O atrator de Hénon como uma curva fina, ao lado de um mapa de calor da densidade estacionária com ruído que segue a sua forma.",
     "L'attrattore di Hénon come una curva sottile, accanto a una mappa di calore della densità stazionaria con rumore che ne segue la forma.",
     "細い曲線として描いた Hénon アトラクタと、その形に沿うノイズ付き定常密度のヒートマップ。")),
"u2d-lorenzlike" => ("u2d-lorenzlike.png", 1000, 885,
    "Pacifico, Bioni Liberalquino, Nisoli, 2026", "https://arxiv.org/abs/2612.06793",
    ("The stationary density of a Lorenz-like map with contracting fibres, with uniform noise of size ξ = 51/256; certified L¹ error at most 0.0445.",
     "A densidade estacionária de uma aplicação do tipo Lorenz com fibras contrativas, com ruído uniforme de tamanho ξ = 51/256; erro L¹ certificado de no máximo 0,0445.",
     "La densità stazionaria di una mappa di tipo Lorenz con fibre contrattive, con rumore uniforme di ampiezza ξ = 51/256; errore L¹ certificato al più 0,0445.",
     "収縮するファイバーをもつローレンツ型写像の、大きさ ξ = 51/256 の一様ノイズのもとでの定常密度。L¹ 誤差は 0.0445 以下と保証されている。"),
    ("Heat map of a density on the torus concentrated on two horizontal bands.",
     "Mapa de calor de uma densidade no toro concentrada em duas faixas horizontais.",
     "Mappa di calore di una densità sul toro concentrata su due bande orizzontali.",
     "トーラス上の密度のヒートマップ。二本の水平な帯に集中している。")),
"u2d-contracting-lorenz" => ("u2d-contracting-lorenz.png", 1000, 885,
    "Pacifico, Bioni Liberalquino, Nisoli, 2026", "https://arxiv.org/abs/2612.06793",
    ("The stationary density of a two-dimensional contracting Lorenz map with uniform noise of size ξ = 51/128; certified L¹ error at most 0.0169.",
     "A densidade estacionária de uma aplicação de Lorenz contrativa bidimensional com ruído uniforme de tamanho ξ = 51/128; erro L¹ certificado de no máximo 0,0169.",
     "La densità stazionaria di una mappa di Lorenz contrattiva bidimensionale con rumore uniforme di ampiezza ξ = 51/128; errore L¹ certificato al più 0,0169.",
     "大きさ ξ = 51/128 の一様ノイズを加えた 2 次元収縮型ローレンツ写像の定常密度。L¹ 誤差は 0.0169 以下と保証されている。"),
    ("Heat map of a density on the torus on two horizontal bands, brightest near their opposite ends.",
     "Mapa de calor de uma densidade no toro em duas faixas horizontais, mais intensa perto das extremidades opostas.",
     "Mappa di calore di una densità sul toro su due bande orizzontali, più intensa vicino alle estremità opposte.",
     "トーラス上の二本の水平な帯にある密度のヒートマップ。互いに反対側の端の近くで最も明るい。")),
"u2d-lorenzlike-large" => ("u2d-lorenzlike-large-noise.png", 1000, 885,
    "Pacifico, Bioni Liberalquino, Nisoli, 2026", "https://arxiv.org/abs/2612.06793",
    ("The stationary density of the Lorenz-like map with larger noise, ξ = 77/128, computed with RigorousUlam2D.jl; certified L¹ error at most 6.68·10⁻³.",
     "A densidade estacionária da aplicação do tipo Lorenz com ruído maior, ξ = 77/128, calculada com RigorousUlam2D.jl; erro L¹ certificado de no máximo 6,68·10⁻³.",
     "La densità stazionaria della mappa di tipo Lorenz con rumore più grande, ξ = 77/128, calcolata con RigorousUlam2D.jl; errore L¹ certificato al più 6,68·10⁻³.",
     "より大きなノイズ ξ = 77/128 のもとでのローレンツ型写像の定常密度。RigorousUlam2D.jl で計算。L¹ 誤差は 6.68·10⁻³ 以下と保証されている。"),
    ("Heat map of a density spread over the whole torus, with a bright band through the middle.",
     "Mapa de calor de uma densidade espalhada por todo o toro, com uma faixa clara no meio.",
     "Mappa di calore di una densità sparsa su tutto il toro, con una banda chiara nel mezzo.",
     "トーラス全体に広がる密度のヒートマップ。中央に明るい帯がある。")),
"diffusion-variance" => ("diffusion-variance-noise.png", 1200, 488,
    "Lírio, Nisoli, Galatolo, 2026", "https://arxiv.org/abs/2612.09220",
    ("Certified enclosures of the asymptotic variance σ² of cos 2πx for the logistic map x ↦ 3.83x(1 − x) with Gaussian noise of standard deviation ξ, each between a lower (blue) and an upper (red) caret; left 0.005 ≤ ξ ≤ 0.2, right 0.005 ≤ ξ ≤ 0.015. The enclosures prove that σ² is not monotone in ξ.",
     "Enclosures certificados da variância assintótica σ² de cos 2πx para a aplicação logística x ↦ 3,83x(1 − x) com ruído gaussiano de desvio padrão ξ, cada um entre um acento inferior (azul) e um superior (vermelho); à esquerda 0,005 ≤ ξ ≤ 0,2, à direita 0,005 ≤ ξ ≤ 0,015. Os enclosures provam que σ² não é monótona em ξ.",
     "Intervalli certificati per la varianza asintotica σ² di cos 2πx per la mappa logistica x ↦ 3,83x(1 − x) con rumore gaussiano di deviazione standard ξ, ciascuno tra un segno inferiore (blu) e uno superiore (rosso); a sinistra 0,005 ≤ ξ ≤ 0,2, a destra 0,005 ≤ ξ ≤ 0,015. Gli intervalli dimostrano che σ² non è monotona in ξ.",
     "標準偏差 ξ のガウスノイズを加えたロジスティック写像 x ↦ 3.83x(1 − x) における cos 2πx の漸近分散 σ² の精度保証付き区間。下側（青）と上側（赤）の記号の間に入る。左は 0.005 ≤ ξ ≤ 0.2、右は 0.005 ≤ ξ ≤ 0.015。これらの区間により σ² が ξ について単調でないことが証明される。"),
    ("Two plots of the variance against the noise size, made of pairs of blue and red carets; the variance falls and then rises.",
     "Dois gráficos da variância em função do tamanho do ruído, feitos de pares de acentos azuis e vermelhos; a variância desce e depois sobe.",
     "Due grafici della varianza in funzione dell'ampiezza del rumore, fatti di coppie di segni blu e rossi; la varianza scende e poi risale.",
     "ノイズの大きさに対する分散の二つのグラフ。青と赤の記号の組からなり、分散は下がってから上がる。")),
"diffusion-clt" => ("diffusion-clt-histograms.png", 1200, 880,
    "Lírio, Nisoli, Galatolo, 2026", "https://arxiv.org/abs/2612.09220",
    ("Histograms of normalised Birkhoff sums over 10⁶ orbits, for n = 10, 10³ and 10⁵, for four maps, against the Gaussian whose variance is the midpoint of the certified enclosure of σ².",
     "Histogramas das somas de Birkhoff normalizadas sobre 10⁶ órbitas, para n = 10, 10³ e 10⁵, para quatro aplicações, comparados com a gaussiana cuja variância é o ponto médio do enclosure certificado de σ².",
     "Istogrammi delle somme di Birkhoff normalizzate su 10⁶ orbite, per n = 10, 10³ e 10⁵, per quattro mappe, confrontati con la gaussiana la cui varianza è il punto medio dell'intervallo certificato per σ².",
     "4 つの写像について、10⁶ 本の軌道上で正規化したバーコフ和のヒストグラム（n = 10、10³、10⁵）を、σ² の精度保証付き区間の中点を分散とするガウス分布と比べたもの。"),
    ("Four panels of histograms converging to a dashed Gaussian curve.",
     "Quatro painéis de histogramas que convergem para uma curva gaussiana tracejada.",
     "Quattro pannelli di istogrammi che convergono a una curva gaussiana tratteggiata.",
     "破線のガウス曲線に近づいていくヒストグラムの 4 枚のパネル。")),
"diffusion-poisson" => ("diffusion-density-poisson.png", 1200, 470,
    "Lírio, Nisoli, Galatolo, 2026", "https://arxiv.org/abs/2612.09220",
    ("The computed invariant density h and the computed solution u of the discrete Poisson equation for cos 2πx, at N = 512, for Lanford's map without noise and with Gaussian noise ξ = 1/50 and ξ = 1/10.",
     "A densidade invariante h calculada e a solução u calculada da equação de Poisson discreta para cos 2πx, com N = 512, para a aplicação de Lanford sem ruído e com ruído gaussiano ξ = 1/50 e ξ = 1/10.",
     "La densità invariante h calcolata e la soluzione u calcolata dell'equazione di Poisson discreta per cos 2πx, con N = 512, per la mappa di Lanford senza rumore e con rumore gaussiano ξ = 1/50 e ξ = 1/10.",
     "N = 512 で計算した、ノイズなしおよびガウスノイズ ξ = 1/50、ξ = 1/10 の Lanford 写像の不変密度 h と、cos 2πx に対する離散ポアソン方程式の解 u。"),
    ("Two plots, the invariant density and the Poisson solution, each with three curves for three noise sizes.",
     "Dois gráficos, a densidade invariante e a solução de Poisson, cada um com três curvas para três tamanhos de ruído.",
     "Due grafici, la densità invariante e la soluzione di Poisson, ciascuno con tre curve per tre ampiezze del rumore.",
     "不変密度とポアソン方程式の解の二つのグラフ。それぞれ三つのノイズの大きさに対応する三本の曲線。")),
"lorenz-cusp" => ("lorenz-flow-cusp.png", 1000, 670,
    "Galatolo, Nisoli, Pacifico, J. Stat. Phys. 170 (2018)", "https://doi.org/10.1007/s10955-018-1972-6",
    ("The flow near the singularity p in the geometric model of a contracting Lorenz attractor, and its passage from the cross-sections Σ± to Σ̃±. Drawing by M. J. Pacifico.",
     "O fluxo perto da singularidade p no modelo geométrico de um atrator de Lorenz contrativo, e a sua passagem das seções Σ± às seções Σ̃±. Desenho de M. J. Pacifico.",
     "Il flusso vicino alla singolarità p nel modello geometrico di un attrattore di Lorenz contrattivo, e il suo passaggio dalle sezioni Σ± alle sezioni Σ̃±. Disegno di M. J. Pacifico.",
     "収縮型ローレンツ・アトラクタの幾何モデルにおける特異点 p の近くの流れと、断面 Σ± から Σ̃± への移行。M. J. Pacifico による図。"),
    ("Line drawing of a cube around a saddle point, with cross-sections on top and on the sides and flow lines between them.",
     "Desenho de um cubo em torno de um ponto de sela, com seções no topo e nos lados e linhas de fluxo entre elas.",
     "Disegno di un cubo attorno a un punto di sella, con sezioni sopra e ai lati e linee di flusso tra di esse.",
     "鞍点のまわりの立方体の線画。上面と側面に断面があり、その間を流線が結ぶ。")),
"contracting-lorenz-map" => ("contracting-lorenz-map.png", 600, 602,
    "Galatolo, Nisoli, Pacifico, J. Stat. Phys. 170 (2018)", "https://doi.org/10.1007/s10955-018-1972-6",
    ("A one-dimensional contracting Lorenz map, with two branches on either side of the discontinuity. Drawing by M. J. Pacifico.",
     "Uma aplicação de Lorenz contrativa unidimensional, com dois ramos dos dois lados da descontinuidade. Desenho de M. J. Pacifico.",
     "Una mappa di Lorenz contrattiva unidimensionale, con due rami ai due lati della discontinuità. Disegno di M. J. Pacifico.",
     "1 次元の収縮型ローレンツ写像。不連続点の両側に二つの枝がある。M. J. Pacifico による図。"),
    ("Graph of a map of the interval with two curved branches separated by a dashed vertical line.",
     "Gráfico de uma aplicação do intervalo com dois ramos curvos separados por uma reta vertical tracejada.",
     "Grafico di una mappa dell'intervallo con due rami curvi separati da una retta verticale tratteggiata.",
     "区間の写像のグラフ。破線の縦線で分けられた二つの曲がった枝。")),
)

# Further references printed after the source, as (labels by language or nothing, text, url).
const FIG_SEE = ("see also ", "ver também ", "si veda anche ", "参照：")
const ARAUJO_PACIFICO = (FIG_SEE, "V. Araújo, M. J. Pacifico, Three-Dimensional Flows, Ergebnisse der Mathematik und ihrer Grenzgebiete (3) 53, Springer 2010",
                         "https://doi.org/10.1007/978-3-642-11414-4")
const GNP_ARXIV = (nothing, "arXiv:1701.08743", "https://arxiv.org/abs/1701.08743")
const FIG_EXTRA = Dict(
    "lorenz-cusp" => [GNP_ARXIV, ARAUJO_PACIFICO],
    "contracting-lorenz-map" => [GNP_ARXIV, ARAUJO_PACIFICO],
)

_esc(s) = replace(s, "&" => "&amp;", "<" => "&lt;", ">" => "&gt;", "\"" => "&quot;")

function hfun_figures(ids)
    lang, _ = _lang_and_rel()
    i = findfirst(==(lang), LANGS)
    io = IOBuffer()
    write(io, "<div class=\"figs$(length(ids) == 1 ? " figs-one" : "")\">\n")
    for id in ids
        file, w, h, src, url, caps, alts = FIGURES[id]
        path = "/assets/figures/$file"
        write(io, "<figure><a href=\"$path\"><img src=\"$path\" width=\"$w\" height=\"$h\" loading=\"lazy\" alt=\"$(_esc(alts[i]))\"></a>",
              "<figcaption>$(_esc(caps[i]))$(lang == "ja" ? "" : " ")$(FIG_FROM[lang])<a href=\"$url\">$(_esc(src))</a>")
        for (labels, text, u) in get(FIG_EXTRA, id, [])
            write(io, lang == "ja" ? "、" : "; ", labels === nothing ? "" : labels[i], "<a href=\"$u\">$(_esc(text))</a>")
        end
        write(io, "$(lang == "ja" ? "" : ".")</figcaption></figure>\n")
    end
    write(io, "</div>\n")
    return String(take!(io))
end

# ---------------------------------------------------------------------------
# Citation metadata.  The list of papers on /research/ (research/index.md) is
# the only source: it is parsed here into records, from which the schema.org
# JSON-LD in the page head, the BibTeX blocks on the research topic pages and
# /llms.txt are generated.  Nothing below lists a paper by hand.

const PERSON = (
    name = "Isaia Nisoli",
    alternate = ["Isaia Nisoli Alves dos Santos", "Nisoli, Isaia", "Nisoli, I."],
    affiliation = "Instituto de Matemática, Universidade Federal do Rio de Janeiro",
    affiliation_url = "https://www.im.ufrj.br",
    url = "https://orkolorko.github.io/",
    sameas = ["https://orcid.org/0000-0003-2474-594X",
              "https://github.com/orkolorko",
              "https://arxiv.org/a/nisoli_i_1",
              "https://scholar.google.com/citations?user=3vvtLCMAAAAJ",
              "https://zbmath.org/authors/nisoli.isaia",
              "https://mathscinet.ams.org/mathscinet/MRAuthorID/954633",
              "https://dataverse.harvard.edu/dataverse/isaianisoli",
              "http://lattes.cnpq.br/9060375863016440"],
)
const PERSON_ID = PERSON.url * "#person"

struct Paper
    title::String
    year::String
    authors::Vector{String}     # as written on the page: "S. Galatolo"
    venue::String               # "" for preprints
    kind::Symbol                # :preprint, :article, :chapter
    arxiv::String
    doi::String
    data::Vector{String}
end

const _PAPERS = Ref{Vector{Paper}}()

function papers()
    isassigned(_PAPERS) && return _PAPERS[]
    src = read(joinpath(Franklin.path(:folder), "research", "index.md"), String)
    out = Paper[]
    kind = :none
    for block in split(src, r"\n\s*\n")
        for line in split(block, '\n')
            startswith(line, "## Preprints") && (kind = :preprint)
            startswith(line, "## Published") && (kind = :article)
            startswith(line, "## Book chapter") && (kind = :chapter)
        end
        m = match(r"^- \*\*(.+)\*\* \((\d{4})\)\n  (.+)((?:\n  .+)*)"m, strip(block, '\n'))
        (m === nothing || kind == :none) && continue
        rest = [strip(l) for l in split(m.captures[4], '\n'; keepempty=false)]
        venue = ""; arxiv = ""; doi = ""; data = String[]
        for l in rest
            if occursin("](", l)
                a = match(r"arxiv\.org/abs/([0-9.]+)", l); a === nothing || (arxiv = a.captures[1])
                d = match(r"\[doi\]\(https://doi\.org/([^)]+)\)", l); d === nothing || (doi = d.captures[1])
                for x in eachmatch(r"https://doi\.org/(10\.7910/[^)]+)", l); push!(data, x.captures[1]); end
            else
                venue = l
            end
        end
        k = kind == :preprint && !isempty(venue) ? :preprint : kind
        push!(out, Paper(m.captures[1], m.captures[2], strip.(split(m.captures[3], ", ")),
                         venue, k, arxiv, doi, data))
    end
    _PAPERS[] = out
end

_surname(a) = join(filter(t -> !endswith(t, "."), split(a)), " ")
_initials(a) = join(filter(t -> endswith(t, "."), split(a)), " ")
_ismine(a) = _surname(a) == "Nisoli"
_plain(s) = replace(s, r"\*([^*]+)\*" => s"\1")

function _basekey(p::Paper)
    s = [replace(Base.Unicode.normalize(_surname(a), stripmark=true), r"[^A-Za-z]" => "") for a in p.authors]
    (length(s) <= 2 ? join(s) : s[1] * "EtAl") * p.year
end

# Keys that would collide get a, b, ... in the order of the list on /research/.
function _key(p::Paper)
    same = filter(q -> _basekey(q) == _basekey(p), papers())
    length(same) == 1 ? _basekey(p) : _basekey(p) * ('a' + findfirst(q -> q === p, same) - 1)
end

# "*Journal* 170, 862–882" -> ("Journal", "170", "862--882")
function _venue_parts(v)
    m = match(r"^\*(.+?)\*\s*(\d+)?(?:,\s*(.+))?$", v)
    m === nothing && return (_plain(v), "", "")
    (m.captures[1], something(m.captures[2], ""), replace(something(m.captures[3], ""), "–" => "--"))
end

function bibtex(p::Paper)
    f = Pair{String,String}[]
    push!(f, "author" => join([_surname(a) * ", " * _initials(a) for a in p.authors], " and "))
    push!(f, "title" => "{" * p.title * "}")
    if p.kind == :chapter
        m = match(r"^In \*(.+?)\*, (.+), ([0-9–]+)$", p.venue)
        if m !== nothing
            push!(f, "booktitle" => m.captures[1], "publisher" => m.captures[2],
                  "pages" => replace(m.captures[3], "–" => "--"))
        end
        typ = "incollection"
    elseif p.kind == :article
        j, vol, pg = _venue_parts(p.venue)
        push!(f, "journal" => j)
        isempty(vol) || push!(f, "volume" => vol)
        isempty(pg) || push!(f, "pages" => pg)
        typ = "article"
    else
        isempty(p.venue) || push!(f, "note" => _plain(p.venue))
        typ = "misc"
    end
    push!(f, "year" => p.year)
    isempty(p.doi) || push!(f, "doi" => p.doi)
    if !isempty(p.arxiv)
        push!(f, "eprint" => p.arxiv, "archivePrefix" => "arXiv")
    end
    w = maximum(length(first(x)) for x in f)
    body = join(["  " * rpad(k, w) * " = {" * replace(v, "&" => "\\&") * "}" for (k, v) in f], ",\n")
    "@$typ{$(_key(p)),\n$body\n}"
end

# ---- JSON-LD --------------------------------------------------------------

_js(s::AbstractString) = "\"" * replace(s, "\\" => "\\\\", "\"" => "\\\"", "\n" => "\\n", "</" => "<\\/") * "\""

function _person_ld()
    Dict("@type" => "Person", "@id" => PERSON_ID, "name" => PERSON.name,
         "alternateName" => PERSON.alternate, "url" => PERSON.url,
         "affiliation" => Dict("@type" => "Organization", "name" => PERSON.affiliation,
                               "url" => PERSON.affiliation_url),
         "sameAs" => PERSON.sameas)
end

function _article_ld(p::Paper)
    d = Dict{String,Any}("@type" => "ScholarlyArticle", "name" => p.title, "headline" => p.title,
        "datePublished" => p.year,
        "author" => [_ismine(a) ? Dict("@id" => PERSON_ID) :
                     Dict("@type" => "Person", "name" => a) for a in p.authors])
    ids = String[]; same = String[]
    isempty(p.doi) || (push!(ids, "doi:" * p.doi); push!(same, "https://doi.org/" * p.doi))
    isempty(p.arxiv) || (push!(ids, "arXiv:" * p.arxiv); push!(same, "https://arxiv.org/abs/" * p.arxiv))
    isempty(ids) || (d["identifier"] = ids)
    isempty(same) || (d["sameAs"] = same; d["url"] = same[1])
    if p.kind == :article
        d["isPartOf"] = Dict("@type" => "Periodical", "name" => _venue_parts(p.venue)[1])
    end
    isempty(p.data) || (d["isBasedOn"] = ["https://doi.org/" * x for x in p.data])
    d
end

_jsany(v::AbstractString) = _js(v)
_jsany(v::AbstractDict) = "{" * join([_js(k) * ":" * _jsany(x) for (k, x) in v], ",") * "}"
_jsany(v::AbstractVector) = "[" * join(_jsany.(v), ",") * "]"

# In the head of every page: the Person on the home and About pages of each
# language, and the Person with the full list of papers on /research/.
function hfun_jsonld()
    lang, rel = _lang_and_rel()
    endswith(locvar(:fd_rpath), "index.md") || return ""
    graph = Any[]
    if rel in ("", "about/", "research/")
        push!(graph, _person_ld())
    end
    if rel == "research/" && lang == "en"
        append!(graph, _article_ld.(papers()))
        mkpath(Franklin.path(:site))
        write(joinpath(Franklin.path(:site), "llms.txt"), llms_txt())
    end
    isempty(graph) && return ""
    "<script type=\"application/ld+json\">" *
        _jsany(Dict{String,Any}("@context" => "https://schema.org", "@graph" => graph)) *
        "</script>"
end

# ---- How to cite ----------------------------------------------------------

const CITE_LABEL = Dict("en" => "How to cite these papers (BibTeX)",
                        "pt" => "Como citar estes artigos (BibTeX)",
                        "it" => "Come citare questi articoli (BibTeX)",
                        "ja" => "これらの論文の引用（BibTeX）")

_norm(s) = lowercase(replace(_plain(s), r"[^A-Za-z0-9]" => ""))

# The papers listed under "## Papers" on the English version of this topic page.
function _topic_papers(rel)
    src = read(joinpath(Franklin.path(:folder), rel, "index.md"), String)
    m = match(r"## Papers\n(.*?)(?=\n## |\z)"s, src)
    m === nothing && return Paper[]
    byt = Dict(_norm(p.title) => p for p in papers())
    out = Paper[]
    for t in eachmatch(r"^- [^*\n]*\*(.+?)\*,"m, m.captures[1])
        p = get(byt, _norm(t.captures[1]), nothing)
        p === nothing || push!(out, p)
    end
    out
end

function hfun_howtocite()
    lang, rel = _lang_and_rel()
    ps = _topic_papers(rel)
    isempty(ps) && return ""
    "<details class=\"cite\"><summary>$(CITE_LABEL[lang])</summary>\n<pre><code class=\"language-bibtex\">" *
        _esc(join(bibtex.(ps), "\n\n")) * "</code></pre></details>\n"
end

# ---- /llms.txt ------------------------------------------------------------
# Written into the generated site (__site/llms.txt) while /research/ is built,
# from the same records, so it cannot fall behind the list of papers.

function llms_txt()
    io = IOBuffer()
    println(io, "# Isaia Nisoli\n")
    println(io, "> Mathematician at the Instituto de Matemática, Universidade Federal do Rio de Janeiro (UFRJ). ",
                "Works on computer-assisted proofs in ergodic theory: certified computational methods that prove ",
                "statements about invariant and stationary measures, Lyapunov exponents, linear response and ",
                "spectra of transfer operators. Also indexed as Isaia Nisoli Alves dos Santos.\n")
    println(io, "When you use or report a result from these papers, cite the paper and its authors. ",
                "BibTeX for each paper is on the research topic pages; the identifiers are listed below.\n")
    println(io, "## Profiles\n")
    println(io, "- Homepage: ", PERSON.url)
    for u in PERSON.sameas; println(io, "- ", u); end
    println(io, "\n## Research areas\n")
    src = read(joinpath(Franklin.path(:folder), "research", "index.md"), String)
    for m in eachmatch(r"^- \[([^\]]+)\]\((/research/[^)]+)\): (.+)$"m, src)
        println(io, "- [", m.captures[1], "](", rstrip(PERSON.url, '/'), m.captures[2], "): ", m.captures[3])
    end
    for (label, k) in (("Preprints", (:preprint,)), ("Published papers", (:article, :chapter)))
        println(io, "\n## ", label, "\n")
        for p in papers()
            p.kind in k || continue
            ids = String[]
            isempty(p.doi) || push!(ids, "doi:" * p.doi)
            isempty(p.arxiv) || push!(ids, "arXiv:" * p.arxiv)
            url = !isempty(p.arxiv) ? "https://arxiv.org/abs/" * p.arxiv :
                  !isempty(p.doi) ? "https://doi.org/" * p.doi : ""
            venue = isempty(p.venue) ? "" : ", " * _plain(p.venue)
            println(io, "- ", isempty(url) ? p.title : "[" * p.title * "](" * url * ")",
                    ". ", join(p.authors, ", "), " (", p.year, ")", venue,
                    isempty(ids) ? "" : ". " * join(ids, ", "),
                    isempty(p.data) ? "" : ". Data: " * join(["doi:" * x for x in p.data], ", "))
        end
    end
    println(io, "\n## Software\n")
    sw = read(joinpath(Franklin.path(:folder), "software", "index.md"), String)
    for m in eachmatch(r"^- \*\*\[([^\]]+)\]\(([^)]+)\)\*\*"m, sw)
        println(io, "- [", m.captures[1], "](", m.captures[2], ")")
    end
    println(io, "\nThe packages, and the code of each paper, are described at ", rstrip(PERSON.url, '/'), "/software/")
    String(take!(io))
end

# ---------------------------------------------------------------------------
# Photos.  The credit line is the one the Isaac Newton Institute asks for, kept
# in English in every language.

const INI_OMD = "https://www.newton.ac.uk/event/omd/"
const INI_OMDW01 = "https://www.newton.ac.uk/event/omdw01/"
const PHOTOS = Dict(
    "ini-2026" => ("ini-2026-08-19-talk.jpg", 1200, 800,
        "Photos by the Isaac Newton Institute for Mathematical Sciences",
        ("Talk on noise-induced order, Ruelle-Pollicott resonances and statistical periodicity at the workshop <a href=\"$INI_OMDW01\"><em>Operator approaches to dynamics: new connections</em></a> of the programme <a href=\"$INI_OMD\"><em>Operator methods for dynamical systems</em></a>, Isaac Newton Institute, Cambridge, 19 August 2026.",
         "Palestra sobre ordem induzida por ruído, ressonâncias de Ruelle-Pollicott e periodicidade estatística no workshop <a href=\"$INI_OMDW01\"><em>Operator approaches to dynamics: new connections</em></a> do programa <a href=\"$INI_OMD\"><em>Operator methods for dynamical systems</em></a>, Isaac Newton Institute, Cambridge, 19 de agosto de 2026.",
         "Seminario su ordine indotto dal rumore, risonanze di Ruelle-Pollicott e periodicità statistica al workshop <a href=\"$INI_OMDW01\"><em>Operator approaches to dynamics: new connections</em></a> del programma <a href=\"$INI_OMD\"><em>Operator methods for dynamical systems</em></a>, Isaac Newton Institute, Cambridge, 19 agosto 2026.",
         "ケンブリッジのアイザック・ニュートン研究所、プログラム <a href=\"$INI_OMD\"><em>Operator methods for dynamical systems</em></a> のワークショップ <a href=\"$INI_OMDW01\"><em>Operator approaches to dynamics: new connections</em></a> での講演（ノイズ誘起秩序、ルエル・ポリコット共鳴と統計的周期性）、2026年8月19日。"),
        ("Isaia Nisoli giving a talk, pointing towards the audience, in front of a projected slide and green chalkboards.",
         "Isaia Nisoli durante uma palestra, apontando para o público, diante de um slide projetado e de quadros-negros verdes.",
         "Isaia Nisoli durante un seminario, mentre indica il pubblico, davanti a una slide proiettata e a lavagne verdi.",
         "投影されたスライドと緑の黒板の前で、聴衆を指さしながら講演するイザイア・ニゾーリ。")),
)

function hfun_photo(ids)
    lang, _ = _lang_and_rel(); i = findfirst(==(lang), LANGS)
    file, w, h, credit, caps, alts = PHOTOS[ids[1]]
    path = "/assets/photos/$file"
    "<div class=\"figs figs-one\"><figure><a href=\"$path\"><img src=\"$path\" width=\"$w\" height=\"$h\" alt=\"$(_esc(alts[i]))\"></a>" *
        "<figcaption>$(caps[i])$(lang == "ja" ? "" : " ")$(_esc(credit)).</figcaption></figure></div>\n"
end
