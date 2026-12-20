#import "/templates/documento.typ": documento, tabella, colore-primario, colore-scuro, colore-accento, colore-sfondo

#show: documento.with(
  titolo: "Piano di Qualifica",
  sottotitolo: "Capitolato C9 – SpecCheck · Zucchetti S.p.A.",
  gruppo: "Hex4dev",
  numero-gruppo: "14",
  versione: "0.2",
  data: "2026-12-20",
  uso: "Esterno",
  redattori: ("Matilde Pedrocchi", "Alessandro Ravenna",),
  verificatori: ("Alessandro Zanier",),
  registro: (
    ("0.2", "2026-12-20", "Alessandro Ravenna", "Da definire", "Stesura della sezione sulla qualità di prodotto e del cruscotto di qualità con i grafici degli indici"),
    ("0.1", "2026-12-04", "Matilde Pedrocchi", "Alessandro Zanier", "Stesura dello scheletro generale, della parte introduttiva del documento e degli indici relativi alla qualità di processo"),
  ),
)

= Introduzione

== Scopo del documento

Questo documento descrive come il gruppo intende garantire la qualità di SpecCheck, il prodotto richiesto dal capitolato C9 di Zucchetti S.p.A., e dei processi con cui lo realizza. Presenta gli obiettivi di qualità di processo e di prodotto, gli indici con cui vengono misurati, la strategia di verifica e validazione e il cruscotto che riporta lo stato delle misure.\
Gli obiettivi sono espressi in forma quantitativa: per ogni indice il documento fissa un valore accettabile e un valore ottimo, così che il loro raggiungimento sia verificabile e confrontabile da uno sprint all'altro. \
//Le soglie che dipendono dal capitolato sono concordate con Zucchetti S.p.A.
Il documento è incrementale: a ogni periodo viene aggiornato con le misure rilevate, gli esiti delle verifiche e le azioni di miglioramento decise dal gruppo.

== Scopo del prodotto

I modelli di linguaggio (LLM) producono codice a grande velocità, ma nessuno strumento dice se quel codice realizza davvero ciò che era stato richiesto. SpecCheck è un insieme di estensioni di OpenCode (skill, comandi, tool e almeno un plugin) che verifica la tracciabilità lungo la catena casi d'uso, specifiche dei requisiti e codice sorgente, e riporta in una dashboard lo stato della realizzazione e le discrepanze trovate. Il prodotto verifica; la realizzazione resta ai programmatori.

== Glossario

Per evitare ambiguità, tutti i termini tecnici e acronimi sono definiti nel _Glossario_. I termini presenti in quest'ultimo saranno segnalati con la seguente forma: termine#super[G].

== Riferimenti

=== Riferimenti normativi

- _Capitolato d'appalto C9 – SpecCheck_, Zucchetti S.p.A., a.a. 2026/2027
- _Regolamento del progetto didattico_, Prof. Tullio Vardanega, a.a. 2026/2027
- _Norme di Progetto_, Hex4dev, versione 0.4
- _Dichiarazione degli Impegni_, Hex4dev, versione 2.0 del 2026-11-09
- _Analisi dei Requisiti_, Hex4dev, versione 1.0

=== Riferimenti informativi

- _Presentazione del capitolato C9_, Zucchetti S.p.A., 2026
- _Piano di Progetto_, Hex4dev, versione 0.1
- _T7 (Qualità del software)_, Prof. Tullio Vardanega, a.a. 2026/2027
- _T8 (Qualità di processo)_, Prof. Tullio Vardanega, a.a. 2026/2027
- _T9 (Verifica e validazione: introduzione)_, Prof. Tullio Vardanega, a.a. 2026/2027
- _T10 (Verifica e validazione: analisi statica)_, Prof. Tullio Vardanega, a.a. 2026/2027
- _T11 (Verifica e validazione: analisi dinamica)_, Prof. Tullio Vardanega, a.a. 2026/2027

