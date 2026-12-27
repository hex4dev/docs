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
  numero: "VI-2026-12-08",
  data: "2026-12-08",
  ora-inizio: "15:10",
  ora-fine: "16:00",
  luogo: "Online (Discord)",
  verbalizzante: "Matteo Angelini",
  verificatore: "Matilde Pedrocchi",
  approvazione: "Alessandro Zanier",
  presenti: (
    "Matteo Angelini",
    "Francesco Bassani",
    "Matilde Pedrocchi",
    "Alessandro Zanier",
  ),
  assenti: (
    "Andrea Nogara",
    "Alessandro Ravenna",
  ),
)

= Ordine del giorno
+ Retrospettiva Sprint 2
+ Verbale esterno da inviare
+ Ruoli Sprint 3
+ Action per verifica
+ Sistemare tutti i documenti vecchi
+ Avvicinamento della fine dei diari di bordo progammati
+ Iniziare il PoC
+ Nuovo rischio incontrato e nuova codificazione dei rischi

= Resoconto

== Retrospettiva Sprint 2
Il Responsabile dello Sprint 2 compila la sezione relativa al consuntivo, retrospettiva e aggiornamento del preventivo a finire dello Sprint 2 nel Piano di Progetto.

== Verbale esterno da inviare
Il verbale dell'incontro con la proponente svolto in data 03/12/2026 va approvato al rilascio e consegnato all'azienda per la firma.

== Ruoli Sprint 3
Nello Sprint 3 il gruppo inizia a lavorare al PoC. Si decide pertanto di avere un progettista ed un programmatore per iniziare a realizzare materiale concreto. Si decide di tenere comunque un analista nel caso ci sia ancora bisogno della figura per eventuali modifiche all'AdR, nel caso il ruolo diventerà ridondante si valuterà un cambio di ruolo. L'analista diventa inoltre il ruolo di default per la redazione dei verbali.

== Action per verifica
Nello Sprint 2 sono state realizzare action github per automatizzare l'approvazione al rilascio dei documenti da parte del responsabile. Action simili vanno realizzate per inserire automaticament il nome dei verificatori nelle righe del changelog per i documenti che ne sono provvisti.

== Sistemare tutti i documenti vecchi
In alcuni documenti sono assenti i nomi dei verificatori, mentre alcune pull requests sono ancora aperte a causa di minime correzioni necessarie ma mai effettuate (es.: spostare un file in una cartella differente). È quindi necessario un passaggio dei file passati per scovare e correggere queste problematiche.

== Avvicinamento della fine dei diari di bordo progammati
In calendario sono programmati altri due diari di bordo (il 14 e il 21 dicembre rispettivamente), è necessario redigere il calendario di massima come richiesto ed informarsi sulle modalità con cui proseguiranno le attività.

== Iniziare il PoC
Nello Sprint 3 si inizai a lavorare sul PoC. È necessario continuare il Piano di Qualifica per la sezione riguardante la Qualità di Prodotto, e realizzare il cruscotto con i grafici degli indici. Se ne occuperanno Progettista, Programmatore e Analista.

== Nuovo rischio incontrato e nuova codificazione dei rischi
Il gruppo ha incontrato un rischio non inizialmente pianificato, ossia la possibilità di difficoltà di alcuni membri di essere presenti agli incontri interni. Nell'inserire il nuovo rischio nel Piano di Progetto ci si è resi conto che la codificazione utilizzata, ossia un prefisso ed un numero incrementale comune a tutte le caregorie di rischi, non è facilmente estendibile a nuovi rischi. Si decide quindi di effettuare una riformattazione dei codici con un prefisso differente per ciascuna categoria ed un numero incrementale non più comune ma interno a ciascuna categoria.

= Decisioni
#decisioni(
  [Per lo Sprint 3 Alessandro Zanier è Responsabile, Matilde Pedrocchi è Amministratore, Francesco Bassani è progettista, Matteo Angelini è Analista, Andrea Nogara è Programmatore, e Alessandro Ravenna è Verificatore.#azioni-correlate("A1, A2, A9")],
  [Vanno effettuate correzioni e risolte mancanze in documenti passati.#azioni-correlate("A6")],
  [Vanno create le action per automatizzare l'aggiunta del verificatore alla riga del changelog.#azioni-correlate("A3")],
  [Va iniziato il PoC.#azioni-correlate("A4, A5")],
  [Bisogna informarsi sulle modalità di proseguimento delle attività e redigere un calendario di massima.#azioni-correlate("A8")],
  [Vanno modificati i codici identificativi dei rischi.#azioni-correlate("A7")],
  [Il verbale esterno del 2026-12-03 deve essere inviato a Zucchetti per la firma.#azioni-correlate("A1", "A9")],
)

= Attività da svolgere
#attivita(
  "VI-2026-12-08",
  ([#rif("D1, D7") \ Consegnare al nuovo Responsabile indirizzo e accessi della casella del gruppo], [Matteo Angelini], [2026-12-10], []),
  ([#rif("D1") \ Iniziare il Piano di Progetto per il 3° Sprint], [Alessando Zanier], [], [#issue("99")]),
  ([#rif("D3") \ Creare le action per l'automazione del verificatore], [Matilde Pedrocchi], [], [#issue("100")]),
  ([#rif("D4") \ Continuare il Piano di Qualifica], [Alessandro Ravenna], [], [#issue("101")]),
  ([#rif("D4") \ Iniziare il PoC], [Matteo Angelini, Francesco Bassani, Andrea Nogara], [], [#issue("102")]),
  ([#rif("D2") \ Correggere documenti passati], [Matilde Pedrocchi], [], []),
  ([#rif("D6") \ Modificare i codici identificativi dei rischi], [Matteo Angelini], [], [#issue("105")]),
  ([#rif("D5") \ Realizzare il calendario di massima per le attività successive all'ultimo diario di bordo], [Alessandro Zanier], [], []),
  ([#rif("D7") \ Inviare alla proponente Zucchetti il verbale esterno del 2026-12-03 per la firma], [Alessandro Zanier], [], [#issue("103")]),
)

= Prossima riunione
Lunedì 2026-12-14, ore 15:00, online (Discord).
