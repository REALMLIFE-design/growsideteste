extends Node3D
class_name EstatuaDoSet

## A estatua do set: um busto do Nino D Scott em cimento queimado,
## erguido do lado da Sede Smoke Way. So se constroi com a sede de pe
## e custa R$800. Enquanto a estatua existir, marcar respeito no baile
## vale o dobro: a cidade ve o rosto e respeita em dobro.

const PRECO_ESTATUA := 800
const FATOR_DE_RESPEITO := 2

static var construida := false

var _player_perto := false
var _hud: CanvasLayer
var _prompt: Label
var _botao: Button

func _ready() -> void:
	var busto := MeshInstance3D.new()
	var caixa := BoxMesh.new()
	caixa.size = Vector3(1.2, 2.4, 1.2)
	busto.mesh = caixa
	busto.position.y = 1.2
	add_child(busto)

	var area := Area3D.new()
	area.monitoring = true
	var forma := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(5.0, 3.0, 5.0)
	forma.shape = shape
	area.add_child(forma)
	area.body_entered.connect(_entrou)
	area.body_exited.connect(_saiu)
	add_child(area)

	var totem := Label3D.new()
	totem.text = "ESTATUA DO SET"
	totem.font_size = 48
	totem.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	totem.position.y = 3.0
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
	_botao.text = "ERGUER A ESTATUA"
	_botao.add_theme_font_size_override("font_size", 28)
	_botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao.offset_top = -110.0
	_botao.offset_bottom = -50.0
	_botao.visible = false
	_botao.pressed.connect(_erguer)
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
	if construida:
		_prompt.text = "O rosto do Nino D Scott em cimento queimado.\nMarcar respeito no baile vale %dx enquanto a estatua estiver de pe." % FATOR_DE_RESPEITO
		_botao.disabled = true
		return
	if not SedeDaFacao.comprada:
		_prompt.text = "Ninguem ergue monumento sem ter onde apoiar.\nCompre a Sede Smoke Way primeiro."
		_botao.disabled = true
		return
	_prompt.text = "Uma estatua sua em cimento custa R$ %d.\nEnquanto estiver de pe, respeito marcado no baile vale %dx." % [PRECO_ESTATUA, FATOR_DE_RESPEITO]
	_botao.disabled = Grana.grana < PRECO_ESTATUA

func _erguer() -> void:
	if not _player_perto or construida or not SedeDaFacao.comprada:
		return
	if not Grana.gastar(PRECO_ESTATUA):
		return
	construida = true
	_atualizar_prompt()