= Qualità di processo
La qualità di processo misura la qualità del modo in cui il gruppo lavora.
Per questo i processi del way of working descritti nelle _Norme di Progetto_, raggruppati secondo ISO/IEC 12207 in primari, di supporto e organizzativi, sono controllati con indici misurabili. \
Ogni indice ha un codice nella forma MPC-sigla, una formula, una fonte dei dati e due soglie: il valore accettabile, sotto il quale il gruppo avvia un'azione correttiva, e il valore ottimo, che è l'obiettivo di riferimento. \
Le misure sono rilevate alla fine di ogni sprint, sono cumulate dall'inizio del progetto e vengono riportate nel cruscotto di qualità.

== Processi primari

=== Fornitura
Il processo di fornitura comprende i rapporti con la proponente e col committente e il controllo di costi e tempi descritto nel _Piano di Progetto_.

Gli indici utilizzati per il monitoraggio della qualità di questo processo sono i seguenti:
+ *MPC-PV (Planned Value)*: Valore in euro del lavoro preventivato per lo sprint, calcolato dalle ore previste di ogni componente per la tariffa del suo ruolo.
+ *MPC-AC (Actual Cost)*: Costo in euro realmente sostenuto, calcolato dalle ore effettive di ogni componente per la tariffa del suo ruolo.
+ *MPC-EV (Earned Value)*: Valore in euro del lavoro completato nello sprint. Si ottiene moltiplicando il PV dello sprint per la quota di attività completate, ossia issue chiuse entro la fine dello sprint diviso issue pianificate per lo sprint, comprese quelle riportate dallo sprint precedente. Un'issue che resta aperta non genera EV nello sprint in cui è stata lavorata, e lo genera solo in quello in cui viene chiusa.
+ *MPC-CPI (Cost Performance Index)*: Efficienza dei costi. Un valore maggiore di 1 indica che il lavoro completato costa meno del previsto.
+ *MPC-SPI (Schedule Performance Index)*: Rispetto del calendario. Un valore maggiore di 1 indica che il gruppo è in anticipo sul piano.
+ *MPC-EAC (Estimate at Completion)*: Costo finale stimato se il gruppo continua con la stessa efficienza dei costi.
+ *MPC-ETC (Estimate to Complete)*: Costo ancora disponibile per completare il progetto.
+ *MPC-SO (Scostamento Ore)*: Differenza percentuale tra le ore effettive e le ore previste dello sprint, misurato sull'insieme del gruppo.
+ *MPC-OPC (Ore per Componente)*: Ore produttive cumulate da ciascun componente. Lo scarto è la differenza tra le ore di un componente e la media del gruppo. Il regolamento impone da 80 a 95 ore produttive per componente; il gruppo ne ha dichiarate 90 per tutti i componenti.

#tabella(
  (auto, 1fr, auto, 1fr, 1fr),
  ([Codice], [Indice], [Formula], [Accettabile], [Ottimo]),
  (
    [MPC-PV], [Planned Value], [$sum ("ore previste" times "tariffa del ruolo")$], table.cell(colspan: 2)[Dato di partenza, senza soglia propria],
    [MPC-AC], [Actual Cost], [$sum ("ore effettive" times "tariffa del ruolo")$], table.cell(colspan: 2)[Dato di partenza, senza soglia propria],
    [MPC-EV], [Earned Value], [$"PV" times "issue chiuse" / "issue pianificate"$], table.cell(colspan: 2)[Dato di partenza, senza soglia propria],
    [MPC-CPI], [Cost Performance Index], [$"EV" / "AC"$], [≥ 0,95], [≥ 1,0],
    [MPC-SPI], [Schedule Performance Index], [$"EV" / "PV"$], [≥ 0,9], [≥ 1,0],
    [MPC-EAC], [Estimate at Completion], [$"costo totale preventivato alla candidatura" / "CPI"$], [≤ 11.040 €], [≤ 11.040 €],
    [MPC-ETC], [Estimate to Complete], [$"EAC" - "AC"$], table.cell(colspan: 2)[Senza soglia propria, deriva da EAC],
    [MPC-SO], [Scostamento Ore], [$("ore effettive" - "ore previste") / "ore previste" times 100$], [da −10% a +5%], [da −3% a +3%],
    [MPC-OPC], [Ore per Componente], [ore cumulate del componente], [≤ 95], [≤ 95],
  ),
)

=== Sviluppo
Il processo di sviluppo comprende analisi dei requisiti, progettazione e codifica.

