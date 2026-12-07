# Certified Lyapunov exponent enclosures of the BZ map against the noise size, from
# Table 1 of Galatolo, Monge, Nisoli, arXiv:1702.07024 (data_table.tex of the e-print).
# julia --project=<env with Plots> bz_lyapunov.jl data_table.tex outbase
ENV["GKSwstype"] = "100"
using Plots; gr()
rows = Tuple{Float64,Float64,Float64}[]
for line in eachline(ARGS[1])
    (startswith(line, "%") || !occursin("&", line)) && continue
    c = strip.(split(line, "&"))
    m = match(r"([0-9.]+)\\times 10\^\{(-?\d+)\}", c[1]); xi = parse(Float64, m[1]) * 10.0^parse(Int, m[2])
    m = match(r"(-?)([0-9.]*)\^\{([0-9.]+)\}_\{([0-9.]+)\}\\times 10\^\{(-?\d+)\}", c[end])
    s = m[1] == "-" ? -1 : 1; e = 10.0^parse(Int, m[5])
    a = s * parse(Float64, m[2] * m[3]) * e; b = s * parse(Float64, m[2] * m[4]) * e
    push!(rows, (xi, min(a, b), max(a, b)))
end
xi = first.(rows); lo = getindex.(rows, 2); hi = getindex.(rows, 3)
col = [l > 0 ? RGB(0.75, 0.22, 0.17) : h < 0 ? RGB(0.13, 0.40, 0.67) : RGB(0.4, 0.4, 0.4) for (l, h) in zip(lo, hi)]
p = hline([0.0]; color = :black, ls = :dash, lw = 1, label = false)
scatter!(p, xi, (lo .+ hi) ./ 2; xscale = :log10, yerror = ((hi .- lo) ./ 2, (hi .- lo) ./ 2),
    mc = col, msc = col, ms = 4, label = false, xlabel = "ξ", ylabel = "λ",
    xticks = ([1e-4, 1e-3, 1e-2], ["10⁻⁴", "10⁻³", "10⁻²"]), xlims = (7e-5, 1.1e-2),
    guidefontsize = 14, tickfontsize = 11, size = (600, 380), dpi = 200, framestyle = :box,
    left_margin = 2Plots.mm, bottom_margin = 2Plots.mm)
savefig(p, ARGS[2] * ".svg"); savefig(p, ARGS[2] * ".png")
println(length(rows), " rows; ", count(>(0), lo), " with λ > 0, ", count(<(0), hi), " with λ < 0")
