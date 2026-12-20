#import "/templates/verbale-esterno.typ": *

#show: verbale-esterno.with(
  numero: "VE-2026-12-03",
  azienda: "Zucchetti",
  data: "03/12/2026",
  ora-inizio: "16:30",
  ora-fine: "16:58",
  luogo: "Online (Zoom)",
  oggetto: "Chiarimenti su OpenCode, OpenSpec e obiettivi di POC e MVP",
  verbalizzante: "Alessandro Ravenna",
  approvazione: "Alessandro Zanier",
  presenti-interni: ("Alessandro Ravenna", "Andrea Nogara", "Matilde Pedrocchi", "Francesco Bassani", "Matteo Angelini"),
  assenti-interni: ("Alessandro Zanier",),
  presenti-esterni: ("Gregorio Piccoli",),
)

= Ordine del giorno
+ Comandi e skill in OpenSpec
+ Versioni di OpenCode e OpenSpec da adottare
+ Compatibilità tra OpenCode CLI e OpenCode Desktop
+ Avvio della skill e reperimento della documentazione
+ Progetti su cui testare POC e MVP
+ Linguaggi di programmazione da supportare
+ Logica deterministica della skill e programmi esterni
+ Conferma dello scopo del prodotto
+ Vincoli di performance e scelta dei modelli
+ Comunicazione con l'azienda e lavoro di gruppo
+ Prossimi passi

= Resoconto
== Comandi e skill in OpenSpec
Il gruppo ha osservato che alcuni comandi visti nell'incontro precedente (es. `opsx propose`, `opsx apply`) appartengono a versioni di OpenSpec in cui erano ancora presenti. Il referente ha spiegato che nelle versioni recenti gli sviluppatori di OpenSpec hanno rimosso i comandi lasciando solo le skill. I comandi erano comunque solo un modo per attivare la skill corrispondente, che si attiva anche scrivendo la richiesta senza lo slash (es. "openspec propose"). Il gruppo non è vincolato alle scelte di OpenSpec: può prevedere dei comandi se li ritiene più comodi, ad esempio per avere la certezza che venga attivata la skill giusta. Secondo il referente il rischio di attivare la skill sbagliata nasce soprattutto quando in un progetto sono installate molte skill simili tra loro; limitandosi a quelle necessarie, l'agente di solito riconosce correttamente quale usare.

== Versioni di OpenCode e OpenSpec da adottare
Per OpenSpec e OpenCode si adotta l'ultima versione disponibile. Poiché questi strumenti cambiano molto di mese in mese, se in una fase avanzata del lavoro una nuova versione dovesse compromettere quanto già fatto, il gruppo può restare sulla versione precedente senza adottare la nuova.

== Compatibilità tra OpenCode CLI e OpenCode Desktop
Non c'è preferenza tra OpenCode da terminale (CLI) e l'interfaccia grafica (Desktop): la skill deve funzionare su entrambi. La priorità però è lo sviluppo della skill, non la sua portabilità. Garantire che skill e plugin funzionino in tutti gli ambienti proposti è compito di OpenCode: eventuali incompatibilità sono da considerarsi un difetto di OpenCode e non del gruppo.

== Avvio della skill e reperimento della documentazione
Il gruppo ha chiesto se la skill debba essere avviata manualmente dallo sviluppatore, indicando le fonti da cui recuperare la documentazione, oppure se debba individuarle in autonomia. Il referente preferirebbe che la skill usasse in autonomia la cartella di lavoro corrente; se il gruppo sceglie un approccio diverso, in cui le fonti vanno indicate esplicitamente, va comunque bene. Anche l'eventuale standardizzazione dei nomi delle cartelle da cui recuperare la documentazione è una decisione progettuale del gruppo.

== Progetti su cui testare POC e MVP
In teoria il sistema dovrebbe funzionare su qualunque progetto. Per non appesantire il lavoro degli studenti, che hanno tempi limitati, il capitolato ne richiede uno solo. Testare lo strumento su più progetti (ad esempio, come proposto dal gruppo, un progetto principale, uno più piccolo e uno di controllo) sarebbe però preferibile, perché uno strumento che funziona solo sul progetto d'esempio ha poco valore. È quindi un obiettivo desiderabile ma non obbligatorio.

