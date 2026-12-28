// ============================================================
//  Specifica Architetturale – Capitolato C9 SpecCheck (Zucchetti S.p.A.)
//
//  Compilare dalla root del repository con:
//    typst compile --root . common/specifica-architetturale/specifica-architetturale.typ
//
//  Due elenchi alimentano tabelle e controlli:
//    - `componenti`: componenti e requisiti realizzati. La compilazione si
//      ferma se un requisito dell’Analisi dei Requisiti resta scoperto.
//    - `pacchetti`: pacchetti di lavoro con ore per ruolo. La compilazione si
//      ferma se le ore superano il budget di sprint o di ruolo, o se un
//      pacchetto inizia prima della fine di quelli da cui dipende.
// ============================================================

#import "/templates/documento.typ": documento, tabella, colore-primario, colore-scuro, colore-accento, colore-sfondo
#import "/templates/gantt.typ": gantt

#show: documento.with(
  titolo: "Specifica Architetturale",
  sottotitolo: "Architettura di SpecCheck e piano di implementazione",
  gruppo: "Hex4dev",
  numero-gruppo: "14",
  versione: "0.1",
  data: "2026-12-22",
  uso: "Esterno",
  redattori: ("Francesco Bassani",),
  verificatori: ("Alessandro Zanier",),
  registro: (
    ("0.1", "2026-12-22", "Francesco Bassani", "Alessandro Zanier", "Prima stesura: stato del progetto, architettura, decisioni, tracciamento e piano di implementazione"),
  ),
)

// ------------------------------------------------------------
//  Stili e componenti locali
// ------------------------------------------------------------
#show figure.where(kind: table): set figure.caption(position: top)
#show figure.caption: set text(size: 10pt)
#show figure.where(kind: image): set block(breakable: false)
#set table.cell(breakable: false)
#let tab(al, ..args) = { set table(align: al); tabella(..args) }
#let ftab(didascalia, corpo) = figure(corpo, kind: table, supplement: [Tabella], caption: didascalia)
#let ffig(didascalia, corpo) = figure(corpo, kind: image, supplement: [Figura], caption: didascalia)

#set raw(theme: none)
#show raw.where(block: true): it => block(
  width: 100%, fill: rgb("#F7F7FA"), inset: 8pt, radius: 3pt, breakable: false,
  stroke: 0.5pt + colore-primario.lighten(70%), align(left, text(size: 8.5pt, it)),
)

// --- Primitive per i diagrammi (coordinate in cm) ---
#let _seg(a, b, ..args) = place(top + left, line(
  start: (a.at(0) * 1cm, a.at(1) * 1cm), end: (b.at(0) * 1cm, b.at(1) * 1cm), ..args))
#let fr(a, b, tratteggio: false, punta: 0.22) = {
  let s = if tratteggio { (paint: colore-scuro, thickness: 0.8pt, dash: "dashed") } else { 0.9pt + colore-scuro }
  _seg(a, b, stroke: s)
  let ang = calc.atan2(b.at(0) - a.at(0), b.at(1) - a.at(1))
  for d in (-25deg, 25deg) {
    _seg(b, (b.at(0) - punta * calc.cos(ang + d), b.at(1) - punta * calc.sin(ang + d)), stroke: 0.9pt + colore-scuro)
  }
}
#let box-d(x, y, w, h, corpo, fill: white, bordo: colore-primario, dim: 8.5pt, al: center + horizon) = place(
  top + left, dx: x * 1cm, dy: y * 1cm, rect(width: w * 1cm, height: h * 1cm, fill: fill, stroke: 0.9pt + bordo,
    radius: 3pt, inset: 4pt, align(al, text(size: dim, corpo))))
#let nt(x, y, w, corpo, al: center, dim: 7.5pt) = place(top + left, dx: x * 1cm, dy: y * 1cm,
  box(width: w * 1cm, align(al, text(size: dim, fill: colore-scuro, corpo))))
#let tela(h, corpo) = block(width: 16cm, height: h * 1cm, breakable: false, {
  set par(justify: false, leading: 0.45em)
  set align(left)
  corpo
})

// Scheda di una decisione architetturale
#let decisione(id, titolo, contesto, scelta, alternative, conseguenze) = {
  show: block.with(breakable: false, width: 100%)
  heading(level: 3, numbering: none)[#id – #titolo]
  set text(size: 10pt)
  set par(justify: false)
  let voce(t) = text(weight: "semibold", fill: colore-scuro)[#t]
  table(
    columns: (2.9cm, 1fr), stroke: 0.5pt + colore-primario.lighten(55%), inset: (x: 7pt, y: 5pt),
    fill: (x, _) => if x == 0 { colore-sfondo } else { white },
    voce[Contesto], contesto, voce[Decisione], scelta, voce[Alternative scartate], alternative, voce[Conseguenze], conseguenze,
  )
}

// ------------------------------------------------------------
//  Dati: componenti e requisiti realizzati
// ------------------------------------------------------------
#let intervallo(t, a, b) = range(a, b + 1).map(n => t + "-" + (if n < 10 { "0" } else { "" }) + str(n))
#let tutti-requisiti = intervallo("RF", 1, 40) + intervallo("RQ", 1, 8) + intervallo("RV", 1, 6)

// (id, nome, strato, responsabilità, requisiti)
#let componenti = (
  ("C01", "Modello di dominio", "Dominio", [Entità della catena di tracciabilità e regole che trasformano i giudizi in esiti e discrepanze.], ("RF-19", "RF-20", "RF-23")),
  ("C02", "Configurazione e scoperta", "Applicazione", [Propone le fonti trovate nella cartella di lavoro e registra quelle confermate dallo sviluppatore.], ("RF-05",)),
  ("C03", "Acquisizione", "Applicazione", [Costruisce l’inventario di casi d’uso e requisiti; associa la documentazione ai casi d’uso; segnala le fonti illeggibili.], ("RF-11", "RF-12", "RF-14", "RF-33")),
  ("C04", "Selezione dei candidati", "Applicazione", [Riduce le coppie da valutare con riferimenti espliciti e ordinamento lessicale.], ("RF-15",)),
  ("C05", "Motore di valutazione", "Applicazione", [Gestisce esecuzione, coda delle unità, validazione dei giudizi e ripresa dopo un’interruzione.], ("RF-26", "RF-34")),
  ("C06", "Verifica casi d’uso – requisiti", "Applicazione", [Prima verifica della catena (UC5).], ("RF-15", "RF-16", "RF-17", "RF-18", "RF-19")),
  ("C07", "Analisi del codice", "Applicazione", [Ricava dal codice le schede di comportamento, riferite a file e righe (UC6).], ("RF-21",)),
  ("C08", "Verifica requisiti – codice", "Applicazione", [Seconda verifica della catena (UC7) e, come opzione, copertura inversa (UC12).], ("RF-22", "RF-23", "RF-24", "RF-37", "RF-38")),
  ("C09", "Stato della realizzazione", "Applicazione", [Funzione pura che ricava dagli esiti salvati i dati da mostrare.], ("RF-28", "RF-29", "RF-30", "RF-31", "RV-04")),
  ("C10", "Lettori delle fonti", "Adattatore in uscita", [Un lettore per formato: Mermaid, Markdown; poi XMI, immagini, PDF.], ("RF-06", "RF-07", "RF-08", "RF-09", "RF-10", "RF-13", "RF-39", "RF-40")),
  ("C11", "Archivio degli esiti", "Adattatore in uscita", [Unico componente che scrive nel progetto verificato, solo in `.speccheck/`.], ("RF-27", "RF-34", "RV-05", "RV-06")),
  ("C12", "Presentatori", "Adattatore in uscita", [Dashboard a caratteri e, come opzione, pagina HTML autonoma.], ("RF-28", "RF-31", "RF-32", "RF-35", "RF-36", "RV-03", "RV-04")),
  ("C13", "Plugin server", "Adattatore in ingresso", [Registra in OpenCode tool, comandi, skill e agente in sola lettura.], ("RF-25", "RF-26", "RV-01", "RV-02", "RV-05")),
  ("C14", "Plugin TUI", "Adattatore in ingresso", [Apre la dashboard in una schermata del terminale di OpenCode.], ("RF-32", "RV-03")),
  ("C15", "Riga di comando", "Adattatore in ingresso", [Eseguibile `speccheck` per dashboard, diagnostica e automazione.], ("RF-32", "RV-03", "RQ-02")),
  ("C16", "Skill", "Adattatore in ingresso", [Istruzioni per il modello: come leggere un’unità e come formulare il giudizio.], ("RF-18", "RF-22", "RV-01")),
  ("C17", "Installatore", "Distribuzione", [Script bash e PowerShell che copiano il pacchetto e ne verificano il caricamento.], ("RF-01", "RF-02", "RF-03", "RF-04")),
)
// Requisiti che non si realizzano in un componente ma nel modo di lavorare
#let trasversali = (
  ("RQ-01", [Test automatici e soglia di copertura (@cap-test)]),
  ("RQ-02", [Test di sistema con modello simulato (@cap-test)]),
  ("RQ-03", [_Manuale Utente_ (WP17)]),
  ("RQ-04", [Manuale per chi estende (WP17), basato sui punti di estensione (@sez-estensione)]),
  ("RQ-05", [Documentazione del corso, compreso questo documento]),
  ("RQ-06", [Architettura esagonale e pattern (@cap-architettura)]),
  ("RQ-07", [Repository pubblico con licenza open source (WP09)]),
  ("RQ-08", [Prove con modelli grandi e piccoli (WP05, WP16)]),
)
#let realizzati-da(r) = componenti.filter(c => r in c.at(4)).map(c => c.at(0))
#for r in tutti-requisiti {
  assert(realizzati-da(r).len() > 0 or r in trasversali.map(t => t.at(0)), message: "Requisito non tracciato: " + r)
}
#for c in componenti { for r in c.at(4) { assert(r in tutti-requisiti, message: "Requisito inesistente: " + r) } }

