extends Node3D
class_name VigiaDoTelhado

## O vigia do telhado: um olheiro contratado que fica na laje do trailer.
## Enquanto ele estiver na madre, todo Calor que o Levi gera cai pela
## metade — ele avisa quando a viatura vira a esquina. Contrato unico,
## salario pago adiantado. Quem tem olheiro nao leva surpresa.

const PRECO_VIGIA := 300
const FATOR_VIGIA := 0.5

static var contratado := false
static var calor_evitado := 0.0

var _player_perto := false
var _hud: CanvasLayer
var _prompt: Label
var _botao: Button

func _ready() -> void:
	var olheiro := MeshInstance3D.new()
	var caixa := BoxMesh.new()
	caixa.size = Vector3(0.8, 1.8, 0.6)
	olheiro.mesh = caixa
	olheiro.position.y = 0.9
	add_child(olheiro)

	var area := Area3D.new()
	area.monitoring = true
	var forma := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(4.0, 2.5, 4.0)
	forma.shape = shape
	area.add_child(forma)
	area.body_entered.connect(_entrou)
	area.body_exited.connect(_saiu)
	add_child(area)

	var totem := Label3D.new()
	totem.text = "VIGIA DO TELHADO"
	totem.font_size = 48
	totem.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	totem.position.y = 2.4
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
	_botao.text = "CONTRATAR O VIGIA"
	_botao.add_theme_font_size_override("font_size", 28)
	_botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao.offset_top = -110.0
	_botao.offset_bottom = -50.0
	_botao.visible = false
	_botao.pressed.connect(_contratar)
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
	if contratado:
		_prompt.text = "O vigia ta na laje. Calor gerado cai pela metade.\nOlho vivo que nunca dorme: %s de calor evitado ate agora." % ("%.1f" % calor_evitado)
		_botao.disabled = true
		return
	_prompt.text = "Um olheiro no telhado custa R$ %d adiantado.\nEnquanto ele ficar, todo Calor que voce gera cai pela metade." % PRECO_VIGIA
	_botao.disabled = Grana.grana < PRECO_VIGIA

func _contratar() -> void:
	if not _player_perto or contratado:
		return
	if not Grana.gastar(PRECO_VIGIA):
		return
	contratado = true
	_atualizar_prompt()
