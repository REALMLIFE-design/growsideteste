"""Roda a suite de contratos em blocos de classes.

A suite inteira (16.784 testes) estoura o tempo/memoria do sandbox quando
rodada de uma vez com `python3 tests/test_growside_contracts.py`.
Este script roda em lotes de 150 classes, com um processo Python por lote.

Uso:
    python3 tools/run_test_chunks.py            # tudo
    python3 tools/run_test_chunks.py 450 1400   # um intervalo de classes
"""

import json
import os
import subprocess
import sys
import tempfile

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BLOCO = 150


def nomes_das_classes():
    sys.path.insert(0, RAIZ)
    import unittest
    modulo = __import__("tests.test_growside_contracts", fromlist=["x"])
    return sorted(
        nome for nome in dir(modulo)
        if isinstance(getattr(modulo, nome), type)
        and issubclass(getattr(modulo, nome), unittest.TestCase)
        and getattr(modulo, nome) is not unittest.TestCase
    )


def roda_lote(lote):
    codigo = """
import json, sys, unittest
sys.path.insert(0, %r)
modulo = __import__("tests.test_growside_contracts", fromlist=["x"])
suite = unittest.TestSuite()
for nome in %r:
    suite.addTests(unittest.TestLoader().loadTestsFromTestCase(getattr(modulo, nome)))
class R(unittest.TestResult):
    def __init__(self):
        super().__init__()
        self.falhas = []
    def addFailure(self, t, e): self.falhas.append(("FAIL", str(t), str(e[1]).splitlines()[0][:280]))
    def addError(self, t, e): self.falhas.append(("ERROR", str(t), str(e[1]).splitlines()[0][:280]))
    def addSkip(self, t, r): self.falhas.append(("SKIP", str(t), str(r)[:120]))
r = R()
suite.run(r)
print("RESULTADO", json.dumps({"rodados": r.testsRun, "falhas": r.falhas}))
""" % (RAIZ, lote)
    proc = subprocess.run([sys.executable, "-c", codigo], capture_output=True, text=True, timeout=280)
    for linha in proc.stdout.splitlines():
        if linha.startswith("RESULTADO "):
            return json.loads(linha[len("RESULTADO "):])
    return {"rodados": 0, "falhas": [["CRASH", lote[0], proc.stderr[-200:]]]}


def main():
    nomes = nomes_das_classes()
    inicio = int(sys.argv[1]) if len(sys.argv) > 1 else 0
    fim = int(sys.argv[2]) if len(sys.argv) > 2 else len(nomes)
    saida = os.path.join(tempfile.gettempdir(), "growside_test_map.json")
    ocorrencias = []
    total = 0
    for i in range(inicio, min(fim, len(nomes)), BLOCO):
        lote = nomes[i:i + BLOCO]
        res = roda_lote(lote)
        total += res["rodados"]
        for tipo, teste, motivo in res["falhas"]:
            ocorrencias.append({"tipo": tipo, "teste": teste, "motivo": motivo})
        json.dump(ocorrencias, open(saida, "w"), ensure_ascii=False, indent=1)
        print("lote", i, "rodados", res["rodados"], "ocorrencias", len(res["falhas"]), flush=True)
    falhas = [o for o in ocorrencias if o["tipo"] != "SKIP"]
    print("TOTAL rodados", total, "falhas", len(falhas), "skips", len(ocorrencias) - len(falhas))
    for o in falhas:
        print(o["tipo"], o["teste"], "::", o["motivo"][:160])
    if inicio == 0 and fim >= len(nomes):
        sys.exit(1 if falhas else 0)


if __name__ == "__main__":
    main()
