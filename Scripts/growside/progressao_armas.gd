extends RefCounted
class_name ProgressaoDeArmas

const COMPACTA := "Pistola Compacta"
const PISTOLA := "Pistola"
const FUZIL := "Fuzil de Facção"
const ARMA_DE_RUA := COMPACTA
const ITEM_DE_RUA := "pistola_pequena"

const CATALOGO := {
    "Pistola Compacta": {
        "nivel": 1,
        "preco": 0,
        "dano": 8.0,
        "alcance": 0.35,
        "municao": 12,
        "recarga": 1.8,
        "auto": false,
        "faccao": false,
        "modelo": "Beretta",
    },
    "Pistola": {
        "nivel": 2,
        "preco": 250,
        "dano": 14.0,
        "alcance": 0.5,
        "municao": 15,
        "recarga": 2.2,
        "auto": false,
        "faccao": false,
        "modelo": "Five-Seven",
    },
    "Fuzil de Facção": {
        "nivel": 3,
        "preco": 900,
        "dano": 24.0,
        "alcance": 1.0,
        "municao": 30,
        "recarga": 3.0,
        "auto": true,
        "faccao": true,
    },
}

static func pistola_liberada() -> bool:
    return HierarquiaDeChefaos.respeito >= 1 or Bicos.nivel >= 1

static func faccao_ativa() -> bool:
    return not HierarquiaDeChefaos.alianca.is_empty()

static func desbloqueada(nome_arma: String, compradas: Array = []) -> bool:
    match nome_arma:
        COMPACTA:
            return true
        PISTOLA:
            return pistola_liberada()
        FUZIL:
            return faccao_ativa() and PISTOLA in compradas
        _:
            return false

static func motivo_bloqueio(nome_arma: String, compradas: Array = []) -> String:
    match nome_arma:
        PISTOLA:
            if not pistola_liberada():
                return "faça um bico ou missão para ganhar respeito"
        FUZIL:
            if not PISTOLA in compradas:
                return "compre a pistola primeiro"
            if not faccao_ativa():
                return "entre para uma facção"
        _:
            return "arma não disponível"
    return ""

static func rua_permite(nome_arma: String) -> bool:
    return ArsenalDaCidade.rua_permite(nome_arma)

static func nome_exibicao(nome_arma: String) -> String:
    var informacoes := dados(nome_arma)
    if informacoes.has("modelo"):
        return "%s (%s)" % [nome_arma, str(informacoes["modelo"])]
    return nome_arma

static func dados(nome_arma: String) -> Dictionary:
    if not CATALOGO.has(nome_arma):
        return {}
    return CATALOGO[nome_arma]
