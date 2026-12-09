@def title = "Ordine indotto dal rumore"

# Ordine indotto dal rumore

Aggiungere rumore a un sistema caotico può renderlo più regolare: l'esponente di Lyapunov, positivo per il sistema deterministico, diventa negativo quando si aggiunge rumore della giusta ampiezza. Matsumoto e Tsuda lo hanno osservato numericamente in un modello della reazione di Belousov-Zhabotinsky; non è ovviamente un teorema, e buona parte del mio lavoro segue questo fenomeno.

- **Esistenza, con una dimostrazione assistita dal calcolatore.** Con Galatolo e Monge abbiamo dimostrato che l'ordine indotto dal rumore esiste nel modello di Matsumoto-Tsuda. Lo stesso metodo applicato alla mappa di Lasota-Mackey ha dato più cambi di segno dell'esponente di Lyapunov al variare del rumore.
- **Una dimostrazione analitica.** Una dimostrazione assistita dal calcolatore dà la misura stazionaria e l'esponente con errori certificati, ma non un argomento che si trasporti ad altri sistemi; in *How does noise induce order?* ho dato condizioni sufficienti in termini del nucleo del rumore e della forma della mappa vicino al punto critico.
- **Fin dove arriva.** Con Blumenthal abbiamo dimostrato l'ordine indotto dal rumore per skew product su una base non uniformemente espansiva.
- **Periodicità statistica.** Con Sato colleghiamo il comportamento pseudoperiodico osservato nell'ordine indotto dal rumore alle risonanze di Ruelle-Pollicott dell'operatore di trasferimento annealed, indipendentemente dalla stabilità dinamica; trasformarlo in un teorema matematico è lo scopo del lavoro sugli [spettri di operatori di trasferimento](/it/research/transfer-operator-spectra/).
- **Rumore più generale.** Con Barrientos e Malicet studiamo mappe aleatorie guidate da rumore markoviano invece che da un nucleo fissato, e la continuità del massimo esponente di Lyapunov: si veda [sistemi dinamici aleatori](/it/research/random-dynamics/).

{{figures bz-lyapunov nio-phase-diagram nio-lyapunov-resonances lasota-mackey}}

Gli articoli e il codice sono nella [versione inglese di questa pagina](/research/noise-induced-order/).

{{howtocite}}