// ------------------------------------------------------------
//  Dati: pacchetti di lavoro
// ------------------------------------------------------------
// Sprint: (nome, inizio, fine, ore totali previste dal Piano di Progetto)
#let sprint = (
  ("S4", "2026-12-21", "2027-01-03", 42), ("S5", "2027-01-04", "2027-01-17", 42), ("S6", "2027-01-18", "2027-01-31", 48),
  ("S7", "2027-02-01", "2027-02-14", 46), ("S8", "2027-02-15", "2027-02-28", 56), ("S9", "2027-03-01", "2027-03-14", 70),
  ("S10", "2027-03-15", "2027-04-02", 80),
)
// (id, sprint, nome, Pg, Pr, Ve, inizio, fine, dipendenze, criterio di completamento)
#let pacchetti = (
  ("WP01", "S4", "Scheletro del PoC", 3, 4, 1, "2026-12-22", "2026-12-28", "—", [Plugin caricato in OpenCode con agente in sola lettura, un comando e i tool della coda; modello simulato funzionante.]),
  ("WP02", "S4", "Lettura delle fonti", 4, 8, 2, "2026-12-24", "2027-01-03", "—", [Da un diagramma Mermaid e da file Markdown si ottiene l’inventario di casi d’uso e requisiti, con file e riga.]),
  ("WP03", "S4", "Progetti di prova", 3, 0, 2, "2026-12-22", "2027-01-03", "—", [Progetto piccolo con discrepanze inserite apposta ed elenco degli esiti attesi; progetto di riferimento scelto.]),
  ("WP04", "S5", "Verifica 1 nel PoC", 5, 8, 2, "2027-01-04", "2027-01-12", "WP01, WP02, WP03", [Ogni caso d’uso del progetto di prova ha un esito salvato, con requisiti associati e motivazione.]),
  ("WP05", "S5", "Esperimenti sui modelli", 3, 4, 3, "2027-01-13", "2027-01-17", "WP04", [Esperimenti E1–E4 eseguiti con un modello grande e uno piccolo; risultati documentati.]),
  ("WP06", "S5", "Verifica 2 esplorativa", 3, 5, 1, "2027-01-08", "2027-01-17", "WP01, WP02, WP03", [Per almeno cinque requisiti il PoC indica i file che li realizzano o dichiara il requisito non implementato.]),
  ("WP07", "S6", "Report e dimostrazione", 4, 4, 2, "2027-01-18", "2027-01-26", "WP04, WP06", [Dashboard a caratteri generata dagli esiti; esperimenti E5–E6 conclusi; PoC mostrato a Zucchetti prima della RTB.]),
  ("WP08", "S6", "Consolidamento dell’architettura", 10, 0, 4, "2027-01-20", "2027-01-31", "WP05, WP06", [Questo documento aggiornato con gli esiti degli esperimenti; ogni decisione confermata o sostituita.]),
  ("WP09", "S7", "Base dell’MVP", 8, 6, 3, "2027-02-01", "2027-02-10", "WP08", [Repository del prodotto con licenza, CI, controllo delle dipendenze tra strati, dominio e schemi definitivi.]),
  ("WP10", "S7", "Progettazione di dettaglio", 16, 0, 4, "2027-02-01", "2027-02-14", "WP08", [Classi, porte e contratti dei tool definiti per C02–C12; test di unità specificati.]),
  ("WP11", "S8", "Acquisizione completa", 4, 13, 5, "2027-02-15", "2027-02-26", "WP09, WP10", [UC2, UC3, UC4 e UC9 realizzati e coperti da test.]),
  ("WP12", "S8", "Motore e verifica 1", 6, 11, 4, "2027-02-17", "2027-02-28", "WP09, WP10", [UC5 realizzato; un’esecuzione interrotta riprende senza perdere giudizi.]),
  ("WP13", "S9", "Codice e verifica 2", 8, 18, 6, "2027-03-01", "2027-03-14", "WP11, WP12", [UC6 e UC7 realizzati su un progetto TypeScript e almeno uno in PHP o Python.]),
  ("WP14", "S9", "Dashboard", 4, 10, 4, "2027-03-04", "2027-03-14", "WP12", [UC8 disponibile da OpenCode e da terminale; stessi esiti producono lo stesso testo.]),
  ("WP15", "S10", "Installazione e test di sistema", 4, 11, 5, "2027-03-15", "2027-03-21", "WP13, WP14", [UC1 e UC10 realizzati; i casi d’uso principali sono ripetuti in CI con il modello simulato.]),
  ("WP16", "S10", "Prova su più progetti", 4, 8, 7, "2027-03-18", "2027-03-27", "WP13, WP14", [Verifica completa sul progetto di riferimento e su un secondo progetto; collaudo con Zucchetti.]),
  ("WP17", "S10", "Manuali e rilascio", 6, 4, 4, "2027-03-22", "2027-04-02", "WP15", [_Manuale Utente_, manuale per chi estende e questa specifica approvati; versione 1.0 pubblicata.]),
)
#let ore-di(p) = p.at(3) + p.at(4) + p.at(5)
#let somma(elenco, i) = elenco.map(p => p.at(i)).sum()
#let budget-ruoli = (120, 144, 108) // Progettista, Programmatore, Verificatore: Piano di Progetto
#for s in sprint {
  let o = pacchetti.filter(p => p.at(1) == s.at(0)).map(ore-di).sum()
  assert(o <= s.at(3), message: "Ore oltre lo sprint " + s.at(0))
}
#for p in pacchetti {
  for d in p.at(8).split(", ").filter(d => d != "—") {
    assert(pacchetti.find(q => q.at(0) == d).at(7) < p.at(6), message: p.at(0) + " inizia prima della fine di " + d)
  }
}
#assert(somma(pacchetti, 3) <= budget-ruoli.at(0) and somma(pacchetti, 4) <= budget-ruoli.at(1))
#assert(somma(pacchetti, 5) <= budget-ruoli.at(2) - 21, message: "Ore di verifica oltre il residuo dopo S2")

// Elenchi di figure e tabelle, dopo l’indice (come negli altri documenti del gruppo)
#v(1.1cm)
#heading(numbering: none, outlined: false)[Elenco delle figure]
#{ set par(justify: false); outline(title: none, target: figure.where(kind: image)) }
#v(1.1cm)
#heading(numbering: none, outlined: false)[Elenco delle tabelle]
#{ set par(justify: false); outline(title: none, target: figure.where(kind: table)) }

// ============================================================
= Introduzione

== Scopo del documento
Il documento descrive l’architettura di SpecCheck e il piano con cui realizzarla. Fissa la struttura del prodotto, le decisioni che la determinano con le alternative scartate, il tracciamento verso i requisiti e la sequenza dei lavori fino alla PB.

È una prima versione, scritta all’avvio del PoC. Le decisioni segnate «da confermare» nella @tab-decisioni dipendono dagli esperimenti del PoC (@cap-esperimenti) e saranno consolidate prima della RTB (WP08). La progettazione di dettaglio si svolge in S7 (WP10).

== Glossario
I termini tecnici sono definiti nel _Glossario_. In questo documento si aggiungono i seguenti.

#ftab([Termini introdotti in questo documento])[
  #tab((left, left), (3.6cm, 1fr), ("Termine", "Significato"), (
    [Esecuzione], [Una singola corsa di verifica, con un proprio identificativo e uno stato.],
    [Unità di valutazione], [La più piccola domanda posta al modello: un caso d’uso con i requisiti candidati, un requisito con i comportamenti candidati, oppure un file di codice.],
    [Giudizio], [Risposta strutturata del modello a un’unità. Non è ancora un esito: lo diventa dopo la validazione e l’applicazione delle regole.],
    [Evidenza], [Citazione testuale con file e righe che sostiene un giudizio, controllata dal codice.],
    [Scheda di comportamento], [Descrizione di ciò che fa una parte del codice, riferita a file e righe.],
  ))
]

