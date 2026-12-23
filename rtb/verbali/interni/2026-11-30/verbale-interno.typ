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
  numero: "VI-2026-11-30",
  data: "2026-11-30",
  ora-inizio: "15:02",
  ora-fine: "15:35",
  luogo: "Online (Discord)",
  verbalizzante: "Matilde Pedrocchi",
  verificatore: "Matilde Pedrocchi",
  approvazione: "Matteo Angelini",
  presenti: (
    "Matteo Angelini",
    "Francesco Bassani",
    "Andrea Nogara",
    "Matilde Pedrocchi",
    "Alessandro Ravenna",
    "Alessandro Zanier",
  ),
  assenti: ("Nessuno",),
)

= Ordine del giorno
+ Secondo incontro con Zucchetti e verbale esterno
+ Approvazione e pubblicazione dei documenti
+ Glossario, Norme di Progetto e convenzioni di scrittura
+ Piano di Qualifica
+ Stato delle altre attività e comunicazione delle pull request

= Resoconto
== Secondo incontro con Zucchetti e verbale esterno
La richiesta del secondo incontro non è ancora stata inviata. Il gruppo decide di proporre come data un pomeriggio tra il 2026-12-02 e il 2026-12-04, preferibilmente dopo le ore 15:00. Il gruppo si adatta alla disponibilità dell'azienda. \
Il verbale esterno del 2026-11-13 non è ancora integrato in main. Essendo la pull request vecchia, l'automazione richiederebbe un rebase complesso e rischioso. La riga di approvazione a rilascio è quindi aggiunta a mano, con una nuova approvazione di un Verificatore, e il verbale è poi inviato a Zucchetti per la firma.

== Approvazione al rilascio e pubblicazione dei documenti
L'approvazione a rilascio funziona per i documenti. Il gruppo decide di integrare questi documenti nel branch main senza pubblicarli e di approvarli a rilascio quando sono pronti per l'RTB. 
L'action per i verbali mostra un problema legato solo alla pull request vecchia.

== Gestione dei documenti comuni a RTB e PB
I documenti comuni alle sezioni RTB e PB apparirebbero in doppia copia. Al momento il gruppo decide di duplicarli, riservandosi di cambiare eventualmente idea in un secondo momento.

== Aggiornamento Norme di Progetto e Glossario
Le Norme di Progetto, avviate dall'Amministratore dello Sprint 1, sono aggiornate dall'Amministratore in carica, in coerenza con la rotazione dei ruoli. È stato stabilito che nei nomi dei documenti si usa l'iniziale maiuscola per ogni sostantivo. La regola va riportata nelle Norme di Progetto e vinene applicata ai documenti principali, non ai verbali approvati a rilascio in precedenza. È stata proposta anche l'uniformazione delle sezioni iniziali comuni a più documenti, da valutare in un secondo momento. \
Il Glossario è stato verificato ma non approvato al rilascio. Al momento non è visibile nel sito. Per aggiungerlo bisogna modificare un file di configurazione.

== Stato di Piano di Qualifica e Overview di OpenCode e OpenSpec
Matilde Pedrocchi e Alessandro Zanier hanno iniziato la bozza del Piano di Qualifica. Il docente ha indicato che il PoC non va testato e che conviene usare indici per la misura della qualità, che possono essere più facilmente misurati e confrontati.
L'overview di OpenCode e OpenSpec, redatta da Alessandro Ravenna e Francesco Bassani, è quasi pronta ed è prevista la consegna in giornata.

== GitHub Project e pull requests
Il GitHub Project, issue aperta da due settimane senza scadenza, non è ancora configurato e passa all'Amministratore attualmente in carica. È stato creato un canale Discord per le pull request di GitHub. Per quelle con scadenza imminente si avvisano subito i propri compagni di gruppo anche su WhatsApp, per permettere un completamento più rapido.

= Decisioni
#decisioni(
  [Il secondo incontro è richiesto a Zucchetti proponendo un pomeriggio tra il 2026-12-02 e il 2026-12-04 dopo le 15:00.#azioni-correlate("A1")],
  [La riga di approvazione a rilascio del verbale esterno del 2026-11-13 è aggiunta a mano e il verbale viene inviato a Zucchetti per la firma.#azioni-correlate("A2")],
  [I documenti principali sono integrati nel branch `main` e successivamente approvati a rilascio quando pronti per la RTB. #senza-azioni],
  [I documenti comuni alle sezioni RTB e PB vengono mantenuti duplicati.#senza-azioni],
  [Il Glossario viene aggiunto alla configurazione del sito.#azioni-correlate("A3")],
  [Le Norme di Progetto sono aggiornate dall'Amministratore in carica.#azioni-correlate("A4")],
  [Nei titoli dei documenti si usa l'iniziale maiuscola per ogni sostantivo; la regola si applica ai documenti principali e non ai verbali già pubblicati.#azioni-correlate("A4", "A5")],
  [Il Piano di Qualifica utilizza indici per la misura della qualità.#azioni-correlate("A6")],
  [La configurazione GitHub Project è assegnato all'Amministratore in carica.#azioni-correlate("A7")],
  [Le pull request con scadenza imminente vengono segnalate tempestivamente anche su WhatsApp.#senza-azioni],
)

= Attività da svolgere
#attivita(
  "VI-2026-11-30",
  ([#rif("D1") \ Inviare a Zucchetti la richiesta del secondo incontro], [Matteo Angelini], [2026-11-30], [#issue(77)]),
  ([#rif("D2") \ Inviare a Zucchetti il verbale esterno del 2026-11-13 per la firma], [Matteo Angelini], [2026-11-30], [#issue(76)]),
  ([#rif("D5") \ Aggiungere i nuovi documenti al file di configurazione del sito], [Andrea Nogara], [2026-12-04], [#issue(91)]),
  ([#rif("D6", "D7") \ Aggiornare le Norme di Progetto con la regola delle maiuscole nei titoli], [Andrea Nogara], [2026-12-06], [#issue(90)]),
  ([#rif("D7") \ Applicare la regola delle maiuscole ai documenti principali], [Alessandro Zanier], [2026-12-06], [#issue(89)]),
  ([#rif("D8") \ Proseguire la bozza del Piano di Qualifica], [Matilde Pedrocchi, Alessandro Zanier], [2026-12-06], [#issue(75)]),
  ([#rif("D9") \ Configurare il GitHub Project], [Andrea Nogara], [2026-12-06], [#issue(64)]),
)

= Prossima riunione
Lunedì 2026-12-07, ore 15:00, online (Discord).
