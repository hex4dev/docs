#import "/templates/verbale-interno.typ": *
#import "/templates/verbale-interno.typ": _tabella
#import "/templates/diario-di-bordo.typ": colore-scuro

// Tracciabilità decisione ↔ attività: ogni decisione rimanda alle attività
// che la attuano e ogni attività rimanda alla decisione da cui discende.
#let azioni-correlate(..ids) = [
  #linebreak()
  #text(size: 9pt, fill: colore-scuro)[*Attività correlate:* #ids.pos().join(", ")]
]
#let senza-azioni = [
  #linebreak()
  #text(size: 9pt, fill: colore-scuro)[*Attività correlate:* nessuna]
]
#let rif(..ids) = text(size: 9pt, fill: colore-scuro)[*Rif.* #ids.pos().join(", ")]

// Issue GitHub collegata a un'attività. Per aggiungere il link, sostituire
// la cella vuota [] con [#issue(NN)], dove NN è il numero dell'issue.
#let issue(n) = link("https://github.com/hex4dev/docs/issues/" + str(n))[\##n]

// Tabella delle attività con colonna per il link all'issue GitHub.
// Ogni riga: (attività, responsabile, scadenza, issue).
#let attivita(numero, ..righe) = _tabella(
  (auto, 1fr, 2.9cm, 2.4cm, 1.5cm),
  ("ID", "Attività", "Responsabile", "Scadenza", "Issue"),
  righe.pos().enumerate().map(((i, r)) => (
    [#(numero + "-A" + str(i + 1))],
    ..r.map(c => block(breakable: false, c)),
  )).flatten(),
)

#show: verbale-interno.with(
  numero: "VI-2026-12-21",
  data: "2026-12-21",
  ora-inizio: "15:05",
  ora-fine: "16:10",
  luogo: "Online (Discord)",
  verificatore: "Alessandro Zanier",
  verbalizzante: "Matteo Angelini",
  presenti: (
    "Matteo Angelini",
    "Francesco Bassani",
    "Matilde Pedrocchi",
    "Alessandro Zanier",
    "Andrea Nogara",
    "Alessandro Ravenna",

  ),
  assenti: (
  ),
)

= Ordine del giorno
+ Retrospettiva Sprint 3
+ Ruoli Sprint 4
+ Errori in alcuni documenti da correggere
+ Incontri con Proponente e prof.Cardin
+ Avanzamento del PoC
+ Preventivi e consuntivi
+ Prossime riunioni

= Resoconto

== Retrospettiva Sprint 3
Il Responsabile dello Sprint 3 compila la sezione relativa al consuntivo, retrospettiva e aggiornamento del preventivo a finire dello Sprint 3 nel Piano di Progetto.

== Ruoli Sprint 4
Poiché si lavorerà al PoC, si allocano molte ore dedicate ai Programmatori. Si decide quindi di avere 3 Programmatori per questo sprint.

== Errori in alcuni documenti da correggere
Alcuni documenti, tra cui il Piano di Progetto, l'Analisi dei Requisiti e un verbale presentano alcuni typo che erano sfuggiti alla verifica. Vanno corretti.

== Incontri con Proponente e prof.Cardin
Si decide di richiedere già adesso un incontro con la Proponente per discutere l'Analisi dei Requisiti.
Successivi incontri con Cardin prima dell'RTB verranno concordati successivamente. È anche necessario presentare il PoC alla Proponente, si decide di effettuare la presentazione in un incontro separato prima dell'RTB.

== Avanzamento del PoC
Nella timeline il PoC sarà finito approssimativamente tra 2 sprint. La Progrettazione è quasi terminata ma richiede ultime rifiniture prima di poter essere caricata e sottoposta a verifica. Quando sarà termianata si potrà procedere con le fasi successive.
Per il test su progetti ciascun membro del gruppo potrebbe fornire un proprio progetto con documentazione.

== Preventivi e Consuntivi
Il gruppo sembra aver finora sovrastimato le ore produttive dei vari ruoli, pertanto alcuni membri hanno lavorato meno ore di quanto preventivato e si sono formati disquilibri. Poiché il PoC sarà molto pesante dal punto di vista della programmazione si decide di assegnare il ruolo di Programmatore a chi è rimasto indietro mentre ruoli più amministrativi verranno assegnati alle persone che hanno svolto più ore.

== Prossime riunioni
Le prossime riunioni è necessario capire le possibilità dei membri del gruppo e programmar gli incontri attorno agli impegni dei membri. Sarà programmata una riunione tra il 28-29 dicembre e una tra il 4-5 gennaio. Riunioni successive saranno programmate in prossima sede.

== Issue
Si decide che per migliorare il lavoro del gruppo ogni membro possa creare issue secondo le necessità del proprio lavoro. Inoltre, ciascun membro che si trovi in un momento senza lavoro dovrà attingere al backlog delle issue senza aspettare che nuove issue vengano assegnate, secondo le proprie capacità, anche al di fuori del proprio ruolo ruolo fissato.

= Decisioni
#decisioni(
  [Per lo Sprint 4 Alessandro Ravenna è Responsabile, Matilde Pedrocchi è Amministratore, Francesco Bassani, Matteo Angelini, e Andrea Nogara sono Programmatori, e Alessandro Zanier è Verificatore.#azioni-correlate("A1, A2, A3")],
  [Vanno programmati i prossimi incontri con la Proponente.#azioni-correlate("A3")],
  [Vanno effettuate correzioni e risolte mancanze in documenti passati.#azioni-correlate("A4")],
  [Va terminata le Progrettazione e iniziata la parte di programmazione del PoC.#azioni-correlate("A5, A6")],
  [Vanno programmate le prossime riunioni in base alle disponibilità e agli impegni del gruppo.#azioni-correlate("A7")],
  [Bisogna che ciascun membro possa creare nuove issue secondo le proprie necessità di lavoro e che si assuma nuove issue autonomamente in momenti morti.#azioni-correlate("A8")],
)

= Attività da svolgere
#attivita(
  "VI-2026-12-21",
  ([#rif("D1") \ Consegnare al nuovo Responsabile indirizzo e accessi della casella del gruppo], [Alessandro Zanier], [2026-12-21], []),
  ([#rif("D1") \ Realizzare il Piano di Progetto per il 4° Sprint], [Alessando Ravenna], [2027-01-05], [#issue("130")]),
  ([#rif("D2") \ Programmare un incontro con la Proponente per discutere l'AdR], [Alessandro Zanier], [2026-12-23], [#issue("127")]),
  ([#rif("D3") \ Correggere typo e mancanze in documenti passati], [Matteo Angelini], [2026-12-29], [#issue("122")]),
  ([#rif("D4") \ Terminare la Progettazione], [Francesco Bassani], [2026-12-29], [#issue("128")]),
  ([#rif("D4") \ Iniziare la programmazione del PoC], [Francesco Bassani, Matteo Angelini, Andrea Nogara], [2027-01-04], [#issue("102")]),
  ([#rif("D5") \ Programmare le prossime due riunioni in base alle disponibilità del gruppo], [Alessandro Ravenna], [2026-12-27], [#issue("129")]),
  ([#rif("D6") \ Creare una "cesta delle issue" da cui tutti possano assumersi il lavoro.], [Tutti], [], []),
)

= Prossima riunione
Lunedì 2026-12-28, ore 15:00, online (Discord).
