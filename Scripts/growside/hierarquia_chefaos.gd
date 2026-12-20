extends Node
class_name HierarquiaDeChefaos

const ORDEM := ["teo", "nina", "caio", "bia", "ricardo", "lucia"]
const CHEFAOS := {
    "teo": {
        "nome": "Téo do Armazém",
        "papel": "fornecedor_arma",
        "poder": 2,
        "custo": 30,
        "recompensa": 140,
    },
    "nina": {
        "nome": "Nina da Fazenda",
        "papel": "fornecedor_droga",
        "poder": 2,
        "custo": 25,
        "recompensa": 140,
    },
    "caio": {
        "nome": "Caio do Beco",
        "papel": "contato_rua",
        "poder": 3,
        "custo": 40,
        "recompensa": 180,
    },
    "bia": {
        "nome": "Bia do QG",
        "papel": "gerente_logistica",
        "poder": 3,
        "custo": 50,
        "recompensa": 200,
    },
    "ricardo": {
        "nome": "Ricardo do Cerro",
        "papel": "chefe_faccao",
        "poder": 5,
        "custo": 80,
        "recompensa": 300,
    },
    "lucia": {
        "nome": "Lúcia das Alamedas",
        "papel": "chefe_rival",
        "poder": 5,
        "custo": 80,
        "recompensa": 300,
    },
}
const PRECO_VENDA_DROGA := 35
const RENDIMENTO_DROGA := 3
const RESP_RANK_FINAL := 3
const MISSOES_PARA_FINAL := 2

static var alianca := ""
static var estoque := {"arma": 0}
static var missao_atual := {}
static var missoes_concluidas := 0
static var respeito := 0
static var lado_final := ""

var _rotulo: Label
var _opcoes: OptionButton

static func requisitos_missao(id: String) -> Dictionary:
    if not CHEFAOS.has(id):
        return {}
    match str(CHEFAOS[id]["papel"]):
        "fornecedor_arma":
            return {"arma": 2}
        "fornecedor_droga":
            return {"droga": 3}
        "contato_rua":
            return {"arma": 1, "droga": 1}
        "gerente_logistica":
            return {"arma": 2, "droga": 2}
        _:
            return {"arma": 3, "droga": 3}

static func aceitar_alianca(id: String) -> bool:
    if not CHEFAOS.has(id):
        return false
    if alianca == id:
        return true
    alianca = id
    missao_atual = {}
    return true

static func comprar_arma() -> bool:
    if alianca != "teo":
        return false
    if not Grana.gastar(int(CHEFAOS["teo"]["custo"])):
        return false
    estoque["arma"] += 1
    return true

static func comprar_semente() -> bool:
    if alianca != "nina":
        return false
    if not Grana.gastar(int(CHEFAOS["nina"]["custo"])):
        return false
    Grana.sementes += 1
    return true

static func produzir_droga() -> int:
    if alianca != "nina" or Grana.sementes <= 0:
        return 0
    Grana.sementes -= 1
    Grana.brisa += RENDIMENTO_DROGA
    Calor.adicionar(1.0)
    return RENDIMENTO_DROGA

static func vender_arma() -> int:
    if estoque["arma"] <= 0 or not GerenteDaFaccao.ativo:
        return 0
    estoque["arma"] -= 1
    return GerenteDaFaccao.vender_arma()

static func vender_droga() -> int:
    if Grana.brisa <= 0:
        return 0
    Grana.brisa -= 1
    Grana.adicionar(PRECO_VENDA_DROGA)
    Calor.adicionar(1.0)
    return PRECO_VENDA_DROGA

static func aceitar_missao(id: String) -> bool:
    if alianca != id or not missao_atual.is_empty() or not CHEFAOS.has(id):
        return false
    missao_atual = {
        "chefe": id,
        "requisitos": requisitos_missao(id),
        "recompensa": int(CHEFAOS[id]["recompensa"]),
    }
    return true

static func cumprir_missao() -> int:
    if missao_atual.is_empty():
        return 0
    var requisitos: Dictionary = missao_atual.get("requisitos", {})
    if requisitos.is_empty():
        return 0
    for tipo in requisitos:
        var quantidade := int(requisitos[tipo])
        if tipo == "arma" and estoque["arma"] < quantidade:
            return 0
        if tipo == "droga" and Grana.brisa < quantidade:
            return 0
    for tipo in requisitos:
        var quantidade := int(requisitos[tipo])
        if tipo == "arma":
            estoque["arma"] -= quantidade
        elif tipo == "droga":
            Grana.brisa -= quantidade
    var recompensa := int(missao_atual.get("recompensa", 0))
    Grana.adicionar(recompensa)
    Calor.adicionar(2.0)
    respeito += 1
    missoes_concluidas += 1
    missao_atual = {}
    return recompensa

