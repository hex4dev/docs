import json
import re
import sys

login, path_json, path_elenco = sys.argv[1], sys.argv[2], sys.argv[3]


def trova_nome(login):
    with open(path_json, encoding="utf-8") as f:
        membri = json.load(f)
    for m in membri:
        if m["github"].lower() == login.lower():
            return m["name"]
    return None


nome = trova_nome(login)
if not nome:
    print(f"ERRORE: {login} non è in team-members.json")
    sys.exit(1)


def e_verbale(path, testo):
    # deve stare in una cartella verbali, essere un .typ e importare il template
    in_cartella = re.search(r"(^|/)verbali/", path) is not None
    importa_template = re.search(r'#import\s+"[^"]*templates/verbale-[^"]*\.typ"', testo)
    return path.endswith(".typ") and in_cartella and importa_template is not None


# campo approvazione: il valore può mancare, stare sulla stessa riga o su quella dopo
CAMPO = re.compile(
    r'^([ \t]*)approvazione[ \t]*:[ \t]*(?:\r?\n[ \t]*(?=["(]|none\b))?'
    r'("(?:\\.|[^"\\\r\n])*"|none\b|\([^()]*\)|[-–—]+)?[ \t]*,?',
    re.M,
)
# valori che contano come "non compilato": "", " ", "-", none, (), ("",) ...
VUOTO = re.compile(r'(?:none|[\s"(),\-–—])*')


def approva(testo, nome):
    """Restituisce (nuovo testo, None) oppure (None, motivo per cui non modifica)."""
    eol = "\r\n" if "\r\n" in testo else "\n"
    # cerco solo nell'intestazione, cioè fino alla parentesi che chiude .with(
    fine = re.search(r"^\)", testo, re.M)
    testata = testo[: fine.start()] if fine else testo

    campo = CAMPO.search(testata)
    if campo:
        if not VUOTO.fullmatch(campo.group(2) or ""):
            return None, "c'è già l'approvazione"
        resto = testo[campo.end():].split("\n", 1)[0].strip()
        if resto and not resto.startswith(("//", ")")):
            return None, "valore di approvazione non riconosciuto, controllare a mano"
        riga = f'{campo.group(1)}approvazione: "{nome}",'
        return testo[: campo.start()] + riga + testo[campo.end():], None

    # campo assente: lo metto prima di verbalizzante, con la stessa indentazione
    v = re.search(r"^([ \t]*)verbalizzante[ \t]*:", testata, re.M)
    if not v:
        return None, "manca il campo verbalizzante"
    riga = f'{v.group(1)}approvazione: "{nome}",{eol}'
    return testo[: v.start()] + riga + testo[v.start():], None


for path in open(path_elenco, encoding="utf-8").read().splitlines():
    # newline="" conserva i fine riga originali (CRLF o LF)
    with open(path, encoding="utf-8", newline="") as f:
        testo = f.read()
    if not e_verbale(path, testo):
        continue

    nuovo, motivo = approva(testo, nome)
    if motivo:
        print(f"{path}: {motivo}")
        continue

    with open(path, "w", encoding="utf-8", newline="") as f:
        f.write(nuovo)
    print(f"{path}: aggiunta approvazione di {nome}")
