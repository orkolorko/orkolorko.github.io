@def title = "Pesquisa"

# Pesquisa

Trabalho com provas assistidas por computador em teoria ergódica: métodos computacionais certificados que provam afirmações sobre as propriedades estatísticas de sistemas dinâmicos e processos estocásticos, como medidas invariantes e estacionárias, expoentes de Lyapunov, resposta linear e espectros de operadores de transferência. As ferramentas vêm de três áreas: sistemas dinâmicos e teoria ergódica, análise funcional (esquemas de discretização, propriedades espectrais de operadores regularizantes) e análise numérica certificada (álgebra linear certificada, métodos certificados para EDOs).

*Uma nota sobre terminologia.* Hoje escrevo *certificado* onde antes escrevia *rigoroso*. Um cálculo certificado devolve cada resultado junto com uma inclusão que comprovadamente contém o valor exato: um intervalo ou uma bola calculados com arredondamento para fora, com cotas provadas para os erros de truncamento e de discretização. *Rigoroso* descreve o padrão de um argumento, e toda prova deve atendê-lo; *certificado* nomeia a garantia associada aos números que um cálculo produz. Os títulos de artigos e palestras, e nomes de pacotes como RigorousInvariantMeasures.jl, mantêm a redação original.

## Temas de pesquisa

- [Ordem induzida por ruído](/pt/research/noise-induced-order/): como adicionar ruído a um sistema caótico pode torná-lo mais regular, das provas de existência assistidas por computador às demonstrações analíticas e às ressonâncias por trás da sua periodicidade estatística.
- [Aproximação certificada de medidas invariantes](/pt/research/invariant-measures/): discretizações do tipo Ulam de operadores de transferência com cotas de erro certificadas, resposta linear, coeficientes de difusão e convergência ao equilíbrio.
- [Espectros de operadores de transferência](/pt/research/transfer-operator-spectra/): inclusões certificadas de autovalores, ressonâncias e pseudoespectros, com o operador de Gauss-Kuzmin-Wirsing como caso de teste.
- [Sistemas dinâmicos aleatórios e expoentes de Lyapunov](/pt/research/random-dynamics/): medidas estacionárias e expoentes de Lyapunov de aplicações aleatórias, e a estrutura de aplicações aleatórias dirigidas por ruído markoviano.
- [Outros trabalhos](/pt/research/other/): folheações holomorfas, alvos encolhentes e a lei do logaritmo, projeto de trajetórias.

A lista de preprints e artigos publicados está na [versão em inglês desta página](/research/#preprints). O código por trás destes artigos está na página de [software](/pt/software/).
