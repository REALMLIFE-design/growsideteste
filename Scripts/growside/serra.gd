extends Node3D
class_name SerraDaCidade

const MISSOES := [
    {
        "id": "cafe",
        "titulo": "Café da serra",
        "descricao": "Levar café quente para a família do alto da serra.",
        "recompensa": 120,
        "calor": 4.0,
    },
    {
        "id": "muda",
        "titulo": "Muda de gegen",
        "descricao": "Entregar uma muda protegida para o viveiro novo.",
        "recompensa": 180,
        "calor": 6.0,
    },
    {
        "id": "recado",
        "titulo": "Recado do Comendador",
        "descricao": "Carregar o recado sigiloso até a casa no mirante.",
        "recompensa": 260,
        "calor": 9.0,
    },
]

static var nivel := 0
static var reputacao := 0
static var concluidas := 0
static var missao_ativa := -1

var _rotulo: Label

func _ready() -> void:
    _montar_cenario()
    _montar_painel()
    _atualizar_painel()

func _montar_cenario() -> void:
    var chao := MeshInstance3D.new()
    var base := BoxMesh.new()
    base.size = Vector3(20, 0.3, 20)
    chao.mesh = base
    chao.position.y = -0.15
    add_child(chao)

    var casa := MeshInstance3D.new()
    var paredes := BoxMesh.new()
    paredes.size = Vector3(6, 4, 5)
    casa.mesh = paredes
    casa.position = Vector3(-4, 2, -4)
    var tijolo := StandardMaterial3D.new()
    tijolo.albedo_color = Color(0.42, 0.25, 0.16)
    casa.material_override = tijolo
    add_child(casa)

    var poste := MeshInstance3D.new()
    var haste := CylinderMesh.new()
    haste.top_radius = 0.10
    haste.bottom_radius = 0.14
    haste.height = 5.0
    poste.mesh = haste
    poste.position = Vector3(5, 2.5, 2)
    add_child(poste)

    var luz := OmniLight3D.new()
    luz.position = Vector3(5, 4.8, 2)
    luz.light_color = Color(1.0, 0.72, 0.35)
    luz.light_energy = 1.4
    luz.omni_range = 12.0
    add_child(luz)

    var placa := Label3D.new()
    placa.text = "SERRA DA CIDADE"
    placa.font_size = 64
    placa.pixel_size = 0.008
    placa.position = Vector3(0, 4.5, 0)
    placa.billboard = BaseMaterial3D.BILLBOARD_ENABLED
    add_child(placa)

func _montar_painel() -> void:
    var hud := CanvasLayer.new()
    hud.layer = 56
    add_child(hud)
    var painel := PanelContainer.new()
    painel.set_anchors_preset(Control.PRESET_TOP_RIGHT)
    painel.offset_left = -390.0
    painel.offset_right = -18.0
    painel.offset_top = 84.0
    painel.custom_minimum_size = Vector2(370, 0)
    hud.add_child(painel)
    var caixa := VBoxContainer.new()
    painel.add_child(caixa)
    _rotulo = Label.new()
    _rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    _rotulo.add_theme_font_size_override("font_size", 18)
    caixa.add_child(_rotulo)
    caixa.add_child(_criar_botao("IR PARA A SERRA", _ir_para_serra))
    caixa.add_child(_criar_botao("ACEITAR MISSÃO", _aceitar_missao))
    caixa.add_child(_criar_botao("CONCLUIR MISSÃO", _concluir_missao))

func _criar_botao(texto: String, acao: Callable) -> Button:
    var botao := Button.new()
    botao.text = texto
    botao.pressed.connect(acao)
    return botao

static func missao_atual() -> Dictionary:
    if missao_ativa < 0 or missao_ativa >= MISSOES.size():
        return {}
    return MISSOES[missao_ativa]

static func proxima_missao() -> Dictionary:
    if nivel < 0 or nivel >= MISSOES.size():
        return {}
    return MISSOES[nivel]

static func aceitar_missao() -> bool:
    if missao_ativa >= 0 or nivel >= MISSOES.size():
        return false
    missao_ativa = nivel
    return true

static func concluir_missao() -> int:
    if missao_ativa < 0 or missao_ativa >= MISSOES.size():
        return 0
    var missao: Dictionary = MISSOES[missao_ativa]
    var bonificacao := 1.0 + minf(float(reputacao), 20.0) * 0.05
    var recompensa := int(round(float(missao["recompensa"]) * bonificacao))
    Grana.adicionar(recompensa)
    Calor.adicionar(float(missao["calor"]))
    DesafiosDiarios.registrar_acao("serra")
    reputacao += 1
    concluidas += 1
    nivel += 1
    missao_ativa = -1
    return recompensa

static func resumo() -> String:
    if nivel >= MISSOES.size():
        return "SERRA v7 | missões concluídas: %d | reputação: %d" % [concluidas, reputacao]
    var missao := proxima_missao()
    return "SERRA v7 | nível %d | %s | reputação %d" % [nivel + 1, missao["titulo"], reputacao]

func _ir_para_serra() -> void:
    var player := get_tree().get_first_node_in_group("Player")
    if player is Node3D:
        player.global_position = global_position + Vector3(0, 1, 5)

func _aceitar_missao() -> void:
    aceitar_missao()
    _atualizar_painel()

func _concluir_missao() -> void:
    concluir_missao()
    _atualizar_painel()

func _atualizar_painel() -> void:
    if _rotulo == null:
        return
    if missao_ativa >= 0:
        var missao := missao_atual()
        _rotulo.text = "%s\n%s\nRecompensa: R$ %d" % [
            missao["titulo"],
            missao["descricao"],
            int(missao["recompensa"]),
        ]
    else:
        _rotulo.text = resumo()
