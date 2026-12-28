#!/usr/bin/env python3
"""Scrive #super[G] nei sorgenti Typst dopo i termini del Glossario.

Uso: python3 scripts/marca-termini-glossario.py file1.typ file2.typ ...
Rieseguirlo è sicuro: le G esistenti vengono tolte e ricalcolate.
"""
import re
import sys
from itertools import product
from pathlib import Path

GLOSSARIO = Path("common/glossario/glossario.typ")
CARTELLE = {"common", "candidatura", "rtb"}
CARTELLE_ESCLUSE = {"glossario", "diari-di-bordo"}

# I plurali sono ricavati dalle desinenze, con le regole seguenti.
DESINENZE = [
    ("cia", ["ce", "cie"]), ("gia", ["ge", "gie"]), ("co", ["chi", "ci"]),
    ("go", ["ghi", "gi"]), ("ca", ["che"]), ("ga", ["ghe"]), ("io", ["i", "ii"]),
    ("o", ["i"]), ("a", ["e", "i"]), ("e", ["i"]),
]
# Servono per i termini composti
PREPOSIZIONI = {"a", "di", "del", "dei", "dello", "della", "delle", "degli",
                "da", "in", "per", "tra", "e", "–"}

# Si marca il testo dentro [...] solo per queste funzioni. Tutte le altre non vengono esaminate.
CONTENITORI = {"emph", "strong", "block", "box", "text", "quote", "list", "enum",
               "footnote", "par", "align", "pad",
               # dai template del gruppo
               "todo", "decisioni", "azioni"}

MARCA = re.compile(r"#super\[G\](?:;(?=[(\[;]|\.[^\W\d]))?")
IDENT = re.compile(r"[^\W\d][\w-]*(?:\.[^\W\d][\w-]*)*")


def plurale_parola(parola: str) -> list[str]:
    if len(parola) < 3 or parola.isupper():
        return [parola]
    for fine, nuove in DESINENZE:
        if parola.endswith(fine):
            return [parola[: -len(fine)] + nuova for nuova in nuove]
    return [parola]

def plurali(termine: str) -> set[str]:
    parole = termine.split()
    limite = next((i for i, p in enumerate(parole)
                   if i and (p.lower() in PREPOSIZIONI or p.lower().startswith(("d'", "d’")))),
                  len(parole))
    flesse = product(*(plurale_parola(p) for p in parole[:limite]))
    forme = {" ".join([*testa, *parole[limite:]]) for testa in flesse}
    forme.add(termine + "s")  # termini inglesi: Skills, Pull requests
    return forme - {termine}


def schema() -> re.Pattern:
    testo = GLOSSARIO.read_text(encoding="utf-8")
    # solo le voci a inizio riga, quelle commentate sono ignorate
    voci = re.findall(r'^\s*voce\(\s*"([^"]+)"(?:,\s*sigla:\s*"([^"]*)")?', testo, re.M)
    if not voci:
        sys.exit(f"Nessuna voce trovata in {GLOSSARIO}")
    forme = []
    for termine, sigla in voci:
        forme += [(f, False) for f in [termine, *sorted(plurali(termine))]]
        if sigla:
            forme.append((sigla, " " not in sigla))  # Per le sigle le maiuscole devono essere esatte: PR, UC 
    alternative = []
    for forma, esatta in sorted(forme, key=lambda f: -len(f[0])):
        r = re.escape(forma).replace("'", "['’]").replace("\\['’]", "['’]").replace("\\ ", r"\s+")
        alternative.append(r if esatta else f"(?i:{r})")
    return re.compile(r"(?<![^\W_])(?:" + "|".join(alternative) + r")(?![^\W_])")


