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
