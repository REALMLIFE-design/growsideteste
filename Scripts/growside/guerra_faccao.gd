extends Node
class_name GuerraDaFaccao

const LUTADORES := [
    {"nome": "Jayson", "idade": 22, "faccao": "Smoke Way", "arma": "fuzil de ficção", "dano": 12},
    {"nome": "Mateus", "idade": 20, "faccao": "Da Mare", "arma": "fuzil de ficção", "dano": 10},
    {"nome": "Lucas", "idade": 23, "faccao": "Smoke Way", "arma": "fuzil de ficção", "dano": 14},
    {"nome": "Tyler", "idade": 19, "faccao": "Da Mare", "arma": "fuzil de ficção", "dano": 9},
    {"nome": "Gael", "idade": 21, "faccao": "Smoke Way", "arma": "fuzil de ficção", "dano": 11},
    {"nome": "Raphael", "idade": 22, "faccao": "Da Mare", "arma": "fuzil de ficção", "dano": 13},
    {"nome": "Alina", "idade": 20, "faccao": "Smoke Way", "arma": "fuzil de ficção", "dano": 10},
    {"nome": "Bia", "idade": 19, "faccao": "Da Mare", "arma": "fuzil de ficção", "dano": 8},
    {"nome": "Davi", "idade": 19, "faccao": "Smoke Way", "arma": "fuzil de ficção", "dano": 11},
    {"nome": "Igor", "idade": 22, "faccao": "Da Mare", "arma": "fuzil de ficção", "dano": 12},
]

static var vitorias_smoke := 0
static var vitorias_damare := 0

var _rotulo: Label

func _ready() -> void:
    _montar_painel()
    _atualizar_painel()

func _montar_painel() -> void:
    var hud := CanvasLayer.new()
    hud.layer = 61
    add_child(hud)
    var painel := PanelContainer.new()
    painel.set_anchors_preset(Control.PRESET_CENTER_RIGHT)
    painel.offset_left = -390.0
    painel.offset_right = -18.0
    painel.offset_top = -130.0
    painel.offset_bottom = 130.0
    hud.add_child(painel)
    var caixa := VBoxContainer.new()
    painel.add_child(caixa)
    _rotulo = Label.new()
    _rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    _rotulo.add_theme_font_size_override("font_size", 18)
    caixa.add_child(_rotulo)
    var botao := Button.new()
    botao.text = "PVP ALEATÓRIO"
    botao.pressed.connect(_lutar)
    caixa.add_child(botao)

static func lutador(indice: int) -> Dictionary:
    if indice < 0 or indice >= LUTADORES.size():
        return {}
    return LUTADORES[indice]

static func lutar(indice_a: int, indice_b: int) -> Dictionary:
    var a := lutador(indice_a)
    var b := lutador(indice_b)
    if a.is_empty() or b.is_empty() or indice_a == indice_b:
        return {}
    var dano_a := int(a["dano"]) + randi_range(0, 5)
    var dano_b := int(b["dano"]) + randi_range(0, 5)
    var vencedor: Dictionary = a if dano_a >= dano_b else b
    if vencedor["faccao"] == "Smoke Way":
        vitorias_smoke += 1
    else:
        vitorias_damare += 1
    return {
        "vencedor": vencedor["nome"],
        "faccao": vencedor["faccao"],
        "dano_a": dano_a,
        "dano_b": dano_b,
    }

static func rotulo() -> String:
    return "GUERRA DE FACÇÃO | Smoke Way %d x %d Da Mare" % [vitorias_smoke, vitorias_damare]

func _lutar() -> void:
    var resultado := lutar(0, 1)
    if resultado.is_empty():
        return
    _rotulo.text = "%s\n%s venceu: %s" % [rotulo(), resultado["vencedor"], resultado["faccao"]]

func _atualizar_painel() -> void:
    if _rotulo != null:
        _rotulo.text = rotulo()
