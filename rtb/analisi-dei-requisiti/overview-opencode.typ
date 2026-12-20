// ============================================================
//  Overview di OpenCode – Hex4dev, capitolato C9 SpecCheck (Zucchetti S.p.A.)
//  Attività VI-2026-11-16-A9 (rif. D9), issue #67.
//
//  Compilare dalla root del repository con:
//    typst compile --root . rtb/overview-opencode/overview-opencode.typ
// ============================================================

#import "/templates/documento.typ": documento, tabella, colore-primario, colore-scuro, colore-accento, colore-sfondo

#show: documento.with(
  titolo: "Overview di OpenCode",
  sottotitolo: "OpenCode (CLI e desktop) e le skill di OpenSpec come modello per SpecCheck",
  gruppo: "Hex4dev",
  numero-gruppo: "14",
  versione: "0.3",
  data: "2026-12-15",
  uso: "Interno",
  redattori: ("Francesco Bassani", "Alessandro Ravenna, Matilde Pedrocchi"),
  verificatori: ("Matilde Pedrocchi", "Alessandro Zanier, Alessandro Ravenna"),
  registro: (
    ("0.3", "2026-12-15", "Matilde Pedrocchi", "Alessandro Ravenna", "Correzioni al registro delle modifiche: aggiunta di un verificatore mancante"),
    ("0.2", "2026-11-30", "Alessandro Ravenna", "Matilde Pedrocchi", "Integrazioni dalla revisione: motivazione del focus su OpenSpec, avvertenze di installazione, modelli grandi, diagrammi come immagini, rischi su versioni e link simbolici"),
    ("0.1", "2026-11-29", "Francesco Bassani", "Matilde Pedrocchi", "Prima stesura: OpenCode V2 (CLI, desktop, punti di estensione) e focus sulle skill di OpenSpec 2"),
  ),
)

// ------------------------------------------------------------
//  Componenti locali
// ------------------------------------------------------------

// Riquadro evidenziato per le osservazioni rilevanti per SpecCheck
#let speccheck(body) = block(
  width: 100%, fill: colore-sfondo, inset: 10pt, radius: 4pt,
  stroke: (left: 3pt + colore-accento), breakable: false,
)[
  #text(weight: "bold", fill: colore-scuro)[Per SpecCheck] \
  #body
]

// Nodo di un diagramma a blocchi
#let nodo(titolo, corpo, colore: colore-primario) = rect(
  width: 100%, inset: 8pt, radius: 4pt, stroke: 1pt + colore, fill: white,
)[
  #set par(justify: false)
  #set text(size: 9.5pt)
  #text(weight: "bold", fill: colore-scuro)[#titolo] \
  #corpo
]

#let freccia(testo: none) = align(center)[
  #set text(size: 8.5pt, fill: colore-scuro)
  #text(size: 14pt, fill: colore-primario)[↓] #if testo != none [ #h(4pt) _#testo _]
]

#set raw(theme: none)
#show raw.where(block: true): it => block(
  width: 100%, fill: rgb("#F7F7FA"), inset: 8pt, radius: 3pt,
  stroke: 0.5pt + colore-primario.lighten(70%),
  text(size: 8.5pt, it),
)

// ============================================================

= Introduzione

== Scopo del documento
Il documento risponde all'attività VI-2026-11-16-A9 (decisione D9 del verbale interno del 2026-11-16, issue #67): redigere un'overview di OpenCode prima del secondo incontro con Zucchetti. Ha due obiettivi:

+ descrivere OpenCode, nella versione da terminale (CLI e TUI) e nell'app desktop, con attenzione ai punti di estensione che SpecCheck dovrà usare: skill, comandi, agenti, tool e plugin;
+ analizzare in dettaglio le skill di OpenSpec, che il capitolato C9 indica come esempio di architettura fatta di comandi, skill ed eseguibile di supporto, e ricavarne indicazioni per la progettazione di SpecCheck.

Il capitolato propone di studiare anche altri strumenti: BMAD, Spec-kit e AI Unified Process per la gestione delle specifiche; Superpowers, agent-skills di Addy Osmani e «Grill me» di Matt Pocock come raccolte di skill. Il documento si concentra su OpenSpec perché è lo strumento che il capitolato indica come esempio di architettura.

Il documento è di studio e non prende decisioni: le proposte della @cap-modello e le domande della @cap-aperti vanno discusse dal gruppo e, dove serve, con il proponente.

== Versioni di riferimento e metodo
Entrambi gli strumenti sono cambiati molto nelle ultime settimane, quindi tutto ciò che segue vale per le versioni indicate in @tab-versioni.

#figure(
  tabella(
    (3cm, 2.4cm, 3cm, 1fr),
    ("Strumento", "Versione", "Rilascio", "Note"),
    (
      [OpenCode], [2.4.2], [2026-11-26], [Pacchetto npm `@opencode/cli`. La linea 2.x è la principale da ottobre 2026; il pacchetto storico `opencode-ai` resta sulla 1.x (1.19.6).],
      [OpenSpec], [2.2.0], [2026-11-24], [Pacchetto npm `@fission-ai/openspec`. La 2.0.0 è uscita l'11 novembre 2026, due giorni prima dell'incontro con Zucchetti.],
    ),
  ),
  caption: [Versioni analizzate],
) <tab-versioni>