== Riferimenti
=== Riferimenti normativi
- Capitolato d’appalto C9 – _SpecCheck_, #link("https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C9-SpecCheck.pdf")[Zucchetti S.p.A.]
- _Analisi dei Requisiti_, _Norme di Progetto_, _Piano di Progetto_, Hex4dev, nello stato del branch `main` al 2026-12-18.
- _Piano di Qualifica_, Hex4dev, branch `piano-di-qualifica` (PR \#119, non ancora integrata).
- Verbali esterni VE-2026-11-13 e VE-2026-12-03; verbali interni fino a VI-2026-12-14.

=== Riferimenti informativi
- _Overview di OpenCode_, Hex4dev, versione 0.3.
- Documentazione dei #link("https://opencode.ai/docs/build/plugins/")[plugin di OpenCode] e dei #link("https://mermaid.js.org/syntax/usecase.html")[casi d’uso in Mermaid].

// ============================================================
= Stato del progetto

== Situazione al 2026-12-22
I requisiti sono stabili: 54 in tutto, di cui 39 obbligatori, 9 desiderabili e 6 opzionali. Le due riunioni con Zucchetti hanno confermato lo scopo del prodotto e lasciato al gruppo la scelta delle tecnologie e della ripartizione delle verifiche tra modello e codice.

*Il codice non è ancora iniziato.* Il calendario prevedeva in S3 le scelte tecnologiche e la lettura dei diagrammi; il repository `poc`, creato il 2026-12-21, contiene solo il README. Il piano della @cap-piano recupera il ritardo tra S4 e S5, senza spostare RTB e PB.

== Assunzioni e azioni <sez-assunzioni>
La progettazione si basa sulle assunzioni seguenti, ricavate dal capitolato e dagli incontri con Zucchetti. A ciascuna corrisponde un’azione già inserita nel piano della @cap-piano.

#ftab([Assunzioni di progetto e azioni])[
  #tab((center, left, left, left), (1.2cm, 1fr, 1fr, 2.2cm), ("Id", "Assunzione", "Azione", "Pacchetti"), (
    [AS1], [I casi d’uso descrivono anche i *dati coinvolti*, necessari per trovare discrepanze come «chiede data, ora e importo» contro «chiede solo l’importo» (VE-2026-12-03).], [La verifica casi d’uso – requisiti confronta i dati come aspetto distinto, insieme a passi ed estensioni.], [WP04, WP12],
    [AS2], [Lo sviluppatore avvia SpecCheck dalla cartella del progetto da verificare (VE-2026-12-03).], [SpecCheck cerca da solo le fonti nella cartella di lavoro; lo sviluppatore conferma o corregge l’elenco.], [WP11],
    [AS3], [Le fonti sono testuali: diagrammi in Mermaid, documentazione e specifiche in Markdown.], [I lettori di questi due formati si realizzano per primi; gli altri si aggiungono dopo l’MVP.], [WP02, WP11],
    [AS4], [I progetti verificati sono in PHP, TypeScript o Python (VE-2026-12-03).], [L’analisi del codice non dipende dal linguaggio ed è provata su almeno due dei tre.], [WP13, WP16],
    [AS5], [Un solo progetto basta per il PoC, non per l’MVP (VE-2026-12-03).], [Il PoC usa un progetto piccolo con discrepanze note; l’MVP si prova anche sul progetto di riferimento e su un secondo progetto.], [WP03, WP16],
    [AS6], [La correttezza dei giudizi dipende dal modello e non è nota a priori.], [Si misura con gli indici della @tab-indici, su un modello grande e uno piccolo.], [WP05, WP16],
    [AS7], [Il codice che non deriva da alcun requisito interessa la proponente, ma è un requisito opzionale.], [L’analisi del codice salva già i dati necessari; la funzione si realizza dopo l’MVP (@sez-verifica2).], [WP13],
  ))
] <tab-assunzioni>

// ============================================================
= Fattori che guidano l’architettura
I fattori della @tab-fattori sono i criteri con cui sono state prese le decisioni della @cap-decisioni. Le sigle RT, RR e RO indicano i rischi tecnologici, legati ai requisiti e organizzativi del _Piano di Progetto_.

#ftab([Fattori architetturali, in ordine di peso])[
  #tab((center, left, left, left), (0.9cm, 3.6cm, 1fr, 2.7cm), ("N.", "Fattore", "Conseguenza sull’architettura", "Origine"), (
    [F1], [Il modello non è deterministico], [Il modello esprime giudizi; tutto ciò che si può calcolare è codice: lettura, conteggi, regole di esito, dashboard.], [RV-03, RV-04, RT02],
    [F2], [Verifica senza modificare], [Agente in sola lettura e un unico componente autorizzato a scrivere nel progetto, in una sola cartella.], [RV-05, RV-06],
    [F3], [OpenCode cambia in fretta], [Le dipendenze da OpenCode stanno in due adattatori sottili. Tra il 2026-11-26 e il 2026-12-20 sono uscite 12 versioni.], [RT03],
    [F4], [Modelli piccoli], [Domande brevi e una alla volta, contesto selezionato prima, risposta a schema fisso.], [RQ-08, RT04],
    [F5], [Progetto esplorativo], [Formati, criteri di selezione e presentazione sostituibili senza toccare il resto.], [RQ-06, RR01],
    [F6], [Esecuzioni lunghe], [Avanzamento salvato a ogni giudizio; ripresa dopo un’interruzione; esiti parziali mai mostrati come definitivi.], [RF-34],
    [F7], [Tempo limitato], [Un solo linguaggio e un solo pacchetto; nessun server, database o servizio da gestire.], [_Piano di Progetto_],
  ))
] <tab-fattori>

// ============================================================
= Architettura <cap-architettura>

== Idea centrale: il motore chiede, il modello giudica
In una skill tradizionale il modello conduce la procedura: decide cosa leggere, cosa confrontare e quando ha finito. Con molti elementi, o con un modello piccolo, può saltarne alcuni senza che nessuno se ne accorga.

SpecCheck inverte il controllo. Il motore, che è codice, prepara l’elenco completo delle domande e le consegna una alla volta. Il modello legge l’unità, risponde con un giudizio a schema fisso e chiede la successiva. Il motore controlla la risposta, la salva e a fine coda calcola gli esiti con regole fisse. Si ottengono tre garanzie: ogni elemento riceve un esito, nessuna risposta non valida contribuisce a un esito, il lavoro interrotto si può riprendere.

#ffig([Contesto di SpecCheck], tela(6.1, {
  box-d(0, 2.2, 2.7, 1.2, [*Sviluppatore*], fill: colore-sfondo)
  box-d(4.2, 0.2, 7.6, 5.6, [], fill: colore-sfondo)
  nt(4.4, 0.35, 7.2, [*OpenCode* (terminale o desktop)], al: left, dim: 9pt)
  box-d(4.7, 1.1, 6.6, 1.0, [*Agente* `speccheck` in sola lettura \ con le skill di SpecCheck])
  box-d(4.7, 3.2, 6.6, 2.2, [*SpecCheck* \ motore, regole, lettori, dashboard \ (codice deterministico)], bordo: colore-accento.darken(20%), dim: 9pt)
  fr((6.6, 2.1), (6.6, 3.2)); nt(4.75, 2.45, 1.8, [richieste e giudizi])
  fr((9.4, 3.2), (9.4, 2.1)); nt(9.5, 2.45, 1.8, [unità e conferme], al: left)
  box-d(13.2, 1.0, 2.8, 1.2, [*Modello LLM* \ grande o piccolo], fill: colore-sfondo)
  box-d(13.2, 3.0, 2.8, 1.2, [*Progetto verificato* \ sola lettura], fill: colore-sfondo)
  box-d(13.2, 4.6, 2.8, 1.0, [*`.speccheck/`* \ esiti], fill: colore-sfondo)
  fr((2.7, 2.6), (4.7, 1.6)); nt(2.4, 1.55, 1.8, [comandi])
  fr((4.7, 4.4), (2.7, 3.2)); nt(2.4, 4.0, 1.8, [dashboard])
  fr((11.3, 1.6), (13.2, 1.6))
  fr((13.2, 3.6), (11.3, 3.8))
  fr((11.3, 5.0), (13.2, 5.1))
})) <fig-contesto>

== Struttura a strati
L’architettura è *esagonale* (porte e adattatori) dentro un unico pacchetto TypeScript. Il nucleo non conosce OpenCode, il file system né i formati: definisce porte, che gli adattatori realizzano. Le dipendenze puntano sempre verso il dominio, e la CI controlla la regola a ogni modifica.

#ffig([Strati e componenti; le dipendenze vanno dall’esterno verso il dominio], tela(8.9, {
  nt(0, 0.0, 3.6, [*Adattatori in ingresso*], dim: 8.5pt)
  box-d(0, 0.6, 3.6, 1.15, [*C13* Plugin server \ tool, comandi, agente])
  box-d(0, 2.0, 3.6, 1.0, [*C14* Plugin TUI \ schermata dashboard])
  box-d(0, 3.25, 3.6, 1.0, [*C15* Riga di comando])
  box-d(0, 4.5, 3.6, 1.0, [*C16* Skill \ istruzioni al modello])
  box-d(4.7, 0.0, 6.6, 8.7, [], fill: colore-sfondo)
  nt(4.7, 0.12, 6.6, [*Applicazione*], dim: 8.5pt)
  box-d(5.0, 0.7, 2.9, 1.0, [*C02* Configurazione \ e scoperta], dim: 7.5pt)
  box-d(8.1, 0.7, 2.9, 1.0, [*C03* Acquisizione])
  box-d(5.0, 1.9, 6.0, 1.0, [*C05* Motore di valutazione \ esecuzione, coda, validazione, ripresa], bordo: colore-accento.darken(20%))
  box-d(5.0, 3.1, 1.85, 1.35, [*C06* \ Verifica casi d’uso – requisiti], dim: 7pt)
  box-d(7.07, 3.1, 1.85, 1.35, [*C07* \ Analisi del codice], dim: 7pt)
  box-d(9.15, 3.1, 1.85, 1.35, [*C08* \ Verifica requisiti – codice], dim: 7pt)
  box-d(5.0, 4.65, 2.9, 1.0, [*C04* Selezione \ dei candidati])
  box-d(8.1, 4.65, 2.9, 1.0, [*C09* Stato della \ realizzazione])
  fr((8.0, 5.75), (8.0, 6.35))
  box-d(5.0, 6.4, 6.0, 2.0, [*Dominio – C01* \ caso d’uso, requisito, comportamento, giudizio, esito, discrepanza; regole di esito], fill: colore-accento.lighten(70%), bordo: colore-accento.darken(20%))
  nt(12.4, 0.0, 3.6, [*Adattatori in uscita*], dim: 8.5pt)
  box-d(12.4, 0.6, 3.6, 1.5, [*C10* Lettori delle fonti \ Mermaid, Markdown, XMI…])
  box-d(12.4, 2.4, 3.6, 1.15, [*C11* Archivio degli esiti \ `.speccheck/`])
  box-d(12.4, 3.85, 3.6, 1.15, [*C12* Presentatori \ testo, HTML])
  fr((3.6, 2.5), (4.7, 2.5)); fr((12.4, 2.5), (11.3, 2.5))
  nt(3.55, 2.0, 1.2, [usa]); nt(11.25, 2.0, 1.2, [realizza])
  box-d(0, 7.2, 3.6, 1.2, [*C17* Installatore \ bash, PowerShell])
})) <fig-strati>