Gli indici utilizzati per il monitoraggio della qualità di questo processo sono i seguenti:
+ *MPC-RSI (Requirements Stability Index)*: Percentuale di requisiti che non cambiano da uno sprint al successivo. $R_"tot"$ sono i requisiti presenti nell'ultima versione approvata dell'_Analisi dei Requisiti_ all'inizio dello sprint; $R_"agg"$, $R_"mod"$ e $R_"rim"$ sono quelli aggiunti, modificati o rimossi durante lo sprint. I requisiti obbligatori derivano dal capitolato e non cambiano, quindi le variazioni riguardano soprattutto quelli desiderabili e opzionali.
+ *MPC-RTA (Requisiti con Test Associato)*: Percentuale di requisiti che hanno almeno un test corrispondente specificato nel _Piano di Qualifica_. Conta l'esistenza del test, non il suo superamento.

#tabella(
  (auto, auto, auto, auto, auto),
  ([Codice], [Indice], [Formula], [Accettabile], [Ottimo]),
  (
    [MPC-RSI], [Requirements Stability Index], [$(R_"tot" - (R_"agg" + R_"mod" + R_"rim")) / R_"tot" times 100$], [≥ 75%], [≥ 90%],
    [MPC-RTA], [Requisiti con Test Associato], [$"requisiti con almeno un test" / "requisiti totali" times 100$], [≥ 80%], [100%],
  ),
)

== Processi di supporto

=== Documentazione
Il processo di documentazione produce i documenti del progetto. La qualità si misura su due aspetti: la leggibilità e la correttezza ortografica. Entrambi si calcolano su ogni documento alla fine di ogni sprint, partendo dalla versione approvata più recente.

Gli indici utilizzati per il monitoraggio della qualità di questo processo sono i seguenti:
+ *MPC-GLP (Indice di Gulpease)*: Leggibilità di un testo in italiano, su una scala da 0 a 100 in cui valori più alti indicano un testo più leggibile. Nella formula, frasi, lettere e parole sono i totali contati nel testo del documento. Dal calcolo sono esclusi copertina, registro delle modifiche, indice, tabelle, formule e blocchi di codice.
+ *MPC-CO (Correttezza Ortografica)*: Numero di errori di ortografia e grammatica per documento, rilevati con un correttore automatico. I termini del _Glossario_ e i nomi propri sono aggiunti al dizionario del correttore, in modo che non vengano contati come errori.

#tabella(
  (auto, auto, auto, auto, auto),
  ([Codice], [Indice], [Formula], [Accettabile], [Ottimo]),
  (
    [MPC-GLP], [Indice di Gulpease], [$89 + (300 times n_"frasi" - 10 times n_"lettere") / n_"parole"$], [≥ 40], [≥ 60],
    [MPC-CO], [Correttezza Ortografica], [numero di errori per documento], [≤ 2], [0],
  ),
)

=== Verifica

Il processo di verifica accerta che le attività di sviluppo non introducano errori. L'indice di processo misura l'esito dei test automatici.

+ *MPC-TSR (Test Success Rate)*: Percentuale di test automatici sul codice eseguiti che hanno esito positivo. Si calcola su tutta la suite di test alla fine di ogni sprint, dal primo sprint in cui esistono test automatici; fino ad allora il valore è non disponibile.

#tabella(
  (auto, 1fr, auto, auto, auto),
  ([Codice], [Indice], [Formula], [Accettabile], [Ottimo]),
  (
    [MPC-TSR], [Test Success Rate], [$"test passati" / "test eseguiti" times 100$], [≥ 80%], [100%],
  ),
)

=== Gestione della qualità

Il processo di gestione della qualità controlla che gli obiettivi di qualità fissati in questo documento siano raggiunti.

+ *MPC-SMQ (Soddisfazione Metriche Qualità)*: Percentuale degli indici misurati nello sprint che sono entro la soglia accettabile. Il calcolo comprende tutti gli indici di processo e di prodotto con un valore disponibile. Quelli che in un determinato momento non sono disponibili vengono esclusi.

#tabella(
  (auto, auto, auto, auto, auto),
  ([Codice], [Indice], [Formula], [Accettabile], [Ottimo]),
  (
    [MPC-SMQ], [Soddisfazione Metriche Qualità], [$"indici entro la soglia accettabile" / "indici misurati" times 100$], [≥ 75%], [100%],
  ),
)