Le informazioni vengono dalla documentazione ufficiale (#link("https://opencode.ai/docs")[opencode.ai/docs] e #link("https://openspec.dev/docs")[openspec.dev/docs]) e da prove pratiche: entrambi gli strumenti sono stati installati in un ambiente isolato, OpenSpec è stato inizializzato su un progetto di prova per OpenCode, ed è stato verificato tramite l'API del server di OpenCode che skill, comandi e plugin di prova vengono effettivamente caricati. I comandi usati sono riportati nell'Appendice A.

#speccheck[Durante l'incontro del 2026-11-13 il referente ha mostrato il flusso `opsx propose` / `opsx apply`, cioè OpenSpec 1.x. In OpenSpec 2 i comandi `/opsx:*` sono stati ritirati e sostituiti da skill con nomi diversi (@sez-openspec-2). Anche la voce _OpenSpec_ del Glossario usa ancora i nomi 1.x e andrà aggiornata.]

== Riferimenti
- Capitolato C9 – _SpecCheck_, Zucchetti S.p.A.: #link("https://www.math.unipd.it/~tullio/IS-1/2026/Progetto/C9-SpecCheck.pdf")
- Verbale esterno VE-2026-11-13 e verbale interno VI-2026-11-16 del gruppo Hex4dev.
- Documentazione di OpenCode: #link("https://opencode.ai/docs") e guida alla migrazione da V1: #link("https://opencode.ai/docs/migrate-v1/")
- Guida ai plugin server V2: #link("https://opencode.ai/docs/build/plugins/server/")
- Repository di OpenCode: #link("https://github.com/anomalyco/opencode")
- Documentazione di OpenSpec: #link("https://openspec.dev/docs") e guida al passaggio alla 2.0: #link("https://openspec.dev/docs/upgrade-to-2")
- Repository di OpenSpec: #link("https://github.com/Fission-AI/OpenSpec")

// ============================================================

= OpenCode in sintesi

== Cos'è
OpenCode è un agente di programmazione open source (licenza MIT), sviluppato da Anomaly (in precedenza il progetto stava sotto l'organizzazione GitHub `sst`, oggi `anomalyco`). Nel lessico del capitolato è un _harness_: avvolge un modello di linguaggio, gli fornisce strumenti per leggere e modificare file ed eseguire comandi, gestisce il contesto della conversazione e i permessi. Non è legato a un fornitore di modelli: si collega a decine di provider, compresi quelli locali, e mette a disposizione alcuni modelli gratuiti.

== L'architettura della versione 2
La versione 2 ha cambiato l'architettura in profondità. Non c'è più un programma da terminale autonomo, ma un *servizio in background* unico a cui si collegano tutti i client: terminale, app desktop, browser e script. Una sessione avviata nel terminale si può quindi riprendere dall'app desktop o dal browser senza perdere lo stato. La 2.0 è entrata in beta pubblica a luglio 2026 ed è diventata la linea principale a ottobre 2026.

#figure(
  kind: image,
  grid(
    columns: (1fr, 1fr, 1fr, 1fr),
    column-gutter: 6pt,
    nodo([TUI / CLI], [`opencode`, `opencode mini`, `opencode run`]),
    nodo([Desktop], [App per macOS, Windows e Linux]),
    nodo([Web], [`opencode pair` genera un link monouso]),
    nodo([Script e SDK], [`opencode api`, `@opencode/client`, ACP]),
  ) + freccia(testo: "API HTTP con autenticazione") + nodo(
    [Servizio OpenCode (background service, oppure `--standalone`)],
    [Sessioni, agenti, permessi, configurazione, skill, comandi, plugin server, server MCP, connessione ai provider],
    colore: colore-accento,
  ) + freccia() + grid(
    columns: (1fr, 1fr),
    column-gutter: 6pt,
    nodo([Provider di modelli], [Cloud (Anthropic, OpenAI, Google, OpenRouter…), servizi di OpenCode, locali (LM Studio, server compatibili OpenAI)]),
    nodo([Progetto dell'utente], [File, shell, git; cartella `.opencode/`, `AGENTS.md`, `.agents/skills/`]),
  ),
  caption: [Architettura di OpenCode V2],
) <fig-architettura>

Il servizio espone un'API HTTP descritta in OpenAPI 3.1 (`/openapi.json`), protetta da password (nome utente fisso `opencode`). Nelle prove è servita a verificare dall'esterno quali skill, comandi, agenti e plugin il servizio aveva caricato per un progetto (operazioni `skill.list`, `command.list`, `agent.list`, `plugin.list`).

== Differenze principali rispetto alla V1
La V2 accetta ancora i file di configurazione della V1, che normalizza in memoria, ma introduce rotture che chi studia materiale meno recente deve conoscere (@tab-v1v2).

#figure(
  tabella(
    (3.2cm, 1fr, 1fr),
    ("Area", "V1", "V2"),
    (
      [Architettura], [CLI autonoma con server interno], [Servizio in background condiviso da tutti i client],
      [Agenti], [chiavi `agent` e `mode`, `prompt`, `maxSteps`], [chiave `agents`, `system`, `steps`],
      [Comandi], [chiave `command`, `subtask`], [chiave `commands`, `subagent` (eseguito in background)],
      [Permessi], [oggetto `permission`], [array ordinato `permissions` (vince l'ultima regola che corrisponde)],
      [Tool], [`bash`, `task`, `write`/`patch`], [`shell`, `subagent`, `edit`],
      [Plugin], [API V1], [nuova API (`Plugin.define`); i plugin V1 non girano in V2],
      [Skill], [`skills.paths` e `skills.urls`], [un unico array `skills`; le skill esistenti non cambiano],
      [LSP], [language server integrati], [configurazione accettata ma ignorata],
    ),
  ),
  caption: [Cambiamenti principali tra OpenCode V1 e V2],
) <tab-v1v2>

#speccheck[Tutorial, esempi e plugin di terze parti scritti per la V1 vanno controllati prima di essere riusati: la plugin API è cambiata e i plugin V1 non vengono caricati. Conviene fissare subito la versione di riferimento (questione Q8 dell'_Analisi dei Requisiti_), indicativamente la linea 2.4.]

// ============================================================

= OpenCode da terminale

== Installazione
OpenCode è distribuito come binario per macOS (Apple silicon e Intel), Windows (x64 e ARM64) e Linux (glibc e musl). Le vie principali sono:

```sh
curl -fsSL https://opencode.ai/v2/install | bash   # script ufficiale (macOS, Linux)
brew install anomalyco/tap/opencode                # Homebrew
npm install -g @opencode/cli                       # npm: pacchetto V2
opencode --version                                 # nelle prove: opencode v2.4.2
```

Attenzione al nome del pacchetto npm: `opencode-ai` installa ancora la V1. Su Windows la documentazione indica di usare il binario o l'installer, non i gestori di pacchetti.

Altri gestori di pacchetti hanno requisiti specifici:
- con mise (`mise use -g opencode`) serve la versione 2026.10.9 o successiva: le precedenti installano OpenCode 1;
- con Bun e pnpm va autorizzato lo script di postinstall che sceglie il binario nativo: `bun install -g --trust @opencode/cli` e `pnpm add -g --allow-build=@opencode/cli @opencode/cli`;
- su Arch Linux il pacchetto AUR si chiama `opencode-beta` (`paru -S opencode-beta`).

== Interfacce da terminale
- `opencode [cartella]` apre la TUI completa sul progetto. Il collegamento a un provider si fa dalla TUI con `/connect`.
- `opencode mini` apre un'interfaccia ridotta.
- `opencode run "messaggio"` esegue un prompt senza interfaccia interattiva. Accetta `--agent`, `--model provider/modello`, `--format json` e `--auto` (approva i permessi non negati esplicitamente): è il modo naturale per automatizzare prove e test.
- `opencode serve` avvia il servizio API e web; `--standalone` usa un servizio privato invece di quello condiviso, utile per prove isolate e per i test.

I sottocomandi più utili sono riassunti in @tab-cli.

#figure(
  tabella(
    (3.4cm, 1fr),
    ("Sottocomando", "Funzione"),
    (
      [`run`], [Esegue un messaggio in modo non interattivo (anche su un worktree, con output JSON)],
      [`serve`, `service`], [Avvia il server API e web; gestisce il servizio in background],
      [`session`], [Gestisce le sessioni (elenco, ripresa, fork)],
      [`models`, `auth`], [Elenca i modelli disponibili; gestisce credenziali e integrazioni],
      [`mcp`], [Aggiunge, elenca e autentica server MCP],
      [`plugin`], [Installa, elenca, aggiorna e rimuove plugin],
      [`debug`], [Diagnostica: `debug agents`, `debug config`, `debug paths`],
      [`pair`], [Stampa link monouso per collegare browser o app],
      [`acp`], [Avvia un server Agent Client Protocol, per integrare OpenCode in editor compatibili],
      [`api`], [Fa una richiesta all'API del servizio in esecuzione],
      [`upgrade`, `uninstall`], [Aggiorna o disinstalla OpenCode],
    ),
  ),
  caption: [Sottocomandi principali di `opencode` 2.4.2],
) <tab-cli>

== Modelli e provider
I modelli si indicano nella forma `provider/modello`, con una variante opzionale dopo `#` (per esempio il livello di ragionamento). Oltre ai provider cloud sono integrati provider per modelli locali (per esempio LM Studio) ed è possibile configurare provider personalizzati con un `baseURL`. È la via per usare i modelli che Zucchetti mette a disposizione senza limiti, Gemma 4 26B e Qwen 3.8 27B, se esposti con un'API compatibile. Il capitolato prevede anche l'accesso a modelli grandi, con un tetto massimo di costo, senza indicare quali.

#speccheck[Il capitolato chiede di verificare la solidità del prodotto anche con modelli ridotti. Con `opencode run --model <provider/modello> --format json` la stessa verifica si può ripetere su più modelli in modo scriptabile, il che rende possibile confrontare gli esiti tra modelli nei test automatici.]

== Agenti integrati
Un agente è una configurazione del modello con un proprio prompt di sistema, un modello predefinito e regole di permesso. Gli agenti _primari_ si scelgono nella TUI; i _subagent_ vengono avviati da un agente primario con il tool `subagent`, sempre in sessioni figlie in background. Nella 2.4.2 gli agenti visibili sono:

- *build* (primario, predefinito): esegue i tool secondo i permessi configurati;
- *plan* (primario): agente in sola lettura per esplorare il codice e pianificare;
- *general* (subagent): ricerche e compiti in più passi;
- *explore* (subagent): esplorazione veloce del codice.

Esistono poi agenti nascosti di servizio (`compaction`, `summary`, `title`). Agenti nuovi si definiscono nella configurazione sotto `agents` oppure da un plugin.

== Configurazione, istruzioni e permessi
La configurazione si trova in `opencode.json` o `opencode.jsonc` e in due cartelle: `~/.config/opencode/` (globale) e `.opencode/` nella radice del progetto. Le istruzioni permanenti per l'agente vanno in `AGENTS.md`, che il comando integrato `/init` aiuta a scrivere; per compatibilità OpenCode legge anche `CLAUDE.md`.

I permessi sono regole _azione–risorsa–effetto_ valutate in ordine, dove vince l'ultima che corrisponde. Gli effetti sono `allow`, `ask` (chiede conferma) e `deny`. L'agente _build_ ha di default `allow` su tutto, con `ask` sulla lettura dei file `.env`.

```jsonc
{
  "permissions": [
    { "action": "*",     "resource": "*",           "effect": "allow" },
    { "action": "edit",  "resource": "*",           "effect": "ask"   },
    { "action": "skill", "resource": "speccheck-*", "effect": "allow" }
  ]
}
```

#speccheck[Il capitolato impone che SpecCheck _verifichi e non realizzi_. Un agente dedicato con `edit` negato sul progetto verificato rende questo vincolo un controllo tecnico, oltre che un'istruzione al modello.]

// ============================================================

= OpenCode Desktop

== Caratteristiche
L'app desktop è distribuita per macOS (`.dmg`), Windows (`.exe`, x64 e ARM64) e Linux (`.deb`, `.rpm`, AppImage). Il README del progetto la indica ancora come _beta_. Dalla V2 è un client del servizio condiviso: usa la stessa configurazione, gli stessi agenti, le stesse skill e le stesse sessioni della TUI. Le novità recenti più rilevanti sono:

- *2.2.0* (2026-10-27): app ridisegnata e *plugin desktop sperimentali*, che aggiungono pannelli, comandi o impostazioni all'interfaccia (export `./gui-experimental` del pacchetto del plugin, configurato nel file di configurazione globale);
- *2.2.4* (2026-10-30): terminali integrati legati alla sessione, che sopravvivono ai riavvii del servizio e restano sincronizzati con la TUI;
- tool `browser`: controlla il browser collegato all'app desktop.

== CLI o desktop
Le due interfacce non si escludono: condividono il servizio e si può passare dall'una all'altra sulla stessa sessione. Le differenze che contano per il progetto sono riassunte in @tab-cli-desktop.

#figure(
  tabella(
    (3.4cm, 1fr, 1fr),
    ("Aspetto", "TUI / CLI", "Desktop"),
    (
      [Stato], [Stabile, interfaccia di riferimento del capitolato], [Beta],
      [Automazione], [`opencode run`, output JSON, adatta a script e CI], [Uso interattivo],
      [Estensioni UI], [Plugin TUI (configurati in `cli.json`)], [Plugin GUI sperimentali],
      [Dashboard], [Solo testuale], [Possibili pannelli grafici tramite plugin],
      [Per SpecCheck], [Ambiente principale di uso e di test], [Opzione per la dashboard grafica opzionale],
    ),
  ),
  caption: [Confronto tra TUI/CLI e app desktop],
) <tab-cli-desktop>

#speccheck[Il requisito obbligatorio è una dashboard consultabile nel terminale (UC8, RF-32). Per la dashboard grafica opzionale (UC11) ci sono due strade: una pagina HTML generata da un applicativo esterno, indipendente dalla versione di OpenCode, oppure un plugin GUI per l'app desktop, più integrato ma basato su un'API ancora sperimentale. La prima è la più sicura.]

// ============================================================

= I punti di estensione di OpenCode <cap-estensione>

Il capitolato chiede un pacchetto unico di _skill, tool, comandi e almeno un plugin_. @tab-estensioni mette in relazione questi termini con i meccanismi offerti da OpenCode V2; le sezioni seguenti li descrivono uno per uno.

#figure(
  tabella(
    (2.4cm, 1fr, 1fr, 2.8cm),
    ("Termine", "Che cos'è in OpenCode", "Dove si definisce", "Deterministico?"),
    (
      [Skill], [Istruzioni in Markdown che il modello carica quando servono], [`.opencode/skills/`, `.agents/skills/`, `.claude/skills/`, globali], [No: le esegue il modello],
      [Comando], [Prompt riutilizzabile invocato con `/nome`], [`.opencode/commands/*.md` o chiave `commands`], [No: diventa un prompt],
      [Agente], [Prompt di sistema, modello e permessi dedicati], [Chiave `agents` o plugin], [No],
      [Tool], [Funzione chiamabile dal modello con input a schema], [Plugin (`ctx.tool`) o server MCP], [Sì: codice],
      [Plugin], [Modulo TypeScript/JavaScript caricato dal servizio], [`.opencode/plugins/`, globali, pacchetti npm], [Sì: codice],
    ),
  ),
  caption: [Componenti richiesti dal capitolato e meccanismi di OpenCode V2],
) <tab-estensioni>

== Skill
Una skill è un insieme di istruzioni riutilizzabili per un compito specifico: un file `SKILL.md` in una cartella, accanto al quale possono stare script, riferimenti e template. OpenCode cerca le skill in questi percorsi, dal meno al più prioritario:

+ skill integrate;
+ `.claude/skills/` e `.agents/skills/` (cartelle di compatibilità, di progetto e globali);
+ `~/.config/opencode/skills/` (globali);
+ `.opencode/skills/` del progetto;
+ voci esplicite dell'array `skills` nella configurazione, che accetta anche URL di cataloghi HTTP.

Per le cartelle di progetto la ricerca risale dalla cartella corrente fino alla radice del filesystem. L'identificatore della skill deriva dal percorso, non dal campo `name`, e in caso di identificatori uguali vince la sorgente con priorità più alta.

*Caricamento progressivo.* A ogni passo il modello vede solo identificatore, nome e descrizione delle skill consentite. Quando ne ha bisogno chiama il tool `skill` con l'identificatore; OpenCode controlla il permesso, aggiunge alla conversazione il corpo del Markdown e indica la cartella della skill con un campione dei file di supporto, che il modello legge solo se la skill lo dice. L'utente può forzare il caricamento scrivendo `@id-skill` nel prompt. Il frontmatter è facoltativo, ma senza `description` la skill non viene proposta al modello; `metadata.opencode/autoinvoke: false` (o `disable-model-invocation: true`) la nasconde lasciandola caricabile per nome.

```markdown
---
name: speccheck-uc-req
description: Verifica che ogni caso d'uso sia coperto da almeno un requisito. Usala quando
  l'utente chiede di controllare la tracciabilità tra casi d'uso e specifiche.
---
1. Esegui `speccheck parse --json` e leggi l'elenco dei casi d'uso e dei requisiti.
2. ...
```

#speccheck[La descrizione è l'unica parte che il modello vede prima di decidere: deve dire _quando_ usare la skill, con le frasi che l'utente scriverebbe. Le skill di OpenSpec (@cap-skill) seguono proprio questa regola.]

== Comandi
Un comando trasforma un prompt riutilizzabile in un comando slash: il file `.opencode/commands/traccia.md` si invoca con `/traccia` e OpenCode invia il testo espanso come messaggio dell'utente. Le sottocartelle diventano spazi di nomi (`team/review.md` → `/team/review`). Il frontmatter accetta `description`, `agent`, `model` e `subagent` (esecuzione in una sessione figlia in background). Nel corpo si possono usare `$ARGUMENTS`, gli argomenti posizionali `$1`, `$2`… e blocchi `` !`comando` ``, che eseguono un comando shell e ne inseriscono l'output prima dell'invio.

```markdown
---
description: Verifica la tracciabilità tra casi d'uso e specifiche
agent: plan
---
Usa il tool openspec_requirements e confronta i requisiti con i casi d'uso
in docs/casi-uso/. $ARGUMENTS
```

I blocchi `` !`…` `` girano fuori dal sistema dei permessi: vanno usati solo con comandi fidati e senza argomenti dell'utente. I comandi integrati nella 2.4.2 sono `/init` (scrittura guidata di `AGENTS.md`), `/review`, `/goal` e `/automation`.

#speccheck[RF-25 chiede che ogni verifica parta da un comando esplicito: il comando è il punto d'ingresso per l'utente, che poi delega a una skill (procedura) e a un tool o a un eseguibile (calcolo).]

== Tool personalizzati
In V2 non esiste una cartella di tool da riempire con file sciolti: un tool nuovo si registra *da un plugin* oppure arriva da un *server MCP*. I tool integrati sono `read`, `glob`, `grep`, `edit`, `write`, `patch`, `shell`, `webfetch`, `websearch`, `question`, `skill`, `subagent`, `execute` (Code Mode, che fa chiamare e combinare altri tool via JavaScript), i tool sui worktree e `browser`. Ognuno è soggetto ai permessi.

== Plugin
Un plugin è un modulo TypeScript o JavaScript caricato dal servizio. Viene scoperto automaticamente in `.opencode/plugins/` (file `.ts`/`.js` o cartelle-pacchetto) e in `~/.config/opencode/plugins/`, oppure dichiarato nell'array `plugins` della configurazione come pacchetto npm, cartella o URL Git, eventualmente con delle opzioni. I plugin si gestiscono anche con `opencode plugin add|list|update|remove`. Ne esistono tre tipi: *server* (logica, tool, hook), *TUI* (interfaccia del terminale) e *GUI* (app desktop, sperimentali).

Un plugin server esporta `Plugin.define({ id, setup(ctx) })` dal pacchetto `@opencode/plugin`. Attraverso `ctx` può:

- registrare *tool* con `ctx.tool.transform` (nome, descrizione, schema JSON dell'input, funzione `execute`);
- registrare *comandi*, *agenti* e *skill* (`ctx.command`, `ctx.agent`, `ctx.skill`), quindi distribuire l'intero pacchetto da un unico punto;
- agganciare *hook* sul ciclo di vita: prima e dopo l'esecuzione di un tool (`execute.before`, `execute.after`), sulla valutazione dei permessi, sui prompt dell'utente, sulle richieste al modello, sulla compattazione del contesto, sulla creazione dei processi shell;
- iscriversi agli *eventi* del servizio con `ctx.event.subscribe`.

Il plugin seguente, usato nelle prove, registra un tool che restituisce in JSON i requisiti delle specifiche OpenSpec del progetto. Il servizio lo ha caricato come attivo e il comando `/traccia` dell'esempio precedente è comparso tra i comandi del progetto.

```ts
// .opencode/plugins/speccheck-demo/index.ts
import { Plugin } from "@opencode/plugin"

export default Plugin.define({
  id: "speccheck-demo",
  setup(ctx) {
    ctx.tool.transform((editor) =>
      editor.add({
        name: "openspec_requirements",
        description: "Requisiti e scenari delle specifiche OpenSpec",
        input: { type: "object", properties: {}, additionalProperties: false },
        async execute() {
          const p = Bun.spawnSync(["openspec", "list", "--specs", "--json"])
          return { content: p.stdout.toString() }
        },
      }),
    )
  },
})
```

#speccheck[Il plugin è il posto naturale della componente deterministica richiesta dal capitolato (RV-02, RV-03): parsing di Mermaid e XMI, confronto, calcolo degli esiti e dashboard. Gli hook `execute.after` sui tool di modifica permettono inoltre di registrare quali file l'agente tocca, cioè la verifica degli interventi sul codice suggerita dal referente il 2026-11-13. Va però messo in conto che l'API dei plugin è cambiata tra V1 e V2 e potrebbe cambiare ancora: un eseguibile esterno chiamato dal plugin limita la parte esposta a questi cambiamenti. Il capitolato suggerisce anche di provare se i modelli leggono direttamente diagrammi salvati come immagini PNG o JPEG, e cita PlantUML e UMLet come strumenti UML: in quel caso la lettura passerebbe dal modello e non dal plugin.]

== Server MCP
OpenCode supporta server MCP locali e remoti (anche con OAuth), gestibili con `opencode mcp`. I loro tool sono raggiungibili di default tramite Code Mode (`execute`); con `codemode: false` vengono elencati direttamente al modello. MCP è un'alternativa al plugin per esporre tool scritti in qualsiasi linguaggio, ma il capitolato chiede esplicitamente almeno un plugin.

// ============================================================

= OpenSpec <cap-openspec>

== Cos'è
OpenSpec (Fission AI, licenza MIT) è un framework di _sviluppo guidato dalle specifiche_ per agenti di programmazione. L'idea è concordare _che cosa_ costruire prima di scrivere codice, fissandolo in specifiche Markdown versionate nel repository invece che nella cronologia della chat. Si compone di due parti:

- una *CLI* (`openspec`, Node.js 22.20 o successivo, oppure binario autonomo) che crea le cartelle, valida i file, ne estrae la struttura in JSON e archivia le modifiche;
- un insieme di *skill* installate nel progetto, che guidano l'agente nei vari passi del flusso e chiamano la CLI.

Si integra con decine di strumenti (87 identificatori nella 2.2.0), OpenCode compreso (identificatore `opencode` in `openspec init --tools`).

== Struttura del progetto e formato delle specifiche
`openspec init` crea questa struttura:

```text
openspec/
  config.yaml                   schema predefinito, contesto e regole del progetto
  specs/<capability>/spec.md    come si comporta oggi il sistema
  changes/<nome-modifica>/      una modifica in corso
    proposal.md                 perché e che cosa cambia
    specs/<capability>/spec.md  specifiche delta (ADDED / MODIFIED / REMOVED / RENAMED)
    design.md                   come (facoltativo)
    tasks.md                    checklist di implementazione
  changes/archive/AAAA-MM-GG-<nome>/   modifiche concluse
.agents/skills/openspec-*/SKILL.md     skill per gli agenti
```

Un requisito è un titolo `### Requirement:` con un testo che contiene SHALL o MUST, seguito da almeno uno scenario `#### Scenario:` con clausole *WHEN* / *THEN*. Le specifiche di una modifica sono _delta_ rispetto a quelle consolidate e vengono fuse in `openspec/specs/` all'archiviazione.

```markdown
## ADDED Requirements

### Requirement: Login con credenziali
Il sistema SHALL autenticare l'utente con email e password.

#### Scenario: Credenziali errate
- **WHEN** la password è errata
- **THEN** il sistema mostra un messaggio di errore
```

Con `openspec init --language Italian` gli artefatti vengono scritti in italiano, mantenendo in inglese titoli strutturali e parole chiave.

== Il flusso di lavoro
Il flusso predefinito (schema `spec-driven`) è: *esplorazione* facoltativa → *proposta* (proposal, specs, design, tasks) → *applicazione* dei task da parte dell'agente → *verifica* facoltativa → *archiviazione*, che fonde le specifiche delta in quelle consolidate e sposta la modifica nell'archivio con la data. Lo schema descrive gli artefatti, le loro dipendenze (`requires`), i template e le istruzioni per il modello; si può copiare e modificare con `openspec schema fork`. Il file `config.yaml` aggiunge invece `context` (istruzioni lette da ogni workflow) e `rules` per singolo artefatto, senza cambiare lo schema.

== La CLI come motore deterministico
La parte più interessante per SpecCheck è che la CLI fa tutto ciò che deve essere ripetibile, e lo restituisce in JSON (@tab-openspec-cli).

#figure(
  tabella(
    (4.6cm, 1fr),
    ("Comando", "Che cosa fa"),
    (
      [`openspec validate <nome> --json`], [Controlla la forma: requisiti senza scenari (errore), requisiti senza SHALL/MUST (avviso), modifiche senza delta],
      [`openspec show <nome> --json`], [Estrae delta, requisiti e scenari in JSON strutturato],
      [`openspec list --json` / `--specs`], [Modifiche in corso con task completati / totali; capability presenti],
      [`openspec status --change <nome> --json`], [Artefatti presenti, dipendenze, prossimi passi, percorsi],
      [`openspec instructions <artefatto> --json`], [Template, istruzioni e contesto per scrivere un artefatto],
      [`openspec archive <nome>`], [Fonde i delta nelle specifiche consolidate e archivia la modifica],
      [`openspec view`], [Dashboard interattiva da terminale di specifiche e modifiche],
    ),
  ),
  caption: [Comandi deterministici della CLI di OpenSpec 2.2.0],
) <tab-openspec-cli>

Nelle prove, un requisito senza scenari ha prodotto un `ERROR` di `validate`, e uno senza SHALL un `WARNING`. `show --json` ha restituito il requisito con nome, testo e scenari già separati, senza bisogno del modello.

== Cosa cambia con OpenSpec 2 <sez-openspec-2>
La 2.0 (11 novembre 2026) ha ritirato i comandi slash `/opsx:*`: ogni workflow è ora una skill, installata in un'unica copia in `.agents/skills/` e collegata agli strumenti che non leggono quella cartella. L'impostazione `delivery` (skill, comandi o entrambi) non esiste più. Per OpenCode la documentazione di OpenSpec indica l'invocazione `/openspec-propose`; quella di OpenCode prevede anche la menzione `@openspec-propose` nel prompt, e in ogni caso basta chiedere il lavoro in linguaggio naturale. La corrispondenza dei nomi è in @tab-nomi.

#figure(
  tabella(
    (1fr, 1fr, 1fr, 1fr),
    ("OpenSpec 1.x", "OpenSpec 2", "OpenSpec 1.x", "OpenSpec 2"),
    (
      [`/opsx:explore`], [`openspec-explore`], [`/opsx:new`], [`openspec-new-change`],
      [`/opsx:propose`], [`openspec-propose`], [`/opsx:continue`], [`openspec-continue-change`],
      [`/opsx:apply`], [`openspec-apply-change`], [`/opsx:ff`], [`openspec-ff-change`],
      [`/opsx:update`], [`openspec-update-change`], [`/opsx:verify`], [`openspec-verify-change`],
      [`/opsx:sync`], [`openspec-sync-specs`], [`/opsx:bulk-archive`], [`openspec-bulk-archive-change`],
      [`/opsx:archive`], [`openspec-archive-change`], [`/opsx:onboard`], [`openspec-onboard`],
    ),
  ),
  caption: [Nomi dei workflow in OpenSpec 1.x e 2],
) <tab-nomi>

`openspec update` aggiorna le skill e sostituisce per intero quelle integrate, quindi le modifiche fatte al loro interno si perdono: le personalizzazioni vanno in `config.yaml` o in skill con un nome diverso.

// ============================================================

= Focus: le skill di OpenSpec <cap-skill>

== Le skill installate
Il profilo predefinito (`core`) installa sette skill; le altre sei si aggiungono scegliendo un profilo personalizzato con `openspec config profile` e poi `openspec update`. @tab-skill le elenca con il ruolo e con ciò che possono modificare; il numero di righe dà un'idea di quanto sono dettagliate.

#figure(
  tabella(
    (4.4cm, 1.3cm, 1fr, 2.4cm),
    ("Skill", "Profilo", "Ruolo", "Può scrivere"),
    (
      [`openspec`], [core], [Punto d'ingresso: risponde alle domande, sceglie la skill giusta, concatena più passi (57 righe + 3 riferimenti)], [Niente],
      [`openspec-explore`], [core], [Partner di ragionamento prima di decidere (355 righe)], [Artefatti, solo su conferma],
      [`openspec-propose`], [core], [Crea la modifica e tutti gli artefatti in un passo (174 righe)], [Solo artefatti],
      [`openspec-update-change`], [core], [Rivede gli artefatti e li mantiene coerenti (108 righe)], [Solo artefatti],
      [`openspec-apply-change`], [core], [Esegue i task e li spunta in `tasks.md` (205 righe)], [Codice e `tasks.md`],
      [`openspec-sync-specs`], [core], [Fonde i delta nelle specifiche senza archiviare (289 righe)], [Specifiche],
      [`openspec-archive-change`], [core], [Controlla lo stato e archivia la modifica (227 righe)], [Specifiche, archivio],
      [`openspec-new-change`], [extra], [Crea la modifica e si ferma al primo artefatto], [Solo artefatti],
      [`openspec-continue-change`], [extra], [Scrive l'artefatto successivo], [Solo artefatti],
      [`openspec-ff-change`], [extra], [Scrive tutti gli artefatti mancanti], [Solo artefatti],
      [`openspec-verify-change`], [extra], [Verifica che il codice corrisponda alla modifica], [Niente],
      [`openspec-bulk-archive-change`], [extra], [Archivia più modifiche risolvendo i conflitti], [Specifiche, archivio],
      [`openspec-onboard`], [extra], [Percorso guidato su una piccola modifica reale], [Come i passi guidati],
    ),
  ),
  caption: [Skill di OpenSpec 2.2.0],
) <tab-skill>

Nelle prove, OpenCode 2.4.2 ha caricato tutte le tredici skill da `.agents/skills/` senza configurazione aggiuntiva: `openspec init --tools opencode` non scrive nulla nella cartella `.opencode/`.

== Anatomia di una skill
Tutte le skill hanno lo stesso frontmatter:

```yaml
---
name: openspec-verify-change
description: Verify implementation matches OpenSpec change artifacts. Use when the user
  wants to validate that implementation is complete, correct, and coherent before
  archiving. Also use when the user says "openspec verify" or "opsx verify".
allowed-tools: Bash(openspec:*)
license: MIT
compatibility: Requires openspec CLI.
metadata:
  author: openspec
  version: "1.0"
---
```

Alcune scelte sono da notare:

- la *descrizione* dice cosa fa la skill, quando usarla e le frasi che l'utente potrebbe scrivere, compresi i vecchi nomi `opsx …` per chi viene dalla 1.x;
- `allowed-tools: Bash(openspec:*)` dichiara che la skill usa solo la CLI di OpenSpec. Il campo non è tra quelli che la documentazione di OpenCode V2 dice di interpretare: i limiti reali vanno espressi con i permessi;
- `license` e `compatibility` sono campi di portabilità tra harness diversi, accettati ma non interpretati da OpenCode.

Il corpo è una procedura con passi numerati, un formato di output e una sezione di *guardrail*. Molti paragrafi sono uguali in tutte le skill (scelta dello _store_, controllo che il progetto usi OpenSpec): la ripetizione è voluta, perché ogni skill viene caricata da sola e deve essere autosufficiente.

== Il ruolo della skill «router»
La skill `openspec` non fa lavoro proprio: contiene una tabella _«l'utente vuole… → usa la skill…»_ e tre file di riferimento letti solo quando servono (`answers.md` per le domande su OpenSpec, `where-things-stand.md` per lo stato del lavoro, `without-skills.md` con la procedura da CLI per ogni workflow non installato). È un esempio di caricamento progressivo su due livelli: OpenCode carica la skill solo se pertinente, la skill carica i riferimenti solo se servono.

== Skill e CLI: chi fa cosa
Le skill non leggono né interpretano da sole la struttura dei file: chiedono alla CLI che cosa esiste, che cosa manca e dove scrivere, e lasciano al modello solo la parte che richiede giudizio. @fig-propose mostra il ciclo di `openspec-propose`.

#figure(
  kind: image,
  {
    set text(size: 9pt)
    grid(
      columns: (1fr, 1fr),
      column-gutter: 8pt,
      row-gutter: 6pt,
      nodo([Skill (modello)], [Capisce la richiesta, ricava un nome kebab-case, chiede chiarimenti se l'ambiguità cambia l'ambito]),
      nodo([CLI (deterministica)], [`openspec context --json`: radice del progetto, `config.yaml`], colore: colore-accento),
      nodo([Skill (modello)], [Crea la modifica], ),
      nodo([CLI (deterministica)], [`openspec new change <nome>`; `openspec status --json`: artefatti e dipendenze], colore: colore-accento),
      nodo([Skill (modello)], [Per ogni artefatto pronto: legge le dipendenze, esplora il codice, scrive il file], ),
      nodo([CLI (deterministica)], [`openspec instructions <artefatto> --json`: template, regole, percorso di output], colore: colore-accento),
      nodo([Skill (modello)], [Ripete finché tutti gli artefatti richiesti esistono, poi si ferma e aspetta]),
      nodo([CLI (deterministica)], [`openspec status --json` dopo ogni file; `validate` per la forma], colore: colore-accento),
    )
  },
  caption: [Divisione del lavoro tra skill e CLI in `openspec-propose`],
) <fig-propose>

La stessa divisione vale per le altre skill: `apply` riceve da `openspec instructions apply --json` i file di contesto e l'elenco dei task con lo stato; `archive` controlla con `status` e `list` che la modifica sia completa e poi chiama `openspec archive`.

== I guardrail
Le skill contengono regole esplicite su ciò che _non_ devono fare, scritte per resistere a richieste ambigue:

- *Confine della pianificazione*: `propose` scrive solo artefatti; anche se l'utente chiede di «costruire» qualcosa, si ferma dopo il piano e aspetta una nuova richiesta per l'applicazione.
- *Nessun effetto collaterale*: se il progetto non usa OpenSpec, le skill non creano la cartella `openspec/` e non lanciano `openspec init` senza richiesta.
- *Conferma prima di scrivere*: `explore` può leggere ed eseguire comandi in sola lettura, ma prima di modificare qualsiasi file descrive cosa farebbe e aspetta un sì in un messaggio separato.
- *Il contesto non è autorità*: le righe di `config.yaml` sono vincoli per il modello, non possono ampliare i permessi né cambiare il workflow, e non vanno copiate negli artefatti.
- *Rileggere dal disco*: prima di ogni artefatto le dipendenze vanno rilette dai file, perché l'utente può averle modificate.

== La skill di verifica
`openspec-verify-change` è la più vicina allo scopo di SpecCheck. Non modifica nessun file e produce un rapporto su tre dimensioni (@tab-verify).

#figure(
  tabella(
    (2.8cm, 1fr, 1fr),
    ("Dimensione", "Controlli", "Esito tipico"),
    (
      [Completezza], [Task completati (dal JSON della CLI); ogni requisito ADDED o MODIFIED ha un riscontro nel codice; i requisiti REMOVED non sono più implementati], [CRITICAL: task incompleto, requisito non trovato],
      [Correttezza], [Mappatura requisito → file e righe; ogni scenario è gestito nel codice e coperto da test], [WARNING: possibile divergenza, scenario non coperto],
      [Coerenza], [Rispetto delle decisioni di `design.md`; coerenza con le convenzioni del progetto], [SUGGESTION: deviazione di stile],
    ),
  ),
  caption: [Dimensioni e livelli della verifica in `openspec-verify-change`],
) <tab-verify>