== Componenti
// Tabella lunga: può continuare nella pagina successiva
#[
#show figure: set block(breakable: true)
#ftab([Componenti e responsabilità])[
  #tab((center, left, left), (1.2cm, 4cm, 1fr), ("Id", "Componente", "Responsabilità"),
    componenti.map(c => ([*#c.at(0)*], [#c.at(1) \ #text(size: 8.5pt, fill: colore-primario)[#c.at(2)]], c.at(3))).flatten())
] <tab-componenti>
]

== Porte del nucleo
#ftab([Porte definite dal nucleo])[
  #tab((left, left, left), (3.7cm, 1fr, 3.6cm), ("Porta", "Contratto", "Adattatori"), (
    [`LettoreFonte`], [Dato un file, dichiara se lo sa leggere e restituisce gli elementi trovati, con file e riga, e gli errori.], [Mermaid, Markdown, XMI, immagini, PDF],
    [`AccessoProgetto`], [Elenca e legge file del progetto. Non ha operazioni di scrittura.], [File system; memoria nei test],
    [`ArchivioEsiti`], [Crea e aggiorna un’esecuzione, aggiunge giudizi, restituisce l’ultima completata di ogni verifica.], [File JSON; memoria nei test],
    [`SelettoreCandidati`], [Dato un elemento, ordina gli elementi dell’altro livello per pertinenza.], [Riferimenti espliciti, lessicale],
    [`Presentatore`], [Trasforma lo stato della realizzazione in un documento.], [Testo, HTML],
    [`Orologio`], [Data e ora, isolate per rendere ripetibili i test.], [Sistema; fisso nei test],
  ))
] <tab-porte>

Il modello non compare tra le porte: non è il nucleo a chiamarlo, è l’agente di OpenCode che chiama il nucleo tramite i tool. SpecCheck quindi non gestisce chiavi, fornitori o costi, e funziona con ogni modello configurato dallo sviluppatore.

== Pattern adottati
#ftab([Pattern e motivo dell’adozione])[
  #tab((left, left, left), (3.6cm, 3.4cm, 1fr), ("Pattern", "Dove", "Perché"), (
    [Porte e adattatori], [Tutto il prodotto], [Isola OpenCode e i formati, le due parti che cambieranno di più (F3, F5).],
    [Strategy], [C04, C10, C12], [Aggiungere un formato, un criterio o una vista significa aggiungere una classe.],
    [Repository], [C11], [Il motore non sa come sono salvati gli esiti; i test usano la memoria.],
    [State], [C05], [Le transizioni ammesse di un’esecuzione sono in un solo punto (@fig-stati).],
    [Template Method], [C06, C07, C08], [Le verifiche condividono il ciclo «prepara, consegna, valida, concludi» e cambiano solo unità e regole.],
  ))
] <tab-pattern>

== Punti di estensione <sez-estensione>
Il manuale richiesto da RQ-04 descriverà quattro estensioni, tutte senza modifiche al nucleo: un nuovo formato di fonte (`LettoreFonte`), un nuovo criterio di selezione (`SelettoreCandidati`), una nuova vista (`Presentatore`) e una nuova skill per adattare le istruzioni a un dominio.

// ============================================================
= Comportamento

== Comandi e tool
#ftab([Comandi per lo sviluppatore])[
  #tab((left, left, left), (4.6cm, 1fr, 2.4cm), ("Comando", "Effetto", "Casi d’uso"), (
    [`/speccheck-configura`], [Propone le fonti trovate e salva quelle confermate], [UC2],
    [`/speccheck-acquisisci`], [Legge casi d’uso e requisiti e mostra l’inventario], [UC3, UC4],
    [`/speccheck-uc-req`], [Avvia la verifica casi d’uso – requisiti], [UC5],
    [`/speccheck-req-codice`], [Analizza il codice e avvia la verifica requisiti – codice], [UC6, UC7],
    [`/speccheck-tutto`], [Esegue in sequenza le due verifiche], [UC5, UC6, UC7],
    [`/speccheck-dashboard`], [Apre la dashboard, senza usare il modello], [UC8],
  ))
] <tab-comandi>

#ftab([Tool a disposizione del modello])[
  #tab((left, left, left), (3.9cm, 1fr, 1fr), ("Tool", "Ingresso", "Risposta"), (
    [`speccheck_prossima`], [Identificativo dell’esecuzione], [L’unità successiva con istruzioni e schema della risposta, oppure «coda terminata»],
    [`speccheck_registra`], [Identificativo dell’unità e giudizio], [Conferma, oppure l’elenco degli errori da correggere],
    [`speccheck_concludi`], [Identificativo dell’esecuzione], [Sintesi degli esiti; rifiuto se restano unità aperte],
    [`speccheck_stato`], [Nessuno], [Fonti configurate, ultima esecuzione, unità rimanenti],
  ))
] <tab-tool>

Oltre a questi, l’agente dispone solo degli strumenti di lettura di OpenCode (`read`, `glob`, `grep`). Non ha shell, rete né modifica dei file.

== Ciclo di una verifica
#ffig([Sequenza di una verifica], tela(9.7, {
  let xs = (1.3, 4.9, 8.8, 11.9, 14.7)
  let nomi = ([Sviluppatore], [Agente e modello], [Plugin (C13)], [Motore (C05)], [Archivio (C11)])
  for (x, n) in xs.zip(nomi) {
    box-d(x - 1.25, 0, 2.5, 0.75, [*#n*], fill: colore-sfondo, dim: 8pt)
    _seg((x, 0.75), (x, 9.6), stroke: (paint: colore-primario.lighten(40%), thickness: 0.6pt, dash: "dotted"))
  }
  let msg(y, a, b, t, ritorno: false) = {
    fr((xs.at(a), y), (xs.at(b), y), tratteggio: ritorno)
    let sx = calc.min(xs.at(a), xs.at(b)); let w = calc.abs(xs.at(a) - xs.at(b))
    nt(sx, y - 0.37, w, box(fill: white, inset: (x: 2pt), t))
  }
  msg(1.4, 0, 2, [`/speccheck-uc-req`])
  msg(1.9, 2, 3, [avvia])
  msg(2.4, 3, 4, [apre l’esecuzione])
  msg(2.9, 2, 1, [istruzioni della skill])
  place(top + left, dx: 3.45cm, dy: 3.2cm, rect(width: 12.4cm, height: 4.15cm, stroke: (paint: colore-accento.darken(20%), dash: "dashed"), radius: 3pt))
  nt(3.6, 3.33, 5, [*ripeti finché la coda non è vuota*], al: left)
  msg(4.1, 1, 2, [`prossima`])
  msg(4.6, 3, 1, [unità con candidati], ritorno: true)
  msg(5.3, 1, 2, [`registra` (giudizio)])
  msg(5.8, 2, 3, [valida])
  msg(6.3, 3, 4, [aggiunge il giudizio])
  msg(6.9, 3, 1, [conferma, oppure errori da correggere], ritorno: true)
  msg(7.9, 1, 2, [`concludi`])
  msg(8.4, 2, 3, [calcola gli esiti])
  msg(8.9, 3, 4, [esiti; «completata»])
  msg(9.4, 2, 0, [sintesi e invito ad aprire la dashboard], ritorno: true)
})) <fig-sequenza>

*Validazione di un giudizio.* Il motore accetta un giudizio solo se rispetta lo schema, se gli identificativi esistono e appartengono all’unità, e se ogni citazione si trova davvero nel file e nelle righe indicate. In caso contrario restituisce gli errori al modello. Dopo due correzioni fallite l’unità diventa *non determinabile*, con la causa registrata.

== Stati di un’esecuzione
#ffig([Stati di un’esecuzione], tela(3.5, {
  box-d(0, 1.2, 2.4, 0.9, [*Creata*], fill: colore-sfondo)
  box-d(5.0, 0.6, 2.6, 2.1, [*In corso*], fill: colore-sfondo)
  box-d(12.4, 0.35, 3.6, 0.95, [*Completata* \ visibile in dashboard], fill: colore-accento.lighten(65%), bordo: colore-accento.darken(20%))
  box-d(12.4, 1.75, 3.6, 1.15, [*Interrotta*], fill: colore-sfondo)
  fr((2.4, 1.65), (5.0, 1.65)); nt(2.4, 1.25, 2.6, [prima unità])
  fr((7.6, 0.85), (12.4, 0.85)); nt(7.6, 0.45, 4.8, [coda vuota ed esiti calcolati])
  fr((7.6, 2.0), (12.4, 2.0)); nt(7.6, 1.6, 4.8, [modello assente o annullamento])
  fr((12.4, 2.55), (7.6, 2.55)); nt(7.6, 2.8, 4.8, [ripresa dal primo giudizio mancante])
})) <fig-stati>

Ogni verifica ha le proprie esecuzioni. La dashboard legge, per ciascuna delle due verifiche, solo l’ultima *completata* e segnala a parte se ne esiste una più recente interrotta. RF-34 è così garantito dalla struttura: gli esiti non esistono finché la coda non è vuota.

