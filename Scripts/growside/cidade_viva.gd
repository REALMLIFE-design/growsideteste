extends Node
class_name CidadeViva

const SEGUNDOS_POR_HORA := 20.0
const AREAS := ["quintal", "esquina", "ponto", "bar", "adega", "baile"]
const CLIMAS := ["sol", "chuva", "neblina"]

static var hora := 12.0
static var dia := 1
static var clima := "sol"
static var area_atual := "esquina"
static var acoes := 0
static var reputacao := {
    "quintal": 0,
    "esquina": 0,
    "ponto": 0,
    "bar": 0,
    "adega": 0,
    "baile": 0,
}

var _tick := 0.0
var _rotulo: Label

static func is_noite() -> bool:
    return hora >= 20.0 or hora < 6.0

static func avancar_hora() -> void:
    hora += 1.0
    if hora >= 24.0:
        hora = 0.0
        dia += 1

static func proxima_area() -> String:
    var indice := AREAS.find(area_atual)
    if indice < 0:
        indice = 0
    return str(AREAS[(indice + 1) % AREAS.size()])

static func trocar_area() -> void:
    area_atual = proxima_area()

static func mudar_clima() -> void:
    var indice := CLIMAS.find(clima)
    if indice < 0:
        indice = 0
    clima = str(CLIMAS[(indice + 1) % CLIMAS.size()])

static func fator_reputacao(area: String) -> float:
    return 1.0 + minf(float(reputacao.get(area, 0)), 100.0) * 0.005

static func fator_preco(area: String) -> float:
    var fator := fator_reputacao(area)
    if is_noite():
        fator *= 1.15
    match clima:
        "chuva":
            fator *= 0.90
        "neblina":
            fator *= 1.05
    return fator

static func preco_com_vida(preco: int, area: String = "esquina") -> int:
    return maxi(1, int(round(float(preco) * fator_preco(area))))

static func fator_calor() -> float:
    var fator := 1.0
    if is_noite():
        fator *= 0.90
    match clima:
        "chuva":
            fator *= 0.80
        "neblina":
            fator *= 1.10
    return fator

static func fator_esfriamento() -> float:
    match clima:
        "chuva":
            return 1.5
        "neblina":
            return 0.8
    return 1.0

static func registrar_acao(area: String = "") -> void:
    var destino := area if not area.is_empty() else area_atual
    if not reputacao.has(destino):
        reputacao[destino] = 0
    reputacao[destino] = mini(int(reputacao[destino]) + 1, 100)
    acoes += 1

static func executar_ronda() -> int:
    var base := 40 + int(reputacao.get(area_atual, 0)) * 2
    var pagamento := preco_com_vida(base, area_atual)
    Grana.adicionar(pagamento)
    Calor.adicionar(3.0)
    registrar_acao()
    DesafiosDiarios.registrar_acao("venda")
    return pagamento

static func rotulo() -> String:
    return "V6 | DIA %d | %d:00 | %s | %s | REP %d" % [
        dia,
        int(hora),
        clima.to_upper(),
        area_atual.to_upper(),
        int(reputacao.get(area_atual, 0)),
    ]

func _ready() -> void:
    var hud := CanvasLayer.new()
    hud.layer = 55
    add_child(hud)
    var painel := PanelContainer.new()
    painel.position = Vector2(18, 84)
    painel.custom_minimum_size = Vector2(360, 0)
    hud.add_child(painel)
    var caixa := VBoxContainer.new()
    painel.add_child(caixa)
    _rotulo = Label.new()
    _rotulo.add_theme_font_size_override("font_size", 18)
    caixa.add_child(_rotulo)
    caixa.add_child(_criar_botao("TROCAR AREA", _trocar_area))
    caixa.add_child(_criar_botao("MUDAR CLIMA", _alterar_clima))
    caixa.add_child(_criar_botao("AVANCAR HORA", _avancar_hora))
    caixa.add_child(_criar_botao("TRABALHAR A CIDADE", _trabalhar))
    _atualizar_rotulo()

func _criar_botao(texto: String, acao: Callable) -> Button:
    var botao := Button.new()
    botao.text = texto
    botao.pressed.connect(acao)
    return botao

func _trocar_area() -> void:
    trocar_area()
    _atualizar_rotulo()

func _alterar_clima() -> void:
    mudar_clima()
    _atualizar_rotulo()

func _avancar_hora() -> void:
    avancar_hora()
    _atualizar_rotulo()

func _trabalhar() -> void:
    executar_ronda()
    _atualizar_rotulo()

func _atualizar_rotulo() -> void:
    if _rotulo != null:
        _rotulo.text = rotulo()

func _process(delta: float) -> void:
    _tick += delta
    if _tick >= SEGUNDOS_POR_HORA:
        _tick = 0.0
        avancar_hora()
    _atualizar_rotulo()
