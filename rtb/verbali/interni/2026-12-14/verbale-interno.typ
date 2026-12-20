#import "/templates/verbale-interno.typ": *
#import "/templates/verbale-interno.typ": _tabella
#import "/templates/diario-di-bordo.typ": colore-scuro

#let azioni-correlate(..ids) = [
  #linebreak()
  #text(size: 9pt, fill: colore-scuro)[*Attività correlate:* #ids.pos().join(", ")]
]
#let senza-azioni = [
  #linebreak()
  #text(size: 9pt, fill: colore-scuro)[*Attività correlate:* nessuna]
]
#let rif(..ids) = text(size: 9pt, fill: colore-scuro)[*Rif.* #ids.pos().join(", ")]

#let issue(n) = link("https://github.com/hex4dev/docs/issues/" + str(n))[\##n]

#let attivita(numero, ..righe) = _tabella(
  (auto, 1fr, 2.9cm, 2.4cm, 1.5cm),
  ("ID", "Attività", "Responsabile", "Scadenza", "Issue"),
  righe.pos().enumerate().map(((i, r)) => (
    [#(numero + "-A" + str(i + 1))],
    ..r.map(c => block(breakable: false, c)),
  )).flatten(),
)

#show: verbale-interno.with(
  numero: "VI-2026-12-14",
  data: "2026-12-14",
  ora-inizio: "15:05",
  ora-fine: "15:28",
  luogo: "Online (Discord)",
  verbalizzante: "Matteo Angelini",
  verificatore: "Alessandro Ravenna",
  approvazione: "Alessandro Zanier",
  presenti: (
    "Matteo Angelini",
    "Andrea Nogara",
    "Matilde Pedrocchi",
    "Alessandro Ravenna",
    "Alessandro Zanier",
  ),
  assenti: (
    "Francesco Bassani",
  ),
)

= Ordine del giorno
+ Valutare un incontro con il Prof. Cardin prima dell'RTB
+ Gestione delle PR
+ Avanzamento delle automazioni e convenzioni sulla verifica
+ Rapporti con la proponente
+ Avanzamento del PoC
+ Norma di Progetto
+ Riunione del 21
+ Calendario da realizzare per il gruppo per il dopo fine diari di bordo

== Valutare un incontro con il Prof. Cardin prima dell'RTB
Alcuni gruppi hanno effettuato un incontro con il Prof. Cardin in vista della milestone dell'RTB per discutere eventuali problemi nell'avanzamento. Il gruppo valuta se programmarne uno.

== Gestione delle PR
Il gruppo si accorge di alcune pr aperte da lungo tempo su cui si sta lavorando da molto. Si decide come good practice di chiudere le pr velocemente, possibilmente entro il proprio sprint.

== Avanzamento delle automazioni e convenzioni sulla verifica
I tool automatici per il completamento del campo del verificatore è quasi terminata ed è in fase di test su una repo privata prima di essere aggiunta. Alcuni file vanno rivisti per correggere l'assenza del campo, ma questo è già in atto e non richiede nuove decisioni. \
Per la verifica dei verbali, per cui la presenza del Verificatore può non essere garantita, è possibile chiedere la verifica a un altro membro, l'importante è che la verifica sia indipendente.

== Rapporti con la proponente
È stato inviato il verbale esterno dell'ultimo incontro. Il gruppo decide che non è al momento necessario un nuovo incontro.

== Uso di cartella 'common'
Alcuni documenti sono tenuti in una cartella 'common' poiché sono comuni sia alla RTB che al PB. Va valutato se è una pratica da mantenere o modificare.

== Avanzamento del PoC
Il Progettista è purtroppo assente alla riunione e non è possibile chiedere il suo avanzamento, il gruppo si allineerà con lui in maniera asincrona dopo il verbale. Il Programmatore e l'Analista si ribadiscono a disposizione nel caso il Progettista abbia bisogno di aiuto o chiarimenti.

== Norma di Progetto
La norma di Progetto non viene modificata da tempo. Si decide di valutare se ciò è necessario.

== Riunione del 21
Bisogna sapere in anticipo quante persone saranno presenti alla riunione del 21. Nel caso, sarà necessario valutare il suo spostamento.

== Calendario da realizzare per il gruppo per il dopo fine diari di bordo
Per il prossimo diario di bordo sarà necessario presentare un calendario di massima per le attività del gruppo. Questo verrà prodotto dal Responsabile contestualmente al Piano di Progetto.

= Decisioni
#decisioni(
  [È da valutare se è necessario ed opportuno un incontro con il Prof. Cardin. #azioni-correlate("A1")],
  [Non è al momento necessario un nuovo incontro con la proponente. #senza-azioni],
  [È da valutare l'uso della cartella 'common'. #azioni-correlate("A2")],
  [È da valutare se sono necessarie modifiche alla Norma di Progetto. #azioni-correlate("A3")],
  [Bisogna controllare la disponibilità del gruppo per la riunione del 21. #azioni-correlate("A4")],
  [Realizzare il calendario per il gruppo. #azioni-correlate("A5")],
)

= Attività da svolgere
#attivita(
  "VI-2026-12-14",
  ([#rif("D1")\ Valutare se è necessario e opportuno un incontro con il Prof. Cardin.], [Alessandro Zanier], [2026-12-21], []),
  ([#rif("D3")\ Valutare la correttezza dell'uso della cartella 'common'.], [Alessandro Zanier, Matilde Pedrocchi], [2026-12-21], []),
  ([#rif("D4")\ Valutare se sono necessario modifiche alla Norma di Progetto.], [Alessandro Zanier, Matilde Pedrocchi], [2026-12-21], []),
  ([#rif("D5")\ Controllare la disponibilità dei membri del gruppo per la riunione del 21. Se necessario, riprogrammarla.], [Matteo Angelini, Alessandro Zanier], [2026-12-19], []),
  ([#rif("D6")\ Realizzare il calendario delle prossime attività del gruppo.], [Alessandro Zanier], [2026-12-19], [#issue("111")])
)

= Prossima riunione
Lunedì 2026-12-21, ore 15:00, online (Discord).