== Acquisizione
#block(sticky: true)[La lettura segue l’ordine «prima il codice, poi il modello»:]

+ i *diagrammi* Mermaid, in file dedicati o in blocchi dentro il Markdown, sono letti da un lettore proprio, che ricava attori, casi d’uso, associazioni, inclusioni, estensioni e generalizzazioni;
+ i *documenti Markdown* sono divisi in sezioni; identificativi come `UC3.1` o `RF-06` e tabelle sono riconosciuti con espressioni configurabili;
+ la *documentazione* è associata al caso d’uso per identificativo e, se manca, per nome normalizzato; ciò che resta orfano è segnalato;
+ se un documento non ha struttura riconoscibile, le sue sezioni diventano unità di valutazione: il modello propone gli elementi, il motore ne controlla le citazioni.

Mermaid ammette negli identificativi solo lettere, cifre e trattino basso. La convenzione adottata è scrivere il codice nell’etichetta: `UC3_1("UC3.1 – Lettura dei diagrammi")`.

== Verifica casi d’uso – requisiti
#ftab([Fasi della prima verifica])[
  #tab((center, left, left, left), (0.8cm, 3.1cm, 1fr, 2.5cm), ("N.", "Fase", "Che cosa avviene", "Chi"), (
    [1], [Riferimenti espliciti], [I requisiti che citano il codice del caso d’uso sono candidati certi da valutare.], [Codice],
    [2], [Ordinamento lessicale], [Gli altri requisiti sono ordinati per somiglianza delle parole; si tengono i primi _k_ (valore iniziale: 8).], [Codice],
    [3], [Giudizio], [Per ogni candidato: lo realizza, in parte o no? Per ogni aspetto del caso d’uso (passi, estensioni, dati coinvolti): è coperto e da quale requisito?], [Modello],
    [4], [Seconda ricerca], [Se nessun candidato è pertinente, l’unità è riproposta con i requisiti rimanenti prima di dichiarare il caso d’uso scoperto.], [Codice e modello],
    [5], [Esito], [Le regole della @tab-regole trasformano i giudizi in esiti e discrepanze.], [Codice],
  ))
] <tab-verifica1>

Valutare i singoli *aspetti* e non una somiglianza complessiva è ciò che permette di trovare discrepanze come quella indicata da Zucchetti: i dati «data» e «ora» risultano senza requisito, anche se il testo nel complesso si somiglia.

== Verifica requisiti – codice <sez-verifica2>
La verifica ha due passaggi, distinti come UC6 e UC7:

+ *analisi*: ogni file sorgente, o una sua parte se è lungo, è un’unità. Il modello descrive i comportamenti osservabili in schede con file, righe, dati letti e prodotti. Le schede sono salvate con l’impronta del file e rifatte solo se il file cambia;
+ *confronto*: per ogni requisito si selezionano le schede più pertinenti. Il modello può leggere altro codice, poi dichiara il requisito implementato con almeno un’evidenza, non implementato indicando dove ha cercato, oppure non determinabile.

L’analisi non usa parser del linguaggio: legge testo e righe, quindi vale per PHP, TypeScript e Python senza lavoro aggiuntivo. Le schede che nessun requisito richiama sono il codice non specificato: la copertura inversa opzionale (RF-37, RF-38) si riduce a un conteggio, seguito da una conferma del modello.

== Regole di esito
#ftab([Dai giudizi agli esiti])[
  #tab((left, left, left), (3cm, 1fr, 1fr), ("Elemento", "Condizione", "Esito e discrepanza"), (
    table.cell(rowspan: 4)[Caso d’uso], [Nessun requisito pertinente dopo la seconda ricerca], [*Non rilevato* · caso d’uso senza requisiti],
    [Tutti gli aspetti coperti], [*Rispondente* · nessuna],
    [Almeno un aspetto non coperto o contraddetto], [*Non rispondente* · una discrepanza per aspetto],
    [Giudizio assente, non valido o incerto], [*Non determinabile* · causa registrata],
    table.cell(rowspan: 3)[Requisito], [Almeno un’evidenza valida e nessun aspetto mancante], [*Implementato* · nessuna],
    [Nessuna evidenza, oppure un aspetto mancante], [*Non implementato* · con gli aspetti mancanti],
    [Giudizio assente, non valido o incerto], [*Non determinabile* · causa registrata],
  ))
] <tab-regole>

Un requisito realizzato solo in parte resta «non implementato», perché RF-23 prevede tre esiti; la motivazione elenca ciò che manca, così l’informazione non va persa.

== Dashboard
C09 ricava dagli esiti un unico modello di dati, che i presentatori si limitano a disegnare. L’ordine delle righe è fissato dai codici e il testo non contiene l’ora di apertura: a parità di esiti la dashboard è identica (RV-04, indice MPD-DDA).

#ffig([Bozza della dashboard a caratteri])[
```text
SpecCheck · negozio-demo
Casi d'uso – requisiti  2027-03-12T10-41    Requisiti – codice  2027-03-12T11-20

Casi d'uso nei requisiti    ████████████████░░░░  12/15   2 no · 1 non rilevato
Requisiti nel codice        ██████████████░░░░░░  28/40   9 no · 3 incerti

DISCREPANZE (15)
 ✗ UC04  Prenotazione visita     dati «data», «ora» senza requisito
         docs/casi-uso.md:88 → RF-12 docs/requisiti.md:41
 ✗ RF-19 Esporta in CSV          nessuna evidenza nel codice
         docs/requisiti.md:63 · cercato in src/report/, src/export/
 ? RF-22 Notifica via email      non determinabile: citazione non trovata
```
] <fig-dashboard>

La dashboard si apre in due modi, con lo stesso contenuto: come schermata nel terminale di OpenCode (C14) e con `speccheck dashboard` da qualsiasi terminale (C15). La pagina HTML opzionale (UC11) è un secondo presentatore, in un file unico e senza server.

== Errori
#ftab([Gestione degli errori])[
  #tab((left, left), (4.6cm, 1fr), ("Situazione", "Comportamento"), (
    [Fonte illeggibile o formato non supportato (UC9)], [Il file è elencato con il motivo e la riga; l’acquisizione prosegue sulle altre fonti. Se manca un intero livello della catena, la verifica non parte.],
    [Modello non disponibile (UC10)], [L’esecuzione passa a «interrotta»; i giudizi già validi restano. Rilanciando il comando si riprende dal punto raggiunto.],
    [Il modello si ferma prima della fine], [Il tool `concludi` rifiuta e indica le unità mancanti; l’esecuzione resta riprendibile.],
    [Fonti cambiate durante la verifica], [Le impronte dei file non coincidono: le unità interessate tornano in coda.],
    [Nessun esito disponibile (UC8)], [La dashboard indica quale verifica eseguire e con quale comando.],
    [Archivio di una versione più recente], [Lettura rifiutata con un messaggio che indica la versione necessaria; nessuna sovrascrittura.],
  ))
] <tab-errori>

// ============================================================
= Dati

== Modello di dominio
#ffig([Entità principali e relazioni], tela(6.5, {
  box-d(0, 0.2, 3.9, 1.7, [*CasoUso* \ codice, nome, attori, relazioni, passi, estensioni, dati])
  box-d(6.05, 0.2, 3.9, 1.7, [*Requisito* \ codice, testo, riferimenti])
  box-d(12.1, 0.2, 3.9, 1.7, [*Comportamento* \ descrizione, dati letti e prodotti])
  fr((3.9, 1.0), (6.05, 1.0)); nt(3.9, 0.32, 2.15, [0..\* \ associato a])
  fr((9.95, 1.0), (12.1, 1.0)); nt(9.95, 0.32, 2.15, [0..\* \ realizzato da])
  box-d(0, 4.4, 3.9, 1.7, [*Esecuzione* \ verifica, stato, modello, impronte delle fonti])
  box-d(6.05, 2.9, 3.9, 1.4, [*Giudizio* \ risposta, motivazione], bordo: colore-accento.darken(20%))
  box-d(12.1, 2.9, 3.9, 1.4, [*Evidenza* \ file, righe, citazione])
  box-d(6.05, 4.9, 3.9, 1.4, [*Esito* \ valore, elemento], bordo: colore-accento.darken(20%))
  box-d(12.1, 4.9, 3.9, 1.4, [*Discrepanza* \ tipo, elementi, motivazione])
  fr((3.9, 4.8), (6.05, 3.8)); fr((3.9, 5.5), (6.05, 5.6))
  nt(4.0, 3.75, 1.4, [1..\*]); nt(4.3, 5.65, 1.4, [1..\*])
  fr((9.95, 3.6), (12.1, 3.6)); nt(9.95, 3.15, 2.15, [0..\*])
  fr((9.95, 5.6), (12.1, 5.6)); nt(9.95, 5.15, 2.15, [0..\*])
  fr((8.0, 4.3), (8.0, 4.9)); nt(8.1, 4.42, 1.5, [regole], al: left)
})) <fig-dominio>

Ogni elemento letto da una fonte ha una *posizione* (file, riga iniziale e finale), da cui dipende la possibilità di indicare gli elementi coinvolti in una discrepanza (RF-20). Se un caso d’uso non descrive i dati coinvolti (AS1), quell’aspetto non viene valutato e l’assenza è segnalata nell’inventario.

== Archivio
Gli esiti sono file JSON nella cartella `.speccheck/` del progetto verificato, l’unica in cui SpecCheck scrive.

