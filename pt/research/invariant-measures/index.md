@def title = "Aproximação certificada de medidas invariantes"

# Aproximação certificada de medidas invariantes

O operador de transferência de uma aplicação descreve como as medidas evoluem sob a dinâmica, e seus pontos fixos são as medidas invariantes. Trabalho com discretizações de operadores de transferência, como o esquema de Ulam, junto com cotas certificadas para a distância entre a densidade calculada e a verdadeira, de modo que as quantidades estatísticas do sistema saiam como intervalos que garantidamente as contêm.

- **O método.** Com Galatolo desenvolvi uma abordagem elementar para a aproximação certificada de medidas invariantes, e a apliquei a aplicações bidimensionais do tipo Lorenz; com Galatolo e Saussol, à velocidade de convergência ao equilíbrio e às taxas de escape. Com Galatolo, Monge e Poloni demos um quadro geral e a estratégia coarse-fine, para sistemas que satisfazem uma desigualdade de Lasota-Yorke, com estimativas a posteriori do tempo de mistura; está implementada em [RigorousInvariantMeasures.jl](/pt/software/).
- **Além das medidas invariantes.** Resposta linear (como a medida invariante muda com um parâmetro do sistema), para aplicações expansoras com Bahsoun, Galatolo e Niu e para aplicações intermitentes com Taylor-Crush; coeficientes de difusão para aplicações expansoras; medidas estacionárias de sistemas de funções iteradas; e, com Galatolo e Lucarini, medidas equivariantes e resposta linear para sistemas não autônomos.

{{figures u2d-henon u2d-lorenzlike diffusion-clt diffusion-poisson equivariant-measures lorenz2d intermittent}}

Os artigos e o código estão na [versão em inglês desta página](/research/invariant-measures/).

{{howtocite}}