Il referente ha condiviso la progressione proposta dal gruppo. Il POC, che deve mostrare un'impostazione architetturale e mettere alla prova le parti più rischiose, può essere verificato su un solo progetto. L'MVP va poi esteso a più progetti, anche per controllare che il buon risultato non dipenda da una coincidenza tra lo strumento e le caratteristiche del progetto scelto.

== Linguaggi di programmazione da supportare
La scelta dei linguaggi che lo strumento deve verificare spetta al gruppo. Il referente ha notato che i progetti di questo tipo sono tipicamente in PHP, TypeScript o Python, e che l'MVP dovrebbe riuscire a passare dall'uno all'altro, sfruttando la capacità del modello di comprendere il codice.

== Logica deterministica della skill e programmi esterni
Il gruppo ha chiesto se la logica deterministica degli script debba stare interamente nei file della skill o se la skill possa avviare un programma esterno. Vanno bene entrambe le soluzioni: una skill può usare gli strumenti messi a disposizione da OpenCode (glob, read, search ecc.) oppure chiamare esplicitamente dei comandi tramite bash, compresi programmi propri, come già fanno le skill di OpenSpec con il proprio eseguibile. Il gruppo deve usare ciò che serve, senza porsi vincoli artificiali.

== Conferma dello scopo del prodotto
Il gruppo ha descritto come immagina il POC. Si parte da un progetto di prova documentato, di cui sono noti i casi d'uso e l'analisi dei requisiti. La skill verifica il codice e controlla se requisiti e casi d'uso corrispondono a ciò che il progetto fa effettivamente: indica quali parti del codice realizzano un determinato caso d'uso o requisito e quali fanno qualcosa che non è specificato. Infine raccoglie queste informazioni in un report, salvato in un file all'interno di una cartella dedicata.

Il referente ha confermato che l'interpretazione è corretta. Ha ricordato inoltre che i casi d'uso vanno estesi con i dati coinvolti, così da poter individuare discrepanze come questa: il caso d'uso prevede che all'utente vengano chiesti data, ora e importo, ma il programma chiede solo l'importo.

== Vincoli di performance e scelta dei modelli
Al momento non ci sono vincoli di performance, perché non è ancora noto se e come l'obiettivo sia raggiungibile: imporre ad esempio un tempo massimo di analisi rischierebbe di escludere soluzioni valide. Il referente ha suggerito che sarebbe interessante confrontare il comportamento di modelli diversi. Un'analisi approfondita del codice potrebbe riuscire a un modello di frontiera e risultare più difficile per un modello più piccolo; documentare dei casi limite (es. riuscito con Gemini, non riuscito con Qwen) avrebbe quindi valore. Secondo il referente gli abbonamenti oggi molto generosi subiranno in futuro molte restrizioni, perciò questo tipo di valutazione diventerà rilevante. Ha osservato anche che, su compiti molto complessi, persino i modelli di frontiera a volte entrano in loop per ore.

== Comunicazione con l'azienda e lavoro di gruppo
Il prossimo incontro si terrà quando il gruppo avrà qualcosa di concreto da mostrare; in ogni caso, prima della revisione del POC si farà una verifica con l'azienda. Per dubbi brevi il gruppo può scrivere via mail, oppure confrontarsi con il referente anche con un solo membro, senza dover riunire tutto il gruppo. Le informazioni ottenute vanno però distribuite a tutti i membri: è un compito del gruppo, non dell'azienda.

Il referente ha raccomandato di informare il membro assente e ha ricordato che i docenti verificano con attenzione che tutto il gruppo abbia lavorato. All'esame faranno parlare i membri a turno e porranno domande per controllare il contributo di ciascuno: è accettabile che ognuno si concentri su un aspetto (documentazione, programmazione, difficoltà incontrate), ma tutti devono sapere cosa è stato fatto.

== Prossimi passi
Il gruppo proseguirà le prove con OpenCode e OpenSpec e lo sviluppo verso il POC. Per eventuali dubbi contatterà l'azienda via mail e, prima della revisione del POC, fisserà un incontro di verifica.
