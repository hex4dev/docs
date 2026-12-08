#import "/templates/documento.typ": documento, tabella, colore-primario, colore-scuro, colore-accento, colore-sfondo, todo

#show: documento.with(
  titolo: "Piano di Qualifica",
  sottotitolo: "Capitolato C9 – SpecCheck · Zucchetti S.p.A.",
  gruppo: "Hex4dev",
  numero-gruppo: "14",
  versione: "0.1",
  data: "2026-11-29",
  uso: "Esterno",
  redattori: ("Matilde Pedrocchi",),
  verificatori: (),
  registro: (
    ("0.1", "2026-12-04", "Matilde Pedrocchi", "", "Stesura dello scheletro generale e della parte introduttiva del documento; prime ipotesi di indici per la qualità del processo di fornitura, sviluppo e documentazione"),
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
- _Norme di Progetto_, Hex4dev, versione 0.3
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
+ *MPC-GLP, (Indice di Gulpease)*: Leggibilità di un testo in italiano, su una scala da 0 a 100 in cui valori più alti indicano un testo più leggibile. Nella formula, frasi, lettere e parole sono i totali contati nel testo del documento. Dal calcolo sono esclusi copertina, registro delle modifiche, indice, tabelle, formule e blocchi di codice.
+ *MPC-CO (Correttezza Ortografica)*: Numero di errori di ortografia e grammatica per documento, rilevati con un correttore automatico. I termini del _Glossario_ e i nomi propri sono aggiunti al dizionario del correttore, in modo che non vengano contati come errori.

Gli indici utilizzati per il monitoraggio della qualità di questo processo sono i seguenti:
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
    [MPC-SMQ], [Quality Metrics Satisfied], [$"indici entro la soglia accettabile" / "indici misurati" times 100$], [≥ 75%], [100%],
  ),
)

== Processi organizzativi

=== Gestione dei processi

Il processo di gestione dei processi coordina le attività del gruppo e controlla i rischi, che sono elencati nel Piano di Progetto.

+ *MPC-RIN* (Rischi Inattesi): Numero di rischi che si sono verificati nello sprint e che non erano presenti nella tabella dei rischi del _Piano di Progetto_ al momento in cui si sono verificati.

#tabella(
  (auto, auto, auto, auto, auto),
  ([Codice], [Indice], [Formula], [Accettabile], [Ottimo]),
  (
    [MPC-RIN], [Rischi inattesi], [numero di rischi verificatisi e non previsti nello sprint], [≤ 2], [0],
  ),
)

= Qualità di prodotto

= Strategie di verifica e testing

= Cruscotto di qualità