== Processi organizzativi

=== Gestione dei processi

Il processo di gestione dei processi coordina le attività del gruppo e controlla i rischi, che sono elencati nel _Piano di Progetto_.

+ *MPC-RIN (Rischi Inattesi)*: Numero di rischi che si sono verificati nello sprint e che non erano presenti nella tabella dei rischi del _Piano di Progetto_ al momento in cui si sono verificati.

#tabella(
  (auto, auto, auto, auto, auto),
  ([Codice], [Indice], [Formula], [Accettabile], [Ottimo]),
  (
    [MPC-RIN], [Rischi Inattesi], [numero di rischi verificatisi e non previsti nello sprint], [≤ 2], [0],
  ),
)

= Qualità di prodotto

La qualità di prodotto misura quanto SpecCheck soddisfa i requisiti dell'_Analisi dei Requisiti_. Ogni indice ha un codice nella forma MPD-sigla, una formula e due soglie, con lo stesso significato degli indici di processo.

== Idoneità funzionale

+ *MPD-ROS (Requisiti Obbligatori Soddisfatti)*: Percentuale di requisiti obbligatori soddisfatti. Nell'_Analisi dei Requisiti_ v1.0 i requisiti obbligatori sono 39. Derivano dal capitolato e non sono modificabili, quindi devono essere soddisfatti tutti.
+ *MPD-DDA (Determinismo della Dashboard)*: Percentuale di rigenerazioni della dashboard che, a parità di esiti salvati, riportano gli stessi dati. L'indice deriva dal requisito obbligatorio RV-04, che chiede che la dashboard riporti sempre gli stessi dati a parità di esiti salvati.

#tabella(
  (auto, 1fr, auto, auto, auto),
  ([Codice], [Indice], [Formula], [Accettabile], [Ottimo]),
  (
    [MPD-ROS], [Requisiti Obbligatori Soddisfatti], [$"obbligatori soddisfatti" / "obbligatori totali" times 100$], [100%], [100%],
    [MPD-DDA], [Determinismo della Dashboard], [$"rigenerazioni con gli stessi dati" / "rigenerazioni" times 100$], [100%], [100%],
  ),
)

= Strategie di verifica e testing

// ============================================================
//  Cruscotto di qualità: dati, calcoli e grafici
//
//  Per aggiornare il cruscotto a fine sprint basta aggiungere
//  un elemento all'array `sprint` qui sotto. Gli indici derivati
//  (PV, AC, SO, OPC) e i grafici si ricalcolano da soli.
// ============================================================

#let tariffe = (Re: 30, Am: 20, An: 25, Pg: 25, Pr: 15, Ve: 15)

#let componenti = (
  "Matteo Angelini",
  "Francesco Bassani",
  "Andrea Nogara",
  "Matilde Pedrocchi",
  "Alessandro Ravenna",
  "Alessandro Zanier",
)

// Ogni sprint riporta:
//   previste, effettive: righe (componente, ruolo, ore) dal Piano di Progetto
//   inattesi: rischi verificatisi e non presenti nel Piano di Progetto
#let sprint = (
  (
    nome: "S1",
    previste: (
      ("Matilde Pedrocchi", "Re", 7),
      ("Alessandro Zanier", "Am", 7),
      ("Francesco Bassani", "An", 8),
      ("Alessandro Ravenna", "An", 8),
      ("Matteo Angelini", "Ve", 6),
      ("Andrea Nogara", "Ve", 6),
    ),
    effettive: (
      ("Matilde Pedrocchi", "Re", 6),
      ("Alessandro Zanier", "Am", 7),
      ("Francesco Bassani", "An", 10),
      ("Alessandro Ravenna", "An", 10),
      ("Matteo Angelini", "Ve", 5),
      ("Andrea Nogara", "Ve", 4),
    ),
    inattesi: 0,
  ),
  (
    nome: "S2",
    previste: (
      ("Matteo Angelini", "Re", 6),
      ("Andrea Nogara", "Am", 7),
      ("Francesco Bassani", "An", 8),
      ("Alessandro Ravenna", "An", 8),
      ("Matilde Pedrocchi", "Ve", 5),
      ("Alessandro Zanier", "Ve", 5),
    ),
    effettive: (
      ("Matteo Angelini", "Re", 5),
      ("Andrea Nogara", "Am", 6),
      ("Francesco Bassani", "An", 7),
      ("Alessandro Ravenna", "An", 7),
      ("Matilde Pedrocchi", "Ve", 7),
      ("Alessandro Zanier", "Ve", 5),
    ),
    inattesi: 1,
  ),
)

