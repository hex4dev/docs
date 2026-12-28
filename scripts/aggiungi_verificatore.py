import json
import re
import sys

# valore: stringa, none, tupla o trattino, sulla stessa riga o su quella dopo
CAMPO = re.compile(
    r'^([ \t]*)verificatore[ \t]*:[ \t]*(?:\r?\n[ \t]*(?=["(]|none\b))?'
    r'("(?:\\.|[^"\\\r\n])*"|none\b|\([^()]*\)|[-–—]+)?[ \t]*,?',
    re.M,
)
# valori che contano come "non compilato": "", " ", "-", none, () ...
VUOTO = re.compile(r'(?:none|[\s"(),\-–—])*')


def campo_testo(testata, chiave):
    """Testo del valore di un campo (stringa o tupla), "" se assente."""
    m = re.search(
        rf'^[ \t]*{chiave}[ \t]*:\s*("(?:\\.|[^"\\])*"|\((?:"(?:\\.|[^"\\])*"|[^()"])*\))',
        testata, re.M)
    return m.group(1) if m else ""


def verifica(testo, nome):
    """Restituisce (nuovo testo, None) oppure (None, motivo per cui non modifica)."""
    eol = "\r\n" if "\r\n" in testo else "\n"
    #L'intestazione parte da #show
    show = re.search(r"^#show:", testo, re.M)
    if not show:
        return None, "manca la riga #show:"
    inizio = show.start()
    chiusura = re.compile(r"^\)", re.M).search(testo, inizio)
    fine = chiusura.start() if chiusura else len(testo)
    testata = testo[inizio:fine]

    campo = CAMPO.search(testo, inizio, fine)
    if campo:
        if not VUOTO.fullmatch(campo.group(2) or ""):
            return None, "c'è già il verificatore"
        resto = testo[campo.end():].split("\n", 1)[0].strip()
        if resto and not resto.startswith(("//", ")")):
            return None, "valore di verificatore non riconosciuto, controllare a mano"

    minuscolo = nome.casefold()
    if minuscolo in campo_testo(testata, "verbalizzante").casefold():
        return None, "il verbalizzante non può verificare il proprio verbale"
    # Chi verifica un verbale deve aver partecipato alla riunione
    presenti = campo_testo(testata, "presenti") + campo_testo(testata, "presenti-interni")
    if re.search(r'"[^"]*\w', presenti) and minuscolo not in presenti.casefold():
        return None, f"{nome} non risulta tra i presenti"

    if campo:
        riga = f'{campo.group(1)}verificatore: "{nome}",'
        return testo[: campo.start()] + riga + testo[campo.end():], None
    v = re.compile(r"^([ \t]*)verbalizzante[ \t]*:", re.M).search(testo, inizio, fine)
    if not v:
        return None, "manca il campo verbalizzante"
    riga = f'{v.group(1)}verificatore: "{nome}",{eol}'
    return testo[: v.start()] + riga + testo[v.start():], None


def main():
    login, path_json, path_elenco = sys.argv[1:4]
    with open(path_json, encoding="utf-8") as f:
        nome = next((m["name"].strip() for m in json.load(f)
                     if m["github"].lower() == login.lower()), None)
    if not nome:
        sys.exit(f"ERRORE: {login} non è in team-members.json")

    with open(path_elenco, encoding="utf-8") as f:
        percorsi = f.read().splitlines()
    for path in percorsi:
        with open(path, encoding="utf-8", newline="") as f:
            testo = f.read()
        template = re.search(r'#import\s+"/?(templates/verbale-[^"]*\.typ)"', testo)
        if not re.search(r"(^|/)verbali/", path) or not template:
            continue
        #Se non c'è il campo verificatore nel template da errore
        with open(template.group(1), encoding="utf-8") as f:
            if "verificatore: none" not in f.read():
                sys.exit("ERRORE: aggiorna il branch con main, il template non ha il campo verificatore")

        nuovo, motivo = verifica(testo, nome)
        if motivo:
            print(f"{path}: {motivo}")
            continue
        with open(path, "w", encoding="utf-8", newline="") as f:
            f.write(nuovo)
        print(f"{path}: aggiunto verificatore {nome}")


if __name__ == "__main__":
    main()
