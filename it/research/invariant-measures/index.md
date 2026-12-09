@def title = "Approssimazione certificata di misure invarianti"

# Approssimazione certificata di misure invarianti

L'operatore di trasferimento di una mappa descrive come evolvono le misure sotto la dinamica, e i suoi punti fissi sono le misure invarianti. Lavoro su discretizzazioni degli operatori di trasferimento, come lo schema di Ulam, insieme a stime certificate della distanza tra la densità calcolata e quella vera, in modo che le quantità statistiche del sistema escano come intervalli che le contengono con certezza.

- **Il metodo.** Con Galatolo ho sviluppato un approccio elementare all'approssimazione certificata di misure invarianti, e l'ho applicato a mappe bidimensionali di tipo Lorenz; con Galatolo e Saussol, alla velocità di convergenza all'equilibrio e ai tassi di fuga. Con Galatolo, Monge e Poloni abbiamo dato un quadro generale e la strategia coarse-fine, per sistemi che soddisfano una disuguaglianza di Lasota-Yorke, con stime a posteriori del tempo di mescolamento; è implementata in [RigorousInvariantMeasures.jl](/it/software/).
- **Oltre le misure invarianti.** Risposta lineare (come cambia la misura invariante con un parametro del sistema), per mappe espansive con Bahsoun, Galatolo e Niu e per mappe intermittenti con Taylor-Crush; coefficienti di diffusione per mappe espansive; misure stazionarie di sistemi di funzioni iterate; e, con Galatolo e Lucarini, misure equivarianti e risposta lineare per sistemi non autonomi.

{{figures u2d-henon u2d-lorenzlike diffusion-clt diffusion-poisson equivariant-measures lorenz2d intermittent}}

Gli articoli e il codice sono nella [versione inglese di questa pagina](/research/invariant-measures/).

{{howtocite}}