// ---- Calcoli ----
#let ore(righe) = righe.map(r => r.at(2)).sum()
#let costo(righe) = righe.map(r => r.at(2) * tariffe.at(r.at(1))).sum()

#let misure = {
  let risultato = ()
  let pv = 0
  let ac = 0
  let opc = (:)
  for s in sprint {
    pv += costo(s.previste)
    ac += costo(s.effettive)
    for r in s.effettive {
      opc.insert(r.at(0), opc.at(r.at(0), default: 0) + r.at(2))
    }
    risultato.push((
      nome: s.nome,
      pvs: costo(s.previste),
      acs: costo(s.effettive),
      pv: pv,
      ac: ac,
      orep: ore(s.previste),
      oree: ore(s.effettive),
      so: (ore(s.effettive) - ore(s.previste)) / ore(s.previste) * 100,
      opc: opc,
      inattesi: s.inattesi,
    ))
  }
  risultato
}

// ---- Formattazione ----
#let virgola(x, cifre: 2) = str(calc.round(x, digits: cifre)).replace(".", ",").replace("-", "−")
#let euro(x) = {
  let s = str(int(calc.round(x)))
  let out = ""
  let n = s.len()
  for (i, c) in s.clusters().enumerate() {
    if i > 0 and calc.rem(n - i, 3) == 0 { out += "." }
    out += c
  }
  out + " €"
}

#let rosso = rgb("#D1495B")
#let arancio = rgb("#E9A23B")
#let verde = colore-accento.darken(25%)

// ---- Grafici ----
// etichette: testi dell'asse x; serie: array di (nome, valori, colore)
// tipo: "linee" oppure "barre"; soglie: array di (valore, etichetta, colore, allinea)
#let grafico(
  etichette,
  serie,
  tipo: "linee",
  ymin: 0,
  ymax: 1,
  passo: 0.25,
  soglie: (),
  formato: v => str(v),
  altezza: 5cm,
) = layout(size => {
  let sx = 1.5cm
  let w = size.width - sx - 0.2cm
  let n = etichette.len()
  let fy(v) = 1 - (calc.max(ymin, calc.min(v, ymax)) - ymin) / (ymax - ymin)
  let px(i) = sx + (i + 0.5) * w / n
  let base = fy(calc.min(calc.max(0, ymin), ymax))
  box(width: size.width, height: altezza + 0.9cm, {
    // griglia ed etichette dell'asse y
    let tacche = int(calc.round((ymax - ymin) / passo))
    for k in range(tacche + 1) {
      let v = ymin + k * passo
      place(top + left, dx: sx, dy: fy(v) * altezza, line(length: w, stroke: 0.4pt + luma(225)))
      place(top + left, dx: 0pt, dy: fy(v) * altezza - 0.45em,
        box(width: sx - 0.2cm, align(right, text(size: 7.5pt, formato(v)))))
    }
    // assi
    place(top + left, dx: sx, line(start: (0pt, 0pt), end: (0pt, altezza), stroke: 0.7pt + colore-scuro))
    place(top + left, dx: sx, dy: base * altezza, line(length: w, stroke: 0.7pt + colore-scuro))
    // soglie
    for s in soglie {
      let y = fy(s.valore) * altezza
      place(top + left, dx: sx, dy: y, line(length: w, stroke: (paint: s.colore, thickness: 0.9pt, dash: "dashed")))
      place(top + left, dx: sx + 0.1cm, dy: y - 1.05em,
        box(width: w - 0.2cm, align(s.at("allinea", default: right), text(size: 7pt, fill: s.colore, s.etichetta))))
    }
    // dati
    let ns = serie.len()
    for (j, s) in serie.enumerate() {
      if tipo == "barre" {
        let bw = w / n * 0.6 / ns
        for (i, v) in s.valori.enumerate() {
          if v != none {
            let ysup = calc.min(fy(v), base) * altezza
            let alt = calc.abs(fy(v) - base) * altezza
            let x0 = px(i) - w / n * 0.3 + j * bw
            place(top + left, dx: x0, dy: ysup, rect(width: bw, height: alt, fill: s.colore))
            place(top + left, dx: x0 - 0.4cm, dy: ysup - 1.1em,
              box(width: bw + 0.8cm, align(center, text(size: 7pt, fill: colore-scuro, formato(v)))))
          }
        }
      } else {
        let punti = ()
        for (i, v) in s.valori.enumerate() {
          if v != none { punti.push((px(i), fy(v) * altezza, v)) }
        }
        for k in range(1, punti.len()) {
          let a = punti.at(k - 1)
          let b = punti.at(k)
          place(top + left, line(start: (a.at(0), a.at(1)), end: (b.at(0), b.at(1)), stroke: 1.6pt + s.colore))
        }
        for p in punti {
          place(top + left, dx: p.at(0) - 2.6pt, dy: p.at(1) - 2.6pt, circle(radius: 2.6pt, fill: s.colore))
          place(top + left, dx: p.at(0) + 0.1cm, dy: p.at(1) - 1.2em,
            text(size: 7pt, fill: s.colore, weight: "bold", formato(p.at(2))))
        }
      }
    }
    // etichette dell'asse x
    for (i, e) in etichette.enumerate() {
      place(top + left, dx: px(i) - w / n / 2, dy: altezza + 0.2cm,
        box(width: w / n, align(center, text(size: 8pt, e))))
    }
  })
})

