"""Transforme de vrais journaux CloudTrail en événements de test pour Wazuh.

python3 tests/extraire.py StopLogging > tests/evenements/100101.jsonl
Second argument facultatif : ne garder que les événements qui contiennent ce mot.
Par défaut, on garde ceux de Stratus. Mets "" pour tout garder.
"""
import gzip
import json
import pathlib
import re
import sys

JOURNAUX = pathlib.Path.home() / "logs-cloudtrail"
action = sys.argv[1]
mot = sys.argv[2] if len(sys.argv) > 2 else "stratus-red-team"


def comme_wazuh(v):
    """Même nettoyage que Wazuh : valeurs vides retirées, listes dépliées."""
    if isinstance(v, dict):
        return {k: comme_wazuh(x) for k, x in v.items() if x is not None}
    return v[0] if isinstance(v, list) and len(v) == 1 else v


def anonymiser(texte, compte):
    texte = texte.replace(compte, "111122223333")
    texte = re.sub(r"\bA(KIA|SIA|IDA|ROA)[A-Z0-9]{12,}", r"A\1EXEMPLE", texte)
    return re.sub(r'("sourceIPAddress": )"[\d.a-f:]+"', r'\1"203.0.113.10"', texte)


evenements = []
for fichier in JOURNAUX.rglob("*.json.gz"):
    with gzip.open(fichier, "rt") as f:
        for e in json.load(f).get("Records", []):
            if e["eventName"] == action and mot in json.dumps(e):
                evenements.append(e)

for e in sorted(evenements, key=lambda e: e["eventTime"]):
    m = {"integration": "aws", "aws": comme_wazuh({**e, "source": "cloudtrail"})}
    print(anonymiser(json.dumps(m), e["recipientAccountId"]))

print(f"{len(evenements)} événement(s) {action}", file=sys.stderr)
