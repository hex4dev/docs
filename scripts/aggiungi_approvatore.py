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


for path in open(path_elenco).read().split():
    with open(path, encoding="utf-8") as f:
        testo = f.read()
    if not e_verbale(path, testo):
        continue

    righe = testo.split("\n")
    if any(re.match(r"\s*approvazione\s*:", r) for r in righe):
        print(f"{path}: c'è già l'approvazione")
        continue

    # la metto subito dopo verbalizzante, con la stessa indentazione
    for i, r in enumerate(righe):
        if re.match(r"\s*verbalizzante\s*:", r):
            indent = re.match(r"\s*", r).group()
            righe.insert(i + 1, f'{indent}approvazione: "{nome}",')
            break
    else:
        print(f"{path}: manca il campo verbalizzante")
        continue

    with open(path, "w", encoding="utf-8") as f:
        f.write("\n".join(righe))
    print(f"{path}: aggiunta approvazione di {nome}")