```text
.speccheck/
  config.json                    fonti confermate dallo sviluppatore
  schede/<impronta>.json         schede di comportamento, riusabili tra esecuzioni
  esecuzioni/2027-03-12T10-41/
    esecuzione.json              verifica, stato, modello, impronte delle fonti
    inventario.json              casi d'uso e requisiti letti
    giudizi.jsonl                un giudizio per riga, solo in aggiunta
    esiti.json                   scritto una sola volta, alla conclusione
```

```json
{ "schema": 1, "esecuzione": "2027-03-12T10-41", "verifica": "uc-req",
  "esiti": [ { "elemento": "UC04", "valore": "non_rispondente",
      "associati": ["RF-12"],
      "discrepanze": [ { "tipo": "aspetto_non_coperto", "aspetto": "dati: data, ora",
          "motivazione": "RF-12 chiede solo l'importo",
          "evidenze": [ { "file": "docs/requisiti.md", "righe": [41, 41],
                          "citazione": "chiede all'utente l'importo" } ] } ] } ] }
```

Il campo `schema` è un numero di versione: ogni modifica incompatibile lo incrementa. Lo schema JSON è il contratto tra motore, dashboard e test ed è definito una sola volta nel codice, da cui derivano tipi e validazione.

== Sicurezza e riservatezza
- *Sola lettura.* L’agente nega ogni azione e ammette solo lettura e tool di SpecCheck. Nelle prove, una richiesta di modifica del modello è stata rifiutata e il file è rimasto invariato.
- *Scrittura confinata.* L’archivio risolve i percorsi e rifiuta quelli esterni a `.speccheck/`, compresi i collegamenti simbolici.
- *File riservati.* Il motore esclude i file `.env`, le chiavi e ciò che è elencato in `.gitignore`; i permessi dell’agente negano la lettura di `.env` e chiavi.
- *Fonti non fidate.* Documenti e codice possono contenere istruzioni rivolte al modello. Senza shell, rete e modifica, il danno possibile è soprattutto un giudizio errato.
- *Dati inviati al modello.* Il codice del progetto verificato è inviato al fornitore scelto dallo sviluppatore: il _Manuale Utente_ deve dirlo.

// ============================================================
= Decisioni architetturali <cap-decisioni>
Ogni decisione è descritta con il contesto, le alternative scartate e le conseguenze. Lo stato distingue ciò che è già stato provato (Appendice A) da ciò che dipende dagli esperimenti della @tab-esperimenti.

#ftab([Riepilogo delle decisioni])[
  #tab((center, left, left), (1.4cm, 1fr, 4.6cm), ("Id", "Decisione", "Stato"), (
    [DA1], [Il motore guida, il modello giudica], [Provata; da confermare con modelli reali (E1)],
    [DA2], [TypeScript, un solo pacchetto, architettura esagonale], [Proposta],
    [DA3], [Plugin e riga di comando sullo stesso nucleo], [Provata per il plugin],
    [DA4], [Esiti in file JSON nel progetto verificato], [Proposta],
    [DA5], [Dashboard come schermata TUI e da riga di comando], [Da confermare (E5)],
    [DA6], [Lettore Mermaid proprio; XMI dopo l’MVP], [Provata],
    [DA7], [Selezione lessicale, senza vettori semantici], [Da confermare (E2)],
    [DA8], [Codice letto come testo, senza parser del linguaggio], [Da confermare (E4)],
    [DA9], [OpenCode 2.6.x come versione di riferimento], [Proposta],
  ))
] <tab-decisioni>

#decisione("DA1", "Il motore guida, il modello giudica",
  [Il prodotto deve usare skill e comandi, ma ogni elemento deve ricevere un esito e i modelli piccoli perdono il filo nelle procedure lunghe (F1, F4, F6).],
  [Il motore mantiene la coda e consegna un’unità alla volta tramite tool; la skill spiega solo come giudicare.],
  [_Skill che conduce tutta la procedura_, come `openspec-verify-change`: completezza non garantita. _Motore che chiama direttamente il modello_ (`experimental.generate`): API sperimentale, perde agente, permessi e skill richiesti dal capitolato.],
  [Completezza e ripresa garantite dal codice. Il numero di chiamate cresce con gli elementi: 19 casi d’uso e 54 requisiti, come nella nostra _Analisi dei Requisiti_, danno 73 unità più quelle dei file di codice.])

#decisione("DA2", "TypeScript, un solo pacchetto, architettura esagonale",
  [Il gruppo ha 120 ore di progettazione e 144 di codifica. I plugin di OpenCode sono moduli TypeScript o JavaScript.],
  [Tutto il prodotto in TypeScript, in un pacchetto unico con strati controllati in CI.],
  [_Nucleo in Python con plugin sottile_: due linguaggi, due catene di strumenti e un requisito in più sulla macchina dell’utente. _Più pacchetti separati_: gestione delle versioni non giustificata dalle dimensioni.],
  [Un solo linguaggio da imparare e provare. Chi non conosce TypeScript va affiancato nel PoC (RT01).])

#decisione("DA3", "Plugin e riga di comando sullo stesso nucleo",
  [La logica deterministica può stare in un plugin o in un programma esterno (VE-2026-12-03); OpenCode cambia spesso (F3).],
  [Il plugin importa il nucleo e lo espone come tool; l’eseguibile `speccheck` espone lo stesso nucleo da terminale.],
  [_Skill che lancia l’eseguibile dalla shell_, come OpenSpec: obbligherebbe a concedere la shell all’agente, indebolendo la sola lettura.],
  [Se l’API dei plugin cambia si modificano solo C13 e C14; dashboard e test restano usabili da terminale. L’eseguibile richiede Node.js 22 o successivo, il plugin no.])

#decisione("DA4", "Esiti in file JSON nel progetto verificato",
  [Gli esiti devono essere persistenti e leggibili dalla dashboard (RF-27); il report va in una cartella dedicata (VE-2026-12-03).],
  [File JSON e JSONL in `.speccheck/`, con scrittura atomica e giudizi solo in aggiunta.],
  [_SQLite_: dipendenza nativa e file non leggibili a mano, senza vantaggi con poche centinaia di elementi. _Archivio interno di OpenCode_: non accessibile da riga di comando e legato all’API.],
  [Esiti confrontabili con Git. Lo sviluppatore decide se versionare la cartella o ignorarla.])

#decisione("DA5", "Dashboard come schermata TUI e da riga di comando",
  [La dashboard deve apparire nel terminale di OpenCode senza passare dal modello (RF-32, RV-03).],
  [Un plugin TUI registra il comando e la schermata; la riga di comando offre lo stesso contenuto.],
  [_Messaggio inserito nella sessione dal comando_: provato. Non chiama il modello, ma resta in attesa nella sessione e finirebbe nel contesto alla richiesta successiva. _Testo riportato dal modello_: vietato da RV-03.],
  [Se la schermata TUI si rivelasse instabile, la riga di comando soddisfa comunque RF-32. Nell’app desktop si usa la riga di comando o la pagina HTML.])

#decisione("DA6", "Lettore Mermaid proprio; XMI dopo l’MVP",
  [Basta un formato tra Mermaid e XMI (RF-06). Mermaid ha introdotto i diagrammi dei casi d’uso con la versione 12 e dalla 13 usa la parola chiave `usecase`.],
  [Lettore proprio per la sintassi `usecase` e `usecase-beta`; la libreria ufficiale è usata solo nei test, per controllare che gli esempi siano validi.],
  [_Libreria Mermaid nel prodotto_: la funzione pubblica valida il testo ma non restituisce attori e relazioni, e occupa 18 MB. _XMI per primo_: i file variano da uno strumento all’altro.],
  [La sintassi è recente: il lettore deve segnalare le righe che non riconosce invece di ignorarle. XMI (RF-08) è un secondo adattatore.])

#decisione("DA7", "Selezione lessicale, senza vettori semantici",
  [Confrontare ogni caso d’uso con ogni requisito costerebbe troppo e riempirebbe il contesto dei modelli piccoli.],
  [Riferimenti espliciti, poi ordinamento per parole (BM25) con riduzione alla radice in italiano e inglese.],
  [_Vettori semantici_: serve un secondo modello, che non tutti i fornitori offrono, e il risultato è più difficile da spiegare. _Nessuna selezione_: costo proporzionale al prodotto degli elementi.],
  [Sinonimi e lingue diverse tra documenti possono sfuggire: per questo esiste la seconda ricerca. Se E2 fallisce, si aggiunge una strategia senza modificare le verifiche.])

#decisione("DA8", "Codice letto come testo, senza parser del linguaggio",
  [L’MVP dovrebbe funzionare con PHP, TypeScript e Python sfruttando la comprensione del modello (VE-2026-12-03).],
  [Il modello descrive i comportamenti; il codice controlla che file, righe e citazioni esistano.],
  [_Albero sintattico per linguaggio_: preciso sulla struttura, ma con lavoro per ogni linguaggio e senza dire che cosa il programma fa.],
  [Indipendenza dal linguaggio. La prima analisi legge tutto il codice; le successive solo i file cambiati.])

#decisione("DA9", "OpenCode 2.6.x come versione di riferimento",
  [Zucchetti consiglia l’ultima versione disponibile e ammette di restare sulla precedente se una nuova compromette il lavoro (VE-2026-12-03).],
  [Si parte dalla 2.6.6. Le dipendenze sono bloccate alla versione esatta; l’aggiornamento si valuta a inizio sprint e si accetta solo se i test di sistema passano. Dal 2027-03-15 la versione non cambia più.],
  [_Inseguire sempre l’ultima versione_: OpenCode pubblica più volte al mese.],
  [Le API marcate come sperimentali non sono usate per funzioni obbligatorie.])

// ============================================================
= Distribuzione

