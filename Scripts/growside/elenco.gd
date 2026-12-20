extends Node3D
class_name ElencoSemirrealista

const MODELOS := [
    {"caminho": "res://Models/nino_semirrealista.glb", "nome": "Nino semirrealista"},
    {"caminho": "res://Characters/normal-man-a.fbx", "nome": "Homem normal A"},
    {"caminho": "res://Characters/normal-woman-a.fbx", "nome": "Mulher normal A"},
    {"caminho": "res://Characters/strong-man-a.fbx", "nome": "Homem forte A"},
    {"caminho": "res://Characters/strong-woman-a.fbx", "nome": "Mulher forte A"},
    {"caminho": "res://Characters/fat-man-a.fbx", "nome": "Homem robusta A"},
]
const NPCS := [
    {"modelo": 1, "posicao": [-3.0, 0.0, 0.0]},
    {"modelo": 2, "posicao": [0.0, 0.0, -2.0]},
    {"modelo": 3, "posicao": [3.0, 0.0, 0.0]},
]

static var indice := 0

var _preview: Node3D
var _rotulo: Label

static func caminho_atual() -> String:
    return str(MODELOS[indice]["caminho"])

static func nome_atual() -> String:
    return str(MODELOS[indice]["nome"])

static func proximo() -> void:
    indice = (indice + 1) % MODELOS.size()

static func anterior() -> void:
    indice = (indice - 1 + MODELOS.size()) % MODELOS.size()

func _ready() -> void:
    _montar_cenario()
    _montar_painel()
    _carregar_preview()
    _atualizar_painel()

func _montar_cenario() -> void:
    var plataforma := MeshInstance3D.new()
    var base := BoxMesh.new()
    base.size = Vector3(12, 0.25, 10)
    plataforma.mesh = base
    plataforma.position.y = -0.13
    add_child(plataforma)
    var placa := Label3D.new()
    placa.text = "ELENCO 3D SEMIRREALISTA"
    placa.font_size = 56
    placa.pixel_size = 0.008
    placa.position = Vector3(0, 4.2, -3)
    placa.billboard = BaseMaterial3D.BILLBOARD_ENABLED
    add_child(placa)
    for npc in NPCS:
        var modelo: Dictionary = MODELOS[int(npc["modelo"])]
        var posicao: Array = npc["posicao"]
        _instanciar_modelo(
            str(modelo["caminho"]),
            Vector3(posicao[0], posicao[1], posicao[2]),
            self
        )
    _preview = Node3D.new()
    _preview.position = Vector3(0, 0, 3)
    add_child(_preview)

func _montar_painel() -> void:
    var hud := CanvasLayer.new()
    hud.layer = 57
    add_child(hud)
    var painel := PanelContainer.new()
    painel.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
    painel.offset_left = -390.0
    painel.offset_right = -18.0
    painel.offset_top = -250.0
    painel.offset_bottom = -18.0
    hud.add_child(painel)
    var caixa := VBoxContainer.new()
    painel.add_child(caixa)
    _rotulo = Label.new()
    _rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    _rotulo.add_theme_font_size_override("font_size", 18)
    caixa.add_child(_rotulo)
    caixa.add_child(_criar_botao("IR PARA O ELENCO", _ir_para_elenco))
    var navegacao := HBoxContainer.new()
    caixa.add_child(navegacao)
    navegacao.add_child(_criar_botao("ANTERIOR", _anterior_modelo))
    navegacao.add_child(_criar_botao("PRÓXIMO", _proximo_modelo))

func _criar_botao(texto: String, acao: Callable) -> Button:
    var botao := Button.new()
    botao.text = texto
    botao.pressed.connect(acao)
    return botao

func _instanciar_modelo(caminho: String, posicao: Vector3, parent: Node3D) -> Node:
    if not ResourceLoader.exists(caminho):
        return null
    var packed := load(caminho) as PackedScene
    if packed == null:
        return null
    var modelo := packed.instantiate()
    if modelo is Node3D:
        modelo.position = posicao
    parent.add_child(modelo)
    return modelo

func _carregar_preview() -> void:
    if _preview == null:
        return
    for filho in _preview.get_children():
        _preview.remove_child(filho)
        filho.queue_free()
    _instanciar_modelo(caminho_atual(), Vector3.ZERO, _preview)

func _ir_para_elenco() -> void:
    var player := get_tree().get_first_node_in_group("Player")
    if player is Node3D:
        player.global_position = global_position + Vector3(0, 1, 6)

func _proximo_modelo() -> void:
    proximo()
    _carregar_preview()
    _atualizar_painel()

func _anterior_modelo() -> void:
    anterior()
    _carregar_preview()
    _atualizar_painel()

func _atualizar_painel() -> void:
    if _rotulo != null:
        _rotulo.text = "%s\nmodelo %d de %d" % [nome_atual(), indice + 1, MODELOS.size()]