class Analisi:
    """Scorre il sorgente e segna quali caratteri sono testo da marcare."""

    def __init__(self, s: str):
        self.s = s
        self.ok = [False] * len(s)

    def salta_commento(self, i):
        if self.s.startswith("//", i):
            j = self.s.find("\n", i)
            return len(self.s) if j < 0 else j
        if self.s.startswith("/*", i):
            j = self.s.find("*/", i + 2)
            return len(self.s) if j < 0 else j + 2
        return i

    def salta_raw(self, i):
        apice = re.compile(r"`+").match(self.s, i).group()
        if len(apice) == 2:
            return i + 2
        j = self.s.find(apice, i + len(apice))
        return len(self.s) if j < 0 else j + len(apice)

    def salta_stringa(self, i):
        m = re.compile(r'"(?:\\.|[^"\\])*"').match(self.s, i)
        return m.end() if m else i + 1

    def markup(self, i, attivo, chiusura=None):
        s, inizio_riga, profondita = self.s, True, 0
        while i < len(s):
            c = s[i]
            j = self.salta_commento(i)
            if s.startswith(("http://", "https://"), i):
                j = i + re.compile(r"[^\s\]]*").match(s, i).end() - i
            if j != i:
                i = j
                continue
            if inizio_riga and re.compile(r"=+[ \t]").match(s, i):  # titolo
                while i < len(s) and s[i] != "\n":
                    if s[i] == "]" and chiusura:
                        break
                    i = self.codice_dopo_cancelletto(i, False) if s[i] == "#" else i + 1
                inizio_riga = False
                continue
            if c == "\\":
                i += 2
            elif c == "`":
                i = self.salta_raw(i)
            elif c == "$":
                m = re.compile(r"\$(?:\\.|[^$\\])*\$").match(s, i)
                i = m.end() if m else i + 1
            elif c == "#":
                i = self.codice_dopo_cancelletto(i, attivo)
            elif c in "<@" and (m := re.compile(r"<[\w:.-]+>|@[\w:.-]*\w").match(s, i)):
                i = m.end()
            else:
                if chiusura and c == "]":
                    if profondita == 0:
                        return i + 1
                    profondita -= 1
                elif c == "[":
                    profondita += 1
                self.ok[i] = attivo
                if c == "\n":
                    inizio_riga = True
                elif not c.isspace() and c != "[":
                    inizio_riga = False
                i += 1
                continue
            inizio_riga = False
        return i

    def gruppo(self, i, attivo):
        """Argomenti (...) o blocco {...}: codice, con eventuali [contenuti]."""
        s, pila = self.s, []
        while i < len(s):
            c = s[i]
            j = self.salta_commento(i)
            if j != i:
                i = j
            elif c == '"':
                i = self.salta_stringa(i)
            elif c == "`":
                i = self.salta_raw(i)
            elif c == "[":
                i = self.markup(i + 1, attivo, "]")
            else:
                if c in "({":
                    pila.append(c)
                elif c in ")}":
                    pila.pop()
                    if not pila:
                        return i + 1
                i += 1
        return i

    def codice_dopo_cancelletto(self, i, attivo):
        s = self.s
        i += 1
        if i >= len(s):
            return i
        if s[i] == "[":
            return self.markup(i + 1, attivo, "]")
        if s[i] in "({":
            return self.gruppo(i, False)
        if s[i] == '"':
            return self.salta_stringa(i)
        m = IDENT.match(s, i)
        if not m:
            return i
        nome, i = m.group(), m.end()
        if nome in {"let", "set", "show", "import", "include", "if", "for", "while", "context", "return"}:
            # istruzione: si salta fino a fine riga, blocchi compresi
            while i < len(s) and s[i] not in "\n;":
                if s[i] in "({":
                    i = self.gruppo(i, False)
                elif s[i] == "[":
                    i = self.markup(i + 1, False, "]")
                elif s[i] == '"':
                    i = self.salta_stringa(i)
                elif (j := self.salta_commento(i)) != i:
                    i = j
                else:
                    i += 1
            return i
        dentro = attivo and nome in CONTENITORI
        while i < len(s):
            if s[i] == "(":
                i = self.gruppo(i, dentro)
            elif s[i] == "[":
                i = self.markup(i + 1, dentro, "]")
            elif s[i] == "." and (m := IDENT.match(s, i + 1)):
                i = m.end()
            else:
                break
        return i


def marca(sorgente: str, termini: re.Pattern) -> str:
    s = MARCA.sub("", sorgente)
    analisi = Analisi(s)
    analisi.markup(0, True)
    visibile = "".join(c if ok else "\0" for c, ok in zip(s, analisi.ok))
    pezzi, ultimo = [], 0
    for m in termini.finditer(visibile):
        fine = m.end()
        punto_e_virgola = ";" if re.compile(r"[(\[;]|\.[^\W\d]").match(s, fine) else ""
        pezzi += [s[ultimo:fine], "#super[G]", punto_e_virgola]
        ultimo = fine
    return "".join(pezzi) + s[ultimo:]


def main():
    termini = schema()
    for nome in sys.argv[1:]:
        file = Path(nome)
        if file.suffix != ".typ" or file.parts[0] not in CARTELLE or CARTELLE_ESCLUSE & set(file.parts):
            continue
        vecchio = file.read_bytes().decode("utf-8")
        nuovo = marca(vecchio, termini)
        if nuovo != vecchio:
            file.write_bytes(nuovo.encode("utf-8"))
            print(f"Marcato: {file}")


if __name__ == "__main__":
    main()
