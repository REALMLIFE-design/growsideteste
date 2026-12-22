extends RefCounted
class_name ArsenalDaCidade

const PISTOLAS := ["Five-Seven", "HK", "Beretta", "Magnum"]
const SMGS := ["TEC-9", "SMG de Fábrica"]
const FUZIS := ["Fuzil de Facção", "Fuzil de Fábrica", "Fuzil de Alto Calibre"]
const FESTIN := "Festin"
const LANCADOR_FUMACA := "Lançador de Granada de Fumaça"
const ESCUDO := "Escudo Policial"
const ARMAS_BRANCAS := ["Taco de beisebol", "Taco de sinuca", "Taco de golfe", "Cassetete"]
const PROIBIDAS_CONTATO := ["Soco-inglês", "Arma cortante"]
const CORTANTES := ["Arma cortante", "Faca", "Navalha", "Machete"]
const PISTA_SEM_PRODUTO := ["Five-Seven", "HK", "Beretta", "TEC-9"]
const ACOES_SMGS := ["acougue", "usina_eletrica"]
const ACOES_POLICIA := ["invasao", "pacificacao", "evento"]
const ACOES_PROIBIDAS := ["compra", "venda", "territorio_drogas"]
const PATENTES := {
    "PMC": {"Recruta": 0, "Soldado": 1, "Sargento": 2, "Tenente": 3},
    "NPD": {"Recruta": 0, "Sgt I": 1, "Sgt II": 2, "Tenente": 3},
}
const LIMITES_FUMACA := {"acougue": 2, "usina_eletrica": 3}
const MODELOS := {
    "Pistola Compacta": "Beretta",
    "Pistola": "Five-Seven",
    "Pump Shotgun": "Festin",
    "fuzil de ficção": "Fuzil de Facção",
}

static func canonicalizar(arma: String) -> String:
    return str(MODELOS.get(arma, arma))

static func catalogo() -> Dictionary:
    return {
        "pistolas": PISTOLAS.duplicate(),
        "submetralhadoras": SMGS.duplicate(),
        "espingardas": [FESTIN],
        "equipamentos": [LANCADOR_FUMACA, ESCUDO],
        "armas_brancas": ARMAS_BRANCAS.duplicate(),
        "attachments": ["TAT"],
    }

static func _nivel_patente(orgao: String, patente: String) -> int:
    if not PATENTES.has(orgao):
        return -1
    return int(PATENTES[orgao].get(patente, -1))

static func patente_suficiente(orgao: String, patente: String, minimo: int) -> bool:
    return _nivel_patente(orgao, patente) >= minimo

static func pista_permite(arma: String, produto: bool, acao: String = "") -> bool:
    var nome := canonicalizar(arma)
    if not produto:
        return nome in PISTA_SEM_PRODUTO
    if nome in SMGS:
        return acao in ACOES_SMGS
    return nome in PISTOLAS or nome in FUZIS

static func rua_permite(arma: String) -> bool:
    return canonicalizar(arma) == "Beretta"

static func smg_permitida(arma: String, acao: String) -> bool:
    return canonicalizar(arma) in SMGS and acao in ACOES_SMGS

static func faccao_permite(arma: String, produto: bool, orgao: String = "", patente: String = "") -> bool:
    var nome := canonicalizar(arma)
    if nome in FUZIS:
        return produto or patente_suficiente(orgao, patente, 1)
    return nome in PISTOLAS or nome in SMGS

static func festin_permitida(orgao: String, patente: String, acao: String) -> bool:
    if not acao in ACOES_POLICIA:
        return false
    return patente_suficiente(orgao, patente, 2)

static func escudo_permitido(funcao: String) -> bool:
    return funcao in ["Tática", "SWAT"]

static func fumaca_permitida(acao: String) -> bool:
    return acao in ACOES_POLICIA or acao in ACOES_SMGS

static func limite_fumaca(local: String) -> int:
    return clampi(int(LIMITES_FUMACA.get(local, 2)), 2, 3)

static func arma_branca_permitida(arma: String, acao: String) -> bool:
    var nome := canonicalizar(arma)
    if acao in ACOES_PROIBIDAS and (nome in PROIBIDAS_CONTATO or nome in CORTANTES):
        return false
    return nome in ARMAS_BRANCAS or nome in PROIBIDAS_CONTATO or nome in CORTANTES

static func pode_usar(contexto: Dictionary) -> bool:
    var nome := canonicalizar(str(contexto.get("arma", "")))
    var grupo := str(contexto.get("grupo", ""))
    var acao := str(contexto.get("acao", ""))
    var produto := bool(contexto.get("produto", false))
    if grupo == "pista" and not produto:
        return nome in PISTA_SEM_PRODUTO
    if nome in SMGS:
        return smg_permitida(nome, acao)
    match grupo:
        "pista":
            return pista_permite(nome, produto, acao)
        "rua":
            return rua_permite(nome)
        "faccao":
            return faccao_permite(nome, produto, str(contexto.get("orgao", "")), str(contexto.get("patente", "")))
        "policia":
            if nome == FESTIN:
                return festin_permitida(str(contexto.get("orgao", "")), str(contexto.get("patente", "")), acao)
            if nome == ESCUDO:
                return escudo_permitido(str(contexto.get("funcao", "")))
            if nome == LANCADOR_FUMACA:
                return fumaca_permitida(acao)
            return faccao_permite(nome, produto, str(contexto.get("orgao", "")), str(contexto.get("patente", "")))
        "branca":
            return arma_branca_permitida(nome, acao)
        _:
            return false

static func pode_acoplar(arma: String, accesorio: String, quantidade_tat: int) -> bool:
    var nome := canonicalizar(arma)
    var arma_de_fogo := nome in PISTOLAS or nome in SMGS or nome in FUZIS or nome == FESTIN or nome == LANCADOR_FUMACA
    return quantidade_tat > 0 and not accesorio.strip_edges().is_empty() and arma_de_fogo

static func acoplar_tat(inventario: Dictionary, modificacoes: Dictionary, arma: String, accesorio: String) -> bool:
    var quantidade := int(inventario.get("tat", 0))
    if not pode_acoplar(arma, accesorio, quantidade):
        return false
    inventario["tat"] = quantidade - 1
    modificacoes[canonicalizar(arma)] = accesorio
    return true