Il rapporto si apre con una tabella riassuntiva, elenca i problemi per gravità con riferimenti `file:riga` e raccomandazioni concrete, e termina con un giudizio sulla possibilità di archiviare. La skill distingue con cura tra controllo _non applicabile_ e controllo _non verificato_ per mancanza di evidenze, e vieta di contare come superato un controllo saltato.

I limiti sono dichiarati dalla skill stessa. La ricerca dell'implementazione si basa su _parole chiave, percorsi dei file e inferenza ragionevole_, senza pretendere certezza. In caso di dubbio la skill preferisce il livello di gravità più basso e la verifica è definita _consultiva_. In altre parole, tutta la parte di confronto tra specifiche e codice è affidata al modello.

#speccheck[`openspec-verify-change` copre in forma non deterministica una parte di ciò che SpecCheck deve fare per la catena _specifiche → codice_ (UC6, UC7) e già ne propone il formato di rapporto (riassunto, livelli di gravità, riferimenti `file:riga`). Mancano invece del tutto i casi d'uso, la tracciabilità per identificatori e un controllo ripetibile: è esattamente il limite indicato dal referente il 2026-11-13.]

// ============================================================

= OpenSpec come modello per SpecCheck <cap-modello>

== Che cosa riprendere
Dall'analisi emergono alcuni schemi che si adattano bene ai requisiti di SpecCheck.

