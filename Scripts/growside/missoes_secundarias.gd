extends RefCounted
class_name MissoesSecundariasDaSerra

const MISSOES := [
    {
        "id": "plantas",
        "titulo": "Plantas raras",
        "descricao": "Catalogar as plantas raras do alto da serra.",
        "recompensa": 60,
        "calor": 2.0,
    },
    {
        "id": "sementes",
        "titulo": "Sementes selváticas",
        "descricao": "Coletar sementes para o viveiro das árvores nativas.",
        "recompensa": 80,
        "calor": 3.0,
    },
    {
        "id": "limpeza",
        "titulo": "Limpeza da serra",
        "descricao": "Recolher o lixo acumulado no caminho do mirante.",
        "recompensa": 100,
        "calor": 4.0,
    },
]

static var concluidas := {}

static func proxima() -> Dictionary:
    for missao in MISSOES:
        if not bool(concluidas.get(str(missao["id"]), false)):
            return missao
    return {}

static func concluir_proxima() -> int:
    var missao := proxima()
    if missao.is_empty():
        return 0
    var id := str(missao["id"])
    var recompensa := int(missao["recompensa"])
    Grana.adicionar(recompensa)
    Calor.adicionar(float(missao["calor"]))
    concluidas[id] = true
    DesafiosDiarios.registrar_acao("serra")
    return recompensa

static func total() -> int:
    var total := 0
    for missao in MISSOES:
        if bool(concluidas.get(str(missao["id"]), false)):
            total += 1
    return total

static func rotulo() -> String:
    var missao := proxima()
    if missao.is_empty():
        return "MISSÕES SECUNDÁRIAS | todas concluídas"
    return "MISSÕES SECUNDÁRIAS | %d/%d\n%s\n%s\nRecompensa: R$ %d" % [
        total(),
        MISSOES.size(),
        missao["titulo"],
        missao["descricao"],
        int(missao["recompensa"]),
    ]