#let legenda(serie) = align(center, text(size: 8pt,
  serie.map(s => [#box(rect(width: 0.5cm, height: 0.22cm, fill: s.colore)) #s.nome]).join(h(1.2em))))

#let figura(corpo, didascalia) = figure(corpo, kind: image, supplement: [Figura], caption: didascalia)

#let esito(ok) = if ok == none [N/D] else if ok {
  text(fill: verde, weight: "semibold")[entro soglia]
} else {
  text(fill: rosso, weight: "semibold")[fuori soglia]
}

#let nomi = misure.map(m => m.nome)
#let ultima = misure.last()

= Cruscotto di qualità

Il cruscotto riporta lo stato degli indici definiti in questo documento, sprint per sprint. I dati di ore e costi vengono dalle sezioni di preventivo e consuntivo del _Piano di Progetto_; PV e AC sono calcolati con le formule della sezione Fornitura, moltiplicando le ore di ogni componente per la tariffa del suo ruolo. Sono inclusi gli sprint conclusi, cioè gli Sprint 1 e 2.

== Riepilogo

La tabella riporta il valore più recente di ogni indice di processo, cioè quello alla fine dello sprint #ultima.nome. Gli indici indicati come N/D non sono stati rilevati negli sprint conclusi.

#tabella(
  (auto, 1fr, auto, auto),
  ([Codice], [Indice], [Valore], [Esito]),
  (
    [MPC-PV], [Planned Value (cumulato)], [#euro(ultima.pv)], [—],
    [MPC-AC], [Actual Cost (cumulato)], [#euro(ultima.ac)], [—],
    [MPC-EV], [Earned Value], [N/D], esito(none),
    [MPC-CPI], [Cost Performance Index], [N/D], esito(none),
    [MPC-SPI], [Schedule Performance Index], [N/D], esito(none),
    [MPC-EAC], [Estimate at Completion], [N/D], esito(none),
    [MPC-ETC], [Estimate to Complete], [N/D], esito(none),
    [MPC-SO], [Scostamento Ore dello sprint], [#virgola(ultima.so)%], esito(ultima.so >= -10 and ultima.so <= 5),
    [MPC-OPC], [Ore per Componente (massimo)], [#calc.max(..ultima.opc.values())], esito(ultima.opc.values().all(o => o <= 95)),
    [MPC-RSI], [Requirements Stability Index], [N/D], esito(none),
    [MPC-RTA], [Requisiti con Test Associato], [N/D], esito(none),
    [MPC-GLP], [Indice di Gulpease], [N/D], esito(none),
    [MPC-CO], [Correttezza Ortografica], [N/D], esito(none),
    [MPC-TSR], [Test Success Rate], [N/D], esito(none),
    [MPC-RIN], [Rischi Inattesi], [#ultima.inattesi], esito(ultima.inattesi <= 2),
    [MPC-SMQ], [Soddisfazione Metriche Qualità], [N/D], esito(none),
  ),
)

== Fornitura

#figura(
  [
    #grafico(nomi, (
      (nome: "PV", valori: misure.map(m => m.pv), colore: colore-primario),
      (nome: "AC", valori: misure.map(m => m.ac), colore: arancio),
    ), ymin: 0, ymax: 2000, passo: 500, formato: euro)
    #legenda((
      (nome: "Planned Value", colore: colore-primario),
      (nome: "Actual Cost", colore: arancio),
    ))
  ],
  [MPC-PV e MPC-AC cumulati],
)

