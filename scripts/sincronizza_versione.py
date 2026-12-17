#!/usr/bin/env python3
"""Allinea `versione:` e `data:` di ogni documento all'ultima riga del suo registro.

Uso (dalla root del repository):
  python3 scripts/sincronizza_versione.py            # corregge tutti i .typ
  python3 scripts/sincronizza_versione.py --check    # non scrive, exit 1 se qualcosa non è allineato
  python3 scripts/sincronizza_versione.py file.typ   # solo i file indicati

"Ultima" = riga del registro con la versione più alta (non conta l'ordine delle righe).
Il formato della data resta quello già usato in `data:`.
Salta i file senza `registro:` (verbali, diario) e quelli con `data:` non letterale.
"""
import re
import subprocess
import sys
from pathlib import Path

ROW = re.compile(r'\(\s*"(\d+)\.(\d+)"\s*,\s*"(\d{4})([-/])(\d{2})\4(\d{2})"')
REGISTRO = re.compile(r"\bregistro\s*:\s*\(")
VERSIONE = re.compile(r'^(\s*versione\s*:\s*")[^"]*(")', re.M)
DATA = re.compile(r'^(\s*data\s*:\s*")(\d{4})([-/])(\d{2})\3(\d{2})(")', re.M)


def fine_blocco(testo, aperta):
    """Indice della parentesi che chiude quella in `aperta`, ignorando le stringhe."""
    profondita, in_stringa, i = 0, False, aperta
    while i < len(testo):
        c = testo[i]
        if in_stringa:
            if c == "\\":
                i += 1
            elif c == '"':
                in_stringa = False
        elif c == '"':
            in_stringa = True
        elif c == "(":
            profondita += 1
        elif c == ")":
            profondita -= 1
            if profondita == 0:
                return i
        i += 1
    return -1


def sincronizza(path, solo_controllo):
    testo = path.read_text(encoding="utf-8")
    m = REGISTRO.search(testo)
    if not m:
        return None
    fine = fine_blocco(testo, m.end() - 1)
    righe = ROW.findall(testo[m.end() - 1 : fine + 1])
    if not righe:
        return f"{path}: registro vuoto, salto"

    maggiore, minore, anno, _, mese, giorno = max(righe, key=lambda r: (int(r[0]), int(r[1])))
    versione = f"{maggiore}.{minore}"

    testa, resto = testo[: m.start()], testo[m.start():]
    d = DATA.search(testa)
    if not d:
        return f"{path}: `data:` non letterale o assente, salto"
    sep = d.group(3)
    data = f"{anno}{sep}{mese}{sep}{giorno}"

    nuova = VERSIONE.sub(lambda x: f"{x.group(1)}{versione}{x.group(2)}", testa, count=1)
    nuova = DATA.sub(lambda x: f"{x.group(1)}{data}{x.group(6)}", nuova, count=1)
    if nuova == testa:
        return f"{path}: ok ({versione}, {data})"
    if not solo_controllo:
        path.write_text(nuova + resto, encoding="utf-8", newline="")
    return f"{path}: {'NON allineato' if solo_controllo else 'aggiornato'} -> {versione}, {data}"


def main():
    args = sys.argv[1:]
    solo_controllo = "--check" in args
    files = [Path(a) for a in args if not a.startswith("--")]
    if not files:
        elenco = subprocess.check_output(["git", "ls-files", "*.typ"], text=True).split()
        files = [Path(p) for p in elenco if not p.startswith("templates/")]
    sbagliati = 0
    for f in files:
        esito = sincronizza(f, solo_controllo)
        if esito:
            print(esito)
            sbagliati += ("NON allineato" in esito)
    if solo_controllo and sbagliati:
        sys.exit(1)


if __name__ == "__main__":
    main()
