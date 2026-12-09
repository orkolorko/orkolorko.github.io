@def title = "Ordem induzida por ruído"

# Ordem induzida por ruído

Adicionar ruído a um sistema caótico pode torná-lo mais regular: o expoente de Lyapunov, positivo para o sistema determinístico, torna-se negativo quando se adiciona ruído da intensidade certa. Matsumoto e Tsuda observaram isso numericamente em um modelo da reação de Belousov-Zhabotinsky; não é obviamente um teorema, e boa parte do meu trabalho segue este fenômeno.

- **Existência, por uma prova assistida por computador.** Com Galatolo e Monge provamos que a ordem induzida por ruído existe no modelo de Matsumoto-Tsuda. O mesmo método aplicado à aplicação de Lasota-Mackey deu múltiplas mudanças de sinal do expoente de Lyapunov quando o ruído varia.
- **Uma demonstração analítica.** Uma prova assistida por computador dá a medida estacionária e o expoente com erros certificados, mas não um argumento que se estenda a outros sistemas; em *How does noise induce order?* dei condições suficientes em termos do núcleo do ruído e da forma da aplicação perto do ponto crítico.
- **Até onde vai.** Com Blumenthal provamos a ordem induzida por ruído para produtos torcidos sobre uma base não uniformemente expansora.
- **Periodicidade estatística.** Com Sato relacionamos o comportamento pseudoperiódico observado na ordem induzida por ruído às ressonâncias de Ruelle-Pollicott do operador de transferência annealed, independentemente da estabilidade dinâmica; transformar isso em um teorema matemático é o objetivo do trabalho sobre [espectros de operadores de transferência](/pt/research/transfer-operator-spectra/).
- **Ruído mais geral.** Com Barrientos e Malicet estudamos aplicações aleatórias dirigidas por ruído markoviano em vez de um núcleo fixo, e a continuidade do maior expoente de Lyapunov: ver [sistemas dinâmicos aleatórios](/pt/research/random-dynamics/).

{{figures bz-lyapunov nio-phase-diagram nio-lyapunov-resonances lasota-mackey}}

Os artigos e o código estão na [versão em inglês desta página](/research/noise-induced-order/).

{{howtocite}}