Nello Sprint 1 il PV è di #euro(misure.at(0).pvs) e l'AC di #euro(misure.at(0).acs): il gruppo ha speso 25 € in più del preventivo. Nello Sprint 2 il PV è di #euro(misure.at(1).pvs) e l'AC di #euro(misure.at(1).acs): il gruppo ha speso 70 € in meno. Dopo due sprint l'AC cumulato è di #euro(ultima.ac), contro un PV cumulato di #euro(ultima.pv).

#figura(
  grafico(nomi, (
    (nome: "SO", valori: misure.map(m => m.so), colore: colore-primario),
  ), tipo: "barre", ymin: -15, ymax: 10, passo: 5, formato: v => virgola(v, cifre: 1) + "%", soglie: (
    (valore: 5, etichetta: "accettabile ≤ +5%", colore: rosso, allinea: right),
    (valore: -10, etichetta: "accettabile ≥ −10%", colore: rosso, allinea: right),
  )),
  [MPC-SO per sprint],
)

Nello Sprint 1 il gruppo ha lavorato #misure.at(0).oree ore contro le #misure.at(0).orep previste. Nello Sprint 2 ne ha lavorate #misure.at(1).oree contro #misure.at(1).orep, con uno scostamento di #virgola(misure.at(1).so, cifre: 1)%. Entrambi i valori sono entro la soglia accettabile; quello dello Sprint 2 è fuori dalla soglia ottima di ±3%.

#figura(
  grafico(componenti.map(c => c.split(" ").last()), (
    (nome: "Ore", valori: componenti.map(c => ultima.opc.at(c, default: 0)), colore: colore-primario),
  ), tipo: "barre", ymin: 0, ymax: 100, passo: 20, soglie: (
    (valore: 95, etichetta: "massimo 95 ore", colore: rosso, allinea: right),
    (valore: 90, etichetta: "dichiarate 90 ore", colore: verde, allinea: left),
    (valore: 80, etichetta: "minimo 80 ore", colore: arancio, allinea: right),
  )),
  [MPC-OPC: ore produttive cumulate per componente],
)

Dopo due sprint le ore cumulate per componente vanno da #calc.min(..ultima.opc.values()) a #calc.max(..ultima.opc.values()), tutte sotto il massimo di 95 ore.

== Gestione dei processi

#figura(
  grafico(nomi, (
    (nome: "RIN", valori: misure.map(m => m.inattesi), colore: colore-primario),
  ), tipo: "barre", ymin: 0, ymax: 4, passo: 1, soglie: (
    (valore: 2, etichetta: "accettabile ≤ 2", colore: rosso, allinea: right),
  )),
  [MPC-RIN per sprint],
)

Nello Sprint 1 non si sono verificati rischi inattesi. Nello Sprint 2 si è verificato un rischio non previsto, la difficoltà di incontro interno, ora registrato nel _Piano di Progetto_ come RO06. Il valore è entro la soglia accettabile.

== Qualità di prodotto

Gli indici di prodotto non sono ancora stati rilevati: negli Sprint 1 e 2 non è stato prodotto codice.

#tabella(
  (auto, 1fr, auto),
  ([Codice], [Indice], [Valore]),
  (
    [MPD-ROS], [Requisiti Obbligatori Soddisfatti], [N/D],
    [MPD-DDA], [Determinismo della Dashboard], [N/D],
  ),
)