== Struttura del repository
```text
speccheck/
  src/dominio/                 C01
  src/applicazione/            C02–C09 e porte
  src/adattatori/ingresso/     server/ (C13), tui/ (C14), cli/ (C15)
  src/adattatori/uscita/       lettori/ (C10), archivio/ (C11), presentatori/ (C12)
  skill/                       C16: speccheck, speccheck-uc-req, speccheck-req-codice
  installazione/               C17: installa.sh, installa.ps1
  test/                        unita/, contratto/, sistema/, qualita/
  progetti-prova/              progetti con discrepanze note ed esiti attesi
```

Il PoC resta nel repository `poc`, già creato, con la stessa divisione in strati ma senza obblighi di qualità del codice. L’MVP parte in un repository nuovo: si riportano solo le parti che gli esperimenti hanno confermato.

== Installazione
Il pacchetto contiene codice JavaScript già compilato, con le dipendenze incluse. Lo script lo copia come unica cartella in `~/.config/opencode/plugins/speccheck/`, oppure in `.opencode/plugins/` del progetto con l’opzione `--progetto`. Il plugin, una volta caricato, registra da solo tool, comandi, skill e agente: è questo che rende l’installazione un’unica operazione (RF-01). Lo script rende anche disponibile il comando `speccheck` se trova Node.js, controlla la versione di OpenCode, verifica che il plugin risulti caricato e, in caso di errore, ne comunica la causa e ripristina la situazione precedente. I file sono copiati e non collegati, per evitare i limiti di Windows sui collegamenti simbolici.

== Tecnologie
#ftab([Tecnologie e versioni di partenza])[
  #tab((left, left, left), (3.8cm, 3.2cm, 1fr), ("Tecnologia", "Versione", "Uso"), (
    [OpenCode e `@opencode/plugin`], [2.6.6], [Piattaforma ospite e API dei plugin],
    [TypeScript], [7.1], [Linguaggio del prodotto],
    [Node.js], [22 o successivo], [Sviluppo, test e riga di comando],
    [Zod], [4.6], [Schemi unici per tipi, validazione e schema JSON dei tool],
    [fast-xml-parser], [5.12], [Lettura di XMI (dopo l’MVP)],
    [Vitest], [5.1], [Test automatici e copertura],
    [dependency-cruiser], [18.9], [Controllo delle dipendenze tra strati in CI],
    [Mermaid], [13.0], [Solo nei test, come riferimento della sintassi],
  ))
] <tab-tecnologie>

// ============================================================
= Strategia di test <cap-test>

La parte deterministica e quella affidata al modello si provano in modo diverso: la prima con test che devono sempre passare, la seconda con misure statistiche.

#ftab([Livelli di test])[
  #tab((left, left, left), (2.8cm, 1fr, 3.2cm), ("Livello", "Contenuto", "Quando"), (
    [Unità], [Dominio, regole di esito, lettori, selezione. Nessun file reale né OpenCode.], [A ogni commit],
    [Contratto], [Ogni adattatore rispetta la propria porta; gli schemi dei tool non cambiano senza una nuova versione.], [A ogni commit],
    [Sistema], [OpenCode reale con *modello simulato*: un piccolo server locale che risponde come un’API compatibile OpenAI con risposte preparate. Ripete i casi d’uso principali (RQ-02).], [A ogni pull request],
    [Qualità], [Modelli reali sui progetti di prova, confrontati con gli esiti attesi. Produce gli indici della @tab-indici.], [A fine sprint, a mano],
  ))
] <tab-test>

Il modello simulato è la scelta che rende possibile RQ-02: costo nullo, risultati ripetibili e possibilità di provare risposte errate, interruzioni e richieste di modifica. La tecnica è già stata provata (Appendice A). I test di qualità non bloccano la CI, perché dipendono da un modello esterno.

Per il PoC non sono previsti test automatici, come indicato dal docente (VI-2026-11-30); i criteri sono quelli degli esperimenti.

#ftab([Indici di prodotto proposti per il _Piano di Qualifica_])[
  #tab((left, left, left, center, center), (2.4cm, 3cm, 1fr, 2.5cm, 1.7cm), ("Codice", "Indice", "Formula", "Accettabile", "Ottimo"), (
    [MPD-PRE], [Precisione delle discrepanze], [discrepanze corrette / discrepanze segnalate], [≥ 70%], [≥ 90%],
    [MPD-RIC], [Richiamo delle discrepanze], [discrepanze note trovate / discrepanze note], [≥ 80%], [≥ 95%],
    [MPD-STA], [Stabilità degli esiti], [elementi con lo stesso esito in tre esecuzioni / elementi], [≥ 80%], [≥ 95%],
    [MPD-NDT], [Esiti non determinabili], [esiti non determinabili / esiti], [≤ 15%], [≤ 5%],
    [MPD-COP], [Copertura dei test], [righe del nucleo eseguite dai test / righe del nucleo], [≥ 80%], [≥ 90%],
  ))
] <tab-indici>

Le soglie sono *proposte di partenza*, non derivate da misure: vanno riviste dopo WP05 e concordate con Zucchetti. Il richiamo ha una soglia più alta della precisione perché una discrepanza non segnalata è più dannosa di una segnalata per errore, che lo sviluppatore può scartare.

// ============================================================
= Piano di implementazione <cap-piano>

== Criteri
- *Prima i rischi.* Il PoC affronta le tre incertezze maggiori: tenuta del ciclo con modelli piccoli, qualità del confronto, comprensione del codice.
- *Un percorso completo prima dei dettagli.* Ogni incremento attraversa tutta la catena, dalla lettura alla dashboard.
- *Solo l’obbligatorio fino al congelamento.* I requisiti desiderabili e opzionali si affrontano se le attività obbligatorie sono concluse.

== Tappe
#ftab([Tappe del piano])[
  #tab((center, left, left), (2.3cm, 4.2cm, 1fr), ("Data", "Tappa", "Condizione di uscita"), (
    [2027-01-03], [Prima lettura completa], [Inventario di casi d’uso e requisiti dal progetto di prova],
    [2027-01-17], [PoC funzionante], [Verifica 1 completa, verifica 2 su almeno cinque requisiti, esperimenti E1–E4],
    [2027-01-26], [Incontro con Zucchetti], [PoC mostrato prima della revisione, come richiesto dalla proponente],
    [2027-01-31], [RTB], [Decisioni confermate o sostituite; documenti approvati],
    [2027-02-28], [MVP, prima metà], [Dai diagrammi agli esiti della verifica 1, con test],
    [2027-03-14], [MVP completo di funzioni], [Tutti i casi d’uso da UC2 a UC9],
    [2027-03-21], [Congelamento delle funzioni], [UC1 e UC10 conclusi; poi solo correzioni, prove e documenti],
    [2027-04-02], [PB e consegna], [39 requisiti obbligatori soddisfatti; versione 1.0],
  ))
] <tab-tappe>

Le date di RTB e PB riprendono la fine di S6 e S10 nel _Piano di Progetto_. Rispetto a quel calendario, l’architettura generale è anticipata a S4 e la progettazione di dettaglio a S7. Pasqua cade il 2027-03-28: il congelamento una settimana prima lascia margine.

#pagebreak()
== Pacchetti di lavoro
Le ore sono divise tra Progettista (Pg), Programmatore (Pr) e Verificatore (Ve). WP11 e WP12 procedono in parallelo: il motore si sviluppa su dati di prova e si integra con l’acquisizione nell’ultima settimana di S8.

// Tabella lunga: può continuare nella pagina successiva
#[
#show figure: set block(breakable: true)
#ftab([Pacchetti di lavoro e ore per ruolo])[
  #tab((center, left, left, center, center, center), (1.4cm, 1fr, 2cm, 0.9cm, 0.9cm, 0.9cm),
    ("Id", "Pacchetto e criterio di completamento", "Dipende da", "Pg", "Pr", "Ve"),
    pacchetti.map(p => (
      [*#p.at(0)* \ #text(size: 8.5pt, fill: colore-primario)[#p.at(1)]], [*#p.at(2)* \ #p.at(9)], [#p.at(8)], [#p.at(3)], [#p.at(4)], [#p.at(5)],
    )).flatten() + ([*Totale*], [], [], [*#somma(pacchetti, 3)*], [*#somma(pacchetti, 4)*], [*#somma(pacchetti, 5)*]))
] <tab-pacchetti>
]

#let calendario(inizio, fine, sp, tappa, colore, didascalia) = gantt(inizio, fine,
  pacchetti.filter(p => p.at(1) in sp).map(p => (nome: p.at(0) + " " + p.at(2), inizio: p.at(6), fine: p.at(7), colore: colore))
  + ((nome: tappa, data: fine, milestone: true),),
  modo: "settimane", didascalia: didascalia, larghezza-etichetta: 5.6cm)

#calendario("2026-12-21", "2027-01-31", ("S4", "S5", "S6"), "RTB", colore-accento.darken(15%), [Calendario del PoC, da S4 a S6])

#calendario("2027-02-01", "2027-04-02", ("S7", "S8", "S9", "S10"), "PB", colore-primario, [Calendario dell’MVP, da S7 a S10])