static func escolher_lado_final(id: String) -> bool:
    if not CHEFAOS.has(id):
        return false
    if int(CHEFAOS[id]["poder"]) < 4:
        return false
    if respeito < RESP_RANK_FINAL or missoes_concluidas < MISSOES_PARA_FINAL:
        return false
    lado_final = id
    return true

static func rotulo() -> String:
    var texto := "HIERARQUIA DE CHEFÕES\n"
    if alianca.is_empty():
        texto += "Aliança: nenhuma\n"
    else:
        texto += "Aliança: %s\n" % CHEFAOS[alianca]["nome"]
    texto += "Carteira: %s\n" % Grana.formatar()
    texto += "Estoque: %d arma(s) | %d semente(s) | %d droga(s)\n" % [
        estoque["arma"], Grana.sementes, Grana.brisa]
    if missao_atual.is_empty():
        texto += "Missão: nenhuma\n"
    else:
        texto += "Missão: %s\n" % CHEFAOS[str(missao_atual["chefe"])]["nome"]
    texto += "Respeito: %d | Missões: %d\n" % [respeito, missoes_concluidas]
    if lado_final.is_empty():
        texto += "Lado final: não escolhido"
    else:
        texto += "Lado final: %s" % CHEFAOS[lado_final]["nome"]
    return texto

func _ready() -> void:
    _montar_painel()
    _atualizar_painel()

func _montar_painel() -> void:
    var hud := CanvasLayer.new()
    hud.layer = 62
    add_child(hud)
    var painel := PanelContainer.new()
    painel.set_anchors_preset(Control.PRESET_CENTER_RIGHT)
    painel.offset_left = -410.0
    painel.offset_right = -18.0
    painel.offset_top = -220.0
    painel.offset_bottom = 220.0
    hud.add_child(painel)
    var caixa := VBoxContainer.new()
    painel.add_child(caixa)
    _rotulo = Label.new()
    _rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    _rotulo.add_theme_font_size_override("font_size", 17)
    caixa.add_child(_rotulo)
    _opcoes = OptionButton.new()
    for indice in ORDEM.size():
        var id: String = ORDEM[indice]
        _opcoes.add_item(str(CHEFAOS[id]["nome"]))
        _opcoes.set_item_metadata(indice, id)
    caixa.add_child(_opcoes)
    caixa.add_child(_criar_botao("ALIAR CHEFE SELECIONADO", _aliar_selecionado))
    caixa.add_child(_criar_botao("COMPRAR ARMA", _comprar_arma))
    caixa.add_child(_criar_botao("COMPRAR SEMENTE", _comprar_semente))
    caixa.add_child(_criar_botao("PRODUZIR DROGA", _produzir_droga))
    caixa.add_child(_criar_botao("VENDER ARMA", _vender_arma))
    caixa.add_child(_criar_botao("VENDER DROGA", _vender_droga))
    caixa.add_child(_criar_botao("ACEITAR MISSION", _aceitar_missao))
    caixa.add_child(_criar_botao("CUMPRIR MISSION", _cumprir_missao))
    caixa.add_child(_criar_botao("ESCOLHER LADO FINAL", _escolher_lado_final))

func _criar_botao(texto: String, acao: Callable) -> Button:
    var botao := Button.new()
    botao.text = texto
    botao.pressed.connect(acao)
    return botao

func _id_selecionado() -> String:
    if _opcoes == null or _opcoes.selected < 0:
        return ""
    return str(_opcoes.get_item_metadata(_opcoes.selected))

func _aliar_selecionado() -> void:
    aceitar_alianca(_id_selecionado())
    _atualizar_painel()

func _comprar_arma() -> void:
    comprar_arma()
    _atualizar_painel()

func _comprar_semente() -> void:
    comprar_semente()
    _atualizar_painel()

func _produzir_droga() -> void:
    produzir_droga()
    _atualizar_painel()

func _vender_arma() -> void:
    vender_arma()
    _atualizar_painel()

func _vender_droga() -> void:
    vender_droga()
    _atualizar_painel()

func _aceitar_missao() -> void:
    aceitar_missao(alianca)
    _atualizar_painel()

func _cumprir_missao() -> void:
    cumprir_missao()
    _atualizar_painel()

func _escolher_lado_final() -> void:
    escolher_lado_final(_id_selecionado())
    _atualizar_painel()

func _atualizar_painel() -> void:
    if _rotulo != null:
        _rotulo.text = rotulo()
