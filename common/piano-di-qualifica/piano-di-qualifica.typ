#import "/templates/documento.typ": documento, tabella, colore-primario, colore-scuro, colore-accento, colore-sfondo, todo

#show: documento.with(
  titolo: "Piano di Qualifica",
  sottotitolo: "Capitolato C9 – SpecCheck · Zucchetti S.p.A.",
  gruppo: "Hex4dev",
  numero-gruppo: "14",
  versione: "0.1",
  data: "2026-11-29",
  uso: "Esterno",
  redattori: ("Alessandro Zanier", "Matilde Pedrocchi"),
  verificatori: (),
  registro: (
    ("0.1", "2026-11-29", "Matilde Pedrocchi", "", ""),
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

== Processi primari

== Processi di supporto

== Processi organizzativi

= Qualità di prodotto

= Strategie di verifica e testing

= Cruscotto di qualità