+ *Skill sottili, eseguibile robusto.* Le skill di OpenSpec sono procedure che chiamano una CLI con output JSON; la CLI fa parsing, validazione, conteggi e scritture strutturate. È la divisione che il capitolato chiede per SpecCheck: plugin o applicativo esterno per le parti deterministiche, skill e comandi per orchestrare e per le valutazioni che richiedono il modello.
+ *Contratti JSON tra skill ed eseguibile.* Ogni passo della skill legge un JSON con campi stabili (`status`, `requires`, `resolvedOutputPath`, `progress`…). Per SpecCheck significa definire presto lo schema JSON degli esiti, che servirà sia alle skill sia alla dashboard sia ai test automatici.
+ *Una skill d'ingresso e skill specializzate.* Una skill `speccheck` che instrada verso `speccheck-uc-req`, `speccheck-req-code`, `speccheck-dashboard`, con riferimenti caricati solo se servono, tiene basso il consumo di contesto: importante con i modelli piccoli forniti da Zucchetti.
+ *Guardrail espliciti.* «Verifica, non realizza» va scritto nelle skill come confine (nessuna modifica al progetto verificato) e rafforzato con i permessi di un agente dedicato.
+ *Esiti graduati e onesti.* La distinzione CRITICAL / WARNING / SUGGESTION e quella tra _non applicabile_ e _non verificato_ si prestano bene alla dashboard (UC8) e alla gestione delle valutazioni incerte del modello.
+ *Installazione in un passo.* `openspec init --tools opencode` copia le skill nella cartella condivisa e scrive la configurazione: lo stesso schema vale per lo script di installazione di SpecCheck (UC1, RF-01), che dovrà copiare skill, comandi e plugin nelle cartelle di OpenCode.

