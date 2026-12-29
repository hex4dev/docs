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
  numero: "VI-2026-12-28",
  data: "2026-12-28",
  ora-inizio: "15:00",
  ora-fine: "15:40",
  luogo: "Online (Discord)",
  verbalizzante: "Matilde Pedrocchi",
  presenti: ("Alessandro Zanier", "Andrea Nogara", "Matilde Pedrocchi", "Matteo Angelini"),
  assenti: ("Alessandro Ravenna", "Francesco Bassani"),
)

= Ordine del giorno
+ Avanzamento del PoC
+ Convenzioni sui commit
+ _Piano di Qualifica_
+ Incontri con Zucchetti e Prof. Cardin
+ Ripartizione ore e ruoli
+ Ritardo rispetto alle previsioni
+ Organizzazione della documentazione
+ Prossime riunioni

= Resoconto
== Avanzamento del PoC
Il documento di progettazione generale è stato consegnato dal progettista.
Inizia ufficialmente la codifica del PoC, sulla quale occorre avanzare rapidamente per rispettare le scadenze.

== Convenzioni sui commit
I messaggi di commit non rispettano in modo uniforme la convenzione stabilta. Si propone quindi un controllo automatico, da applicare sia alla repository dei documenti che a quella del PoC.

== Piano di Qualifica
Occorre completare il _Piano di Qualifica_ e iniziare a implementare i test. Tuttavia alcune metriche non sono al momento applicabili con le issue attuali, troppo ampie e disomogenee. Il gruppo cerca di definire delle issue più granulari, eventualmente con l'utilizzo di subissue. Se questo non vada sufficientemente a buon fine, sarà necessario rivedere le metriche per la qualità di processo.

== Incontri con Zucchetti e con il Prof. Cardin
Zucchetti ha confermato l'incontro di venerdì 2027-01-08 alle 14:30, con argomento l'_Analisi dei Requisiti_. Il gruppo ritiene difficile poter mostrare il PoC in tale occasione. Dopo questo incontro il gruppo deciderà quanto richiedere un ricevimento con il Prof. Cardin, per avere un secondo riscontro sull'_Analisi dei Requisiti_.

== Ripartizione di ore e ruoli
Alcuni componenti devono ancora ricoprire il ruolo di analista. Si prevede di impiegare parte di queste ore dopo l'incontro con la proponente e dopo il ricevimento col Prof. Cardin, per implementare correzioni dell'_Analisi dei Requisiti_ prima dell'RTB, conservandone una parte per le correzioni successive all'RTB. La ripartizione per ruolo sicuramente non risulterà uniforme tra i componenti. D'ora in poi il gruppo presta maggiore attenzione a ripartire in modo più equo le ore di ogni ruolo tra i componenti.

== Ritardo rispetto alle previsioni
Al momento il gruppo continua ad essere sotto soglia rispetto alle ore produttive prefissate per lo sprint, causa impegni personali e attesa di documenti.

== Organizzazione della documentazione
Si conferma la copia per fase di _Analisi dei Requisiti_, _Piano di Progetto_ e _Piano di Qualifica_; resta da decidere se mantenere la cartella `common`, utile per documenti condivisi come il _Glossario_. Sul sito il _Glossario_ risulta privo dei verificatori e va corretto. Il problema di collocazione dei _Diari di Bordo_ è stato risolto. Per gli script si valuta una libreria Python che interroghi direttamente i documenti, come alternativa alle espressioni regolari.

== Prossime riunioni
Si conferma la prossima riunione per lunedì 4 gennaio 2027. Un membro del gruppo si impegna a inviare un messaggio di promemoria nella chat di gruppo a metà settimana, al fine di verificare la disponibilità degli altri membri e valutare, qualora ciò consentisse una maggiore partecipazione, l'eventuale spostamento della riunione a martedì.

= Decisioni
#decisioni(
  [Si avvia la codifica del PoC.#azioni-correlate("A1")],
  [Le attività vengono suddivise in issue ed eventualmente sotto-issue più piccole e di dimensione simile.],
  [Si introduce un controllo automatico sul formato dei messaggi di commit.#azioni-correlate("A4")],
  [Si continua il _Piano di Qualifica_ e si avvia l'implementazione dei test.#azioni-correlate("A5")],
  [_Analisi dei Requisiti_, _Piano di Progetto_ e _Piano di Qualifica_ sono copiati al passaggio di fase e aggiornati nella nuova copia.#senza-azioni],
)

= Attività da svolgere
#attivita(
  "VI-2026-12-28",
  ([#rif("D1") \ Avviare la codifica del PoC], [Andrea Nogara, Francesco Bassani, Matteo Angelini], [2027-01-04], []),
  ([#rif("D4") \ Configurare il controllo dei messaggi di commit nelle repository], [Alessandro Zanier], [2027-01-04], []),
  ([#rif("D5") \ Continuare il Piano di Qualifica e avviare i test], [Matilde Pedrocchi, Alessandro Zanier], [2027-01-04], []),
  ([Aggiungere i verificatori mancanti al Glossario], [Matilde Pedrocchi], [2026-11-30], []),
)

= Prossima riunione
Lunedì 2027-01-04, ore 15:00, online (Discord).