== Sostenibilità
#ftab([Ore dei pacchetti e ore disponibili per sprint])[
  #tab((left, center, center, center), (1fr, 2.7cm, 2.7cm, 3.8cm), ("Sprint", "Ore dei pacchetti", "Ore previste", "Restano per altri ruoli e documenti"),
    sprint.map(s => {
      let o = pacchetti.filter(p => p.at(1) == s.at(0)).map(ore-di).sum()
      ([#s.at(0) (#s.at(1) – #s.at(2))], [#o], [#s.at(3)], [#(s.at(3) - o)])
    }).flatten() + ([*Totale*], [*#pacchetti.map(ore-di).sum()*], [*#sprint.map(s => s.at(3)).sum()*], [*#(sprint.map(s => s.at(3)).sum() - pacchetti.map(ore-di).sum())*]))
] <tab-sostenibilita>

Rispetto alle ore per ruolo del _Piano di Progetto_ restano #(budget-ruoli.at(0) - somma(pacchetti, 3)) ore di progettazione su #budget-ruoli.at(0) e #(budget-ruoli.at(1) - somma(pacchetti, 4)) di codifica su #budget-ruoli.at(1), da cui vanno tolte quelle di S3, il cui consuntivo non è ancora disponibile. Per la verifica, tolte le 21 ore usate in S1 e S2, ne restano #(budget-ruoli.at(2) - 21 - somma(pacchetti, 5)) per S3 e per i documenti. Gli sprint più carichi sono S5 e S7, con meno di 10 ore per tutti gli altri ruoli: se non bastano, si rimanda parte di WP06 a S6 e di WP10 a S8. Le ore sono stime senza dati storici sul codice (rischio RO04): vanno riviste a fine S5 con il consuntivo del PoC.

Gli assegnatari non sono indicati, perché i ruoli si decidono all’inizio di ogni sprint. Da S7 in poi servono almeno due persone tra progettazione e codifica.

== Esperimenti del PoC <cap-esperimenti>
#ftab([Esperimenti, soglie e alternative])[
  #tab((center, left, left, left), (0.9cm, 1fr, 1fr, 1fr), ("Id", "Domanda", "Soglia per confermare", "Se non è raggiunta"), (
    [E1], [Un modello piccolo completa la coda senza fermarsi?], [Almeno il 95% delle unità registrate, con al massimo due correzioni ciascuna], [Una sessione nuova per ogni gruppo di unità, per azzerare il contesto],
    [E2], [La selezione lessicale trova i requisiti giusti?], [Requisito corretto tra i primi 8 in almeno il 95% dei casi], [Aumentare _k_ o aggiungere una selezione fatta dal modello],
    [E3], [I giudizi trovano le discrepanze inserite apposta?], [Soglie accettabili della @tab-indici con il modello grande], [Ridurre l’unità a un solo aspetto; tre giudizi con voto a maggioranza],
    [E4], [Le citazioni del codice sono corrette?], [Almeno il 90% valido al primo tentativo], [Fornire righe già numerate e far scegliere al modello solo l’intervallo],
    [E5], [La schermata TUI regge la dashboard? L’agente precedente è ripristinato a fine verifica?], [Funziona su macOS, Linux e Windows], [Riga di comando come unica via obbligatoria; verifica in una sessione separata],
    [E6], [Il plugin si accorge che il modello non risponde?], [Esecuzione «interrotta» e messaggio visibile], [Ricavare l’interruzione all’apertura successiva, dall’assenza della conclusione],
  ))
] <tab-esperimenti>

== Rischi del piano
#ftab([Rischi principali e risposta])[
  #tab((left, left, left), (4.2cm, 1fr, 1.9cm), ("Rischio", "Risposta", "Rif."), (
    [Festività e sessione d’esame riducono le ore del PoC], [WP01–WP03 non dipendono l’uno dall’altro. Se a metà S5 la verifica 1 non è completa, WP06 si limita a una prova manuale.], [RO01],
    [Il PoC smentisce DA1], [Ogni esperimento ha già un’alternativa; tutte toccano singoli componenti e lasciano invariato il dominio.], [RT02, RR01],
    [Una nuova versione di OpenCode rompe il plugin], [Versione bloccata; aggiornamento solo con test di sistema superati.], [RT03],
    [Manca un progetto di riferimento adatto], [Il progetto piccolo di WP03 non dipende da terzi. In alternativa, quello didattico dell’Università di Pisa offerto da Zucchetti. I nostri documenti sono in Typst e vanno prima convertiti in Markdown.], [RR02],
    [Conoscenza concentrata su una persona], [Ogni pacchetto è verificato da chi non l’ha scritto; WP01 si conclude con una dimostrazione al gruppo.], [RT01, RO02],
  ))
] <tab-rischi>

*Ordine di rinuncia.* Se le ore non bastano si rinuncia nell’ordine a: requisiti opzionali (RF-35–RF-40), immagini e XMI (RF-08, RF-09), secondo script di installazione (RF-03), schermata TUI (resta la riga di comando). I requisiti obbligatori non si toccano.

== Prossimi passi
+ Il gruppo discute le decisioni DA1–DA9 e approva o corregge il piano.
+ Il Responsabile riporta WP01–WP03 nel _Piano di Progetto_ di S4 e ne crea le issue.
+ I Verificatori valutano gli indici della @tab-indici per il _Piano di Qualifica_.
+ Il gruppo chiede a Zucchetti via mail la chiave per i modelli Qwen e Gemma, necessaria per WP05.

// ============================================================
= Tracciamento

== Requisiti e componenti
La tabella è generata dall’elenco dei componenti: la compilazione del documento fallisce se un requisito resta scoperto.

// Tabella lunga: può continuare nella pagina successiva
#[
#show figure: set block(breakable: true)
#ftab([Tracciamento requisito – componenti])[
  #tab((left, left, left, left), (1.7cm, 1fr, 1.7cm, 1fr), ("Codice", "Realizzato da", "Codice", "Realizzato da"), {
    let voci = tutti-requisiti.map(r => {
      let c = realizzati-da(r)
      let t = trasversali.find(t => t.at(0) == r)
      ([*#r*], if c.len() > 0 and t == none [#c.join(", ")] else if t != none and c.len() > 0 [#(c.join(", ") + "; ")#t.at(1)] else { t.at(1) })
    })
    let meta = calc.ceil(voci.len() / 2)
    range(meta).map(i => voci.at(i) + voci.at(i + meta, default: ([], []))).flatten()
  })
] <tab-tracciamento>
]

== Casi d’uso e componenti
#ftab([Tracciamento caso d’uso – componenti e pacchetti])[
  #tab((left, left, left, left), (1.6cm, 1fr, 4.6cm, 3cm), ("Codice", "Caso d’uso", "Componenti", "Pacchetti"), (
    [*UC1*], [Installazione di SpecCheck], [C13, C17], [WP15],
    [*UC2*], [Configurazione delle fonti], [C02, C11, C13], [WP11],
    [*UC3*], [Acquisizione dei casi d’uso], [C03, C10], [WP02, WP11],
    [*UC4*], [Acquisizione dei requisiti], [C03, C10], [WP02, WP11],
    [*UC5*], [Verifica casi d’uso – requisiti], [C01, C04, C05, C06, C11, C13, C16], [WP04, WP12],
    [*UC6*], [Analisi del codice sorgente], [C05, C07, C11, C16], [WP06, WP13],
    [*UC7*], [Verifica requisiti – codice], [C01, C04, C05, C08, C11, C13, C16], [WP06, WP13],
    [*UC8*], [Consultazione della dashboard], [C09, C11, C12, C14, C15], [WP07, WP14],
    [*UC9*], [Segnalazione di fonte non leggibile], [C03, C10], [WP11],
    [*UC10*], [Segnalazione di modello non disponibile], [C05, C11, C13], [WP07, WP15],
    [*UC11*], [Esplorazione della dashboard grafica], [C09, C12], [dopo l’MVP],
    [*UC12*], [Verifica della copertura del codice], [C08], [dopo l’MVP],
    [*UC13*], [Acquisizione da file PDF], [C10], [dopo l’MVP],
  ))
] <tab-uc>

// ============================================================
#heading(numbering: none)[Appendice A – Prove tecniche]

Le prove sono state eseguite il 2026-12-22 su Linux, con OpenCode 2.6.6, `@opencode/plugin` 2.6.6 e Mermaid 13.0.0, in un progetto vuoto. Il modello era simulato da un server locale con risposte preparate.

#ftab([Risultati delle prove])[
  #tab((left, left), (5.6cm, 1fr), ("Prova", "Risultato"), (
    [Plugin che registra agente, due tool e due comandi], [Caricato dalla cartella `.opencode/plugins/` senza configurazione. Il plugin gira nel runtime incluso in OpenCode (Bun 1.4.4), quindi non richiede Node.js.],
    [Ciclo «prossima, registra» guidato dal modello simulato], [Completato; il giudizio è stato scritto in `.speccheck/`.],
    [Agente con tutte le azioni negate tranne lettura e tool di SpecCheck], [Al modello risultano disponibili solo `read` e i due tool. La richiesta di usare `edit` è respinta e il file resta invariato.],
    [Comando che avvia la verifica], [Il comando cambia agente, invia la richiesta e il ciclo parte.],
    [Comando dashboard che inserisce un messaggio nella sessione], [Nessuna chiamata al modello, ma il messaggio resta in attesa nella sessione: soluzione scartata (DA5).],
    [Lettura di un diagramma `usecase`], [Un lettore di circa 20 righe ricava attori, casi d’uso, associazioni, inclusione ed estensione. La libreria ufficiale accetta lo stesso file e segnala riga e colonna di un errore.],
    [Lettura di un file XMI minimo], [Attori, casi d’uso, inclusione e associazione ricavati con fast-xml-parser.],
  ))
]

*Non ancora provato:* modelli reali, schermata TUI (l’API è presente, l’uso no), ripristino dell’agente precedente, Windows e macOS: sono oggetto degli esperimenti della @tab-esperimenti e di WP15. I file XMI esportati da strumenti reali si proveranno insieme al relativo lettore, dopo l’MVP.
