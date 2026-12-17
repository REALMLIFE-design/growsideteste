extends Node3D
class_name CachorroDoQuintal

## A Pipoca: a cachorra do quintal do trailer. Adotada de graca na
## feira (só custa carinho, mas o coleiro novo custa R$200), ela late
## na hora em que a viatura vira a esquina — e polícia que se anuncia
## antes corre mais devagar: a perseguição fica 20% mais lenta.

const PRECO_COLEIRA := 200
const FATOR_MEDO_DO_LATIDO := 0.8

static var adotada := false

var _player_perto := false
var _hud: CanvasLayer
var _prompt: Label
var _botao: Button

func _ready() -> void:
	var cachorra := MeshInstance3D.new()
	var caixa := BoxMesh.new()
	caixa.size = Vector3(0.5, 0.45, 0.9)
	cachorra.mesh = caixa
	cachorra.position.y = 0.25
	add_child(cachorra)

	var area := Area3D.new()
	area.monitoring = true
	var forma := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(3.0, 2.0, 3.0)
	forma.shape = shape
	area.add_child(forma)
	area.body_entered.connect(_entrou)
	area.body_exited.connect(_saiu)
	add_child(area)

	var totem := Label3D.new()
	totem.text = "PIPOCA"
	totem.font_size = 40
	totem.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	totem.position.y = 1.2
	add_child(totem)

	_montar_hud()

func _montar_hud() -> void:
	_hud = CanvasLayer.new()
	_hud.layer = 45
	add_child(_hud)
	_prompt = Label.new()
	_prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_prompt.add_theme_font_size_override("font_size", 24)
	_prompt.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	_prompt.offset_top = -160.0
	_prompt.offset_bottom = -120.0
	_prompt.visible = false
	_hud.add_child(_prompt)
	_botao = Button.new()
	_botao.text = "COMPRAR O COLEIRO"
	_botao.add_theme_font_size_override("font_size", 28)
	_botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao.offset_top = -110.0
	_botao.offset_bottom = -50.0
	_botao.visible = false
	_botao.pressed.connect(_adotar)
	_hud.add_child(_botao)

func _entrou(body: Node3D) -> void:
	if not body.is_in_group("Player"):
		return
	_player_perto = true
	_prompt.visible = true
	_botao.visible = true
	_atualizar_prompt()

func _saiu(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = false
		_prompt.visible = false
		_botao.visible = false

func _atualizar_prompt() -> void:
	if adotada:
		_prompt.text = "A Pipoca ta de coleiro novo.\nLate antes da viatura chegar: perseguição 20% mais lenta."
		_botao.disabled = true
		return
	_prompt.text = "Uma cachorra pede adoção na feira. O coleiro novo custa R$ %d.\nCom o coleiro, ela late e a viatura hesita." % PRECO_COLEIRA
	_botao.disabled = Grana.grana < PRECO_COLEIRA

func _adotar() -> void:
	if not _player_perto or adotada:
		return
	if not Grana.gastar(PRECO_COLEIRA):
		return
	adotada = true
	_atualizar_prompt()