== Che cosa aggiungere
Le lacune di OpenSpec coincidono con il valore che SpecCheck deve portare:

- *i casi d'uso non esistono* nel modello di OpenSpec: non c'è un artefatto per i casi d'uso né un collegamento tra un caso d'uso e i requisiti che lo coprono;
- *la tracciabilità è per nome*, non per identificatore: i requisiti hanno un titolo libero e la verifica sul codice cerca parole chiave;
- *la verifica sul codice è solo del modello*, quindi non ripetibile;
- *non c'è un legame tra modifiche e commit*: niente controlla che i file toccati siano quelli previsti dalla modifica.

== Due possibilità di integrazione da valutare
Senza anticipare decisioni di progettazione, l'analisi suggerisce due possibilità da discutere nel gruppo e con il proponente.

*Usare il formato di OpenSpec come ingresso per le specifiche.* Il capitolato chiede specifiche «preferibilmente in markdown», e OpenSpec ne dà un formato con requisiti e scenari già analizzabili da `openspec show --json`. Se il progetto di riferimento usasse OpenSpec, SpecCheck potrebbe appoggiarsi a questo parsing invece di scriverne uno proprio, restando comunque in grado di leggere altri formati Markdown.

*Uno schema OpenSpec con i casi d'uso.* Con `openspec schema fork` si può definire uno schema che aggiunge un artefatto per i casi d'uso (per esempio con diagramma Mermaid), richiesto prima delle specifiche. Sarebbe un modo per realizzare quanto chiesto da Zucchetti (richiamare i casi d'uso nelle proposte), ma va tenuto distinto dal prodotto: SpecCheck verifica progetti esterni e non deve imporre loro il proprio flusso.

@tab-mappa riassume una possibile corrispondenza tra le componenti di SpecCheck, i meccanismi di OpenCode e gli equivalenti in OpenSpec.

#figure(
  tabella(
    (3.6cm, 1fr, 1fr),
    ("Componente SpecCheck", "Meccanismo OpenCode", "Equivalente in OpenSpec"),
    (
      [Installazione (UC1)], [Script che copia in `.opencode/` e `.agents/skills/`], [`openspec init --tools opencode`],
      [Avvio delle verifiche (UC5, UC7)], [Comandi `/speccheck-…`], [Invocazione `/openspec-verify-change`],
      [Orchestrazione], [Skill d'ingresso e skill specializzate], [Skill `openspec` e skill di workflow],
      [Lettura e confronto deterministici], [Tool registrati dal plugin, o eseguibile esterno], [CLI `openspec … --json`],
      [Valutazioni del modello], [Passi delle skill, eventualmente un subagent], [Passi di `verify` su codice e scenari],
      [Dashboard testuale (UC8)], [Output del plugin o dell'eseguibile nel terminale], [`openspec view`, rapporto di `verify`],
      [Vincolo «solo verifica»], [Agente con `edit` negato; guardrail nelle skill], [Guardrail di `verify` ed `explore`],
    ),
  ),
  caption: [Possibile corrispondenza tra SpecCheck, OpenCode e OpenSpec],
) <tab-mappa>

// ============================================================

= Rischi e punti aperti <cap-aperti>

== Rischi
#figure(
  tabella(
    (4.2cm, 1fr),
    ("Rischio", "Mitigazione possibile"),
    (
      [API di OpenCode in evoluzione rapida (V2 recente, plugin GUI sperimentali)], [Fissare la versione di riferimento; tenere la logica in un eseguibile esterno e il plugin sottile; test automatici che falliscano a ogni cambio di versione],
      [Materiale di studio riferito alla V1 o a OpenSpec 1.x], [Controllare sempre la versione delle fonti; aggiornare il Glossario],
      [Confusione tra pacchetti e versioni (`opencode-ai` è la V1; mise precedente alla 2026.10.9 installa la V1)], [Indicare nel manuale d'uso il comando di installazione esatto],
      [Skill in `.agents/skills/` condivise con altri strumenti e sostituite da `openspec update`], [Prefisso `speccheck-` per gli identificatori, mai modificare skill di terzi],
      [Link simbolici su Windows (usati da OpenSpec)], [Script PowerShell che copia i file invece di collegarli, come fa già OpenSpec nelle installazioni di progetto su Windows; altrimenti servono `core.symlinks` attivo in git e la Developer Mode],
      [Telemetria di OpenSpec attiva di default], [Disattivarla con `OPENSPEC_TELEMETRY=0` nei test e nella documentazione],
    ),
  ),
  caption: [Rischi tecnici individuati],
) <tab-rischi>

== Domande per il secondo incontro con Zucchetti
+ *Versione di riferimento* (Q8): va bene fissare OpenCode 2.4.x e, se usato, OpenSpec 2.2.x? Il flusso mostrato il 2026-11-13 era OpenSpec 1.x.
+ *Formato delle specifiche*: le specifiche nel formato di OpenSpec (requisiti con SHALL/MUST e scenari WHEN/THEN) sono un ingresso accettabile o preferito per l'MVP?
+ *Dashboard grafica*: un plugin per l'app desktop, ancora sperimentale, è accettabile, o è preferibile una pagina HTML?
+ *Modelli*: Gemma e Qwen saranno esposti con un'API compatibile OpenAI, configurabile come provider personalizzato in OpenCode?
+ *Plugin o eseguibile*: per la componente deterministica, è indifferente un plugin TypeScript o un eseguibile in un altro linguaggio chiamato dal plugin?

// ============================================================

#heading(numbering: none)[Appendice A – Comandi delle prove] <app-prove>

Le prove sono state eseguite su Linux con Node.js 22, in un progetto vuoto inizializzato con git.

```sh
npm install -g @opencode/cli@2.4.2 @fission-ai/openspec@2.2.0
export OPENSPEC_TELEMETRY=0

# Inizializzazione di OpenSpec per OpenCode, artefatti in italiano
openspec init --tools opencode --scope project --language Italian .
#   -> 7 skill in .agents/skills/, openspec/config.yaml (schema spec-driven)

# Profilo con tutti i workflow
openspec config set profile custom
openspec config set workflows '["propose","explore","new","continue","ff","update",
                               "apply","verify","sync","archive","bulk-archive","onboard"]'
openspec update .            # -> 13 skill

# Parte deterministica
openspec new change add-login
openspec validate add-login --json
openspec show add-login --json
openspec instructions apply --change add-login --json
openspec archive add-login --yes
openspec schema fork spec-driven speccheck-demo

# OpenCode: agenti e componenti caricati
opencode debug agents --standalone
opencode serve --port 4199 --hostname 127.0.0.1
#   GET /api/skill, /api/command, /api/plugin, /api/agent con
#   location[directory]=<progetto>: 13 skill openspec-*, comando /traccia,
#   plugin speccheck-demo attivo
```
