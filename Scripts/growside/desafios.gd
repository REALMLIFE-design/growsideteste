extends Node
class_name DesafiosDiarios

const DESAFIOS := [
    {"id": "vendas", "tipo": "venda", "titulo": "Feche 3 vendas", "alvo": 3, "recompensa": 100},
    {"id": "serra", "tipo": "serra", "titulo": "Conclua 2 missões na Serra", "alvo": 2, "recompensa": 150},
    {"id": "quintal", "tipo": "quintal", "titulo": "Faça 1 colheita", "alvo": 1, "recompensa": 80},
]

static var dia := 1
static var sequencia := 0
static var progresso := {"vendas": 0, "serra": 0, "quintal": 0}
static var reclamadas := {"vendas": false, "serra": false, "quintal": false}

var _rotulo: Label
var _ultimo_dia := -1

static func registrar_acao(tipo: String) -> void:
    for desafio in DESAFIOS:
        var id := str(desafio["id"])
        if str(desafio["tipo"]) == tipo and not bool(reclamadas.get(id, false)):
            progresso[id] = mini(int(progresso.get(id, 0)) + 1, int(desafio["alvo"]))

static func reclamar(indice: int) -> int:
    if indice < 0 or indice >= DESAFIOS.size():
        return 0
    var desafio: Dictionary = DESAFIOS[indice]
    var id := str(desafio["id"])
    if bool(reclamadas.get(id, false)) or int(progresso.get(id, 0)) < int(desafio["alvo"]):
        return 0
    reclamadas[id] = true
    var premio := int(desafio["recompensa"])
    Grana.adicionar(premio)
    return premio

static func reclamar_proximo() -> int:
    for indice in range(DESAFIOS.size()):
        var premio := reclamar(indice)
        if premio > 0:
            return premio
    return 0

static func avancar_dia() -> void:
    var completos := true
    for desafio in DESAFIOS:
        if not bool(reclamadas.get(str(desafio["id"]), false)):
            completos = false
    if completos:
        sequencia += 1
    else:
        sequencia = 0
    dia += 1
    for desafio in DESAFIOS:
        var id := str(desafio["id"])
        progresso[id] = 0
        reclamadas[id] = false

static func rotulo() -> String:
    for desafio in DESAFIOS:
        var id := str(desafio["id"])
        if not bool(reclamadas.get(id, false)):
            return "DESAFIOS v9 | dia %d | sequência %d\n%s: %d/%d" % [
                dia,
                sequencia,
                desafio["titulo"],
                int(progresso.get(id, 0)),
                int(desafio["alvo"]),
            ]
    return "DESAFIOS v9 | dia %d | todos concluídos!" % dia

func _ready() -> void:
    _ultimo_dia = int(Time.get_unix_time_from_system() / 86400.0)
    var hud := CanvasLayer.new()
    hud.layer = 58
    add_child(hud)
    var painel := PanelContainer.new()
    painel.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
    painel.offset_left = 18.0
    painel.offset_right = 408.0
    painel.offset_top = -190.0
    painel.offset_bottom = -18.0
    hud.add_child(painel)
    var caixa := VBoxContainer.new()
    painel.add_child(caixa)
    _rotulo = Label.new()
    _rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    _rotulo.add_theme_font_size_override("font_size", 18)
    caixa.add_child(_rotulo)
    caixa.add_child(_criar_botao("RECLAMAR PRÓXIMO", _reclamar))
    caixa.add_child(_criar_botao("NOVO DIA", _novo_dia))
    _atualizar_painel()

func _criar_botao(texto: String, acao: Callable) -> Button:
    var botao := Button.new()
    botao.text = texto
    botao.pressed.connect(acao)
    return botao

func _reclamar() -> void:
    reclamar_proximo()
    _atualizar_painel()

func _novo_dia() -> void:
    avancar_dia()
    _atualizar_painel()

func _atualizar_painel() -> void:
    if _rotulo != null:
        _rotulo.text = rotulo()

func _process(_delta: float) -> void:
    var dia_sistema := int(Time.get_unix_time_from_system() / 86400.0)
    if dia_sistema != _ultimo_dia:
        _ultimo_dia = dia_sistema
        avancar_dia()
        _atualizar_painel()
