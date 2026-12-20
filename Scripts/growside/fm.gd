extends Node3D
class_name FmPirata

## A FM Pirata: uma antena caseira no poste do set. Comprado o
## transmissor, o Levi liga a radio e a voz dele corre a quebrada:
## propaganda de minuto em minuto, cada uma custando R$5 e deixando a
## boca quente — +1 de reputacao por propaganda, todo cliente paga a
## fama no preco. Desliga a antena e a fama esfria sozinha.

const PRECO_TRANSMISSOR := 400
const CUSTO_PROPAGANDA := 5
const SEGUNDOS_POR_PROPAGANDA := 45.0
const MAX_REPUTACAO := 10

static var comprada := false
static var no_ar := false
static var propagandas := 0

var _player_perto := false
var _tick := 0.0
var _hud: CanvasLayer
var _prompt: Label
var _botao: Button
var _botao_voz: Button

func _ready() -> void:
	var antena := MeshInstance3D.new()
	var cilindro := CylinderMesh.new()
	cilindro.top_radius = 0.08
	cilindro.bottom_radius = 0.2
	cilindro.height = 6.0
	antena.mesh = cilindro
	antena.position.y = 3.0
	add_child(antena)

	var area := Area3D.new()
	area.monitoring = true
	var forma := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(4.0, 3.0, 4.0)
	forma.shape = shape
	area.add_child(forma)
	area.body_entered.connect(_entrou)
	area.body_exited.connect(_saiu)
	add_child(area)

	var totem := Label3D.new()
	totem.text = "FM PIRATA"
	totem.font_size = 48
	totem.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	totem.position.y = 6.5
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
	_botao.add_theme_font_size_override("font_size", 28)
	_botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao.offset_top = -110.0
	_botao.offset_bottom = -50.0
	_botao.visible = false
	_botao.pressed.connect(_acionar)
	_hud.add_child(_botao)
	_botao_voz = Button.new()
	_botao_voz.text = "INSTALAR A VOZ DO CHAFAO (R$ %d)" % VozDoChefao.PRECO_VOZ
	_botao_voz.add_theme_font_size_override("font_size", 24)
	_botao_voz.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao_voz.offset_top = -46.0
	_botao_voz.offset_bottom = -6.0
	_botao_voz.visible = false
	_botao_voz.pressed.connect(_instalar_voz)
	_hud.add_child(_botao_voz)

func _entrou(body: Node3D) -> void:
	if not body.is_in_group("Player"):
		return
	_player_perto = true
	_prompt.visible = true
	_botao.visible = true
	_botao_voz.visible = comprada and not VozDoChefao.instalada
	_atualizar_prompt()

func _saiu(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = false
		_prompt.visible = false
		_botao.visible = false

func _atualizar_prompt() -> void:
	if not comprada:
		_prompt.text = "Um transmissor caseiro custa R$ %d.\nLiga a FM e a voz do Smoke Way corre a quebrada." % PRECO_TRANSMISSOR
		_botao.text = "COMPRAR O TRANSMISSOR"
		_botao.disabled = Grana.grana < PRECO_TRANSMISSOR
		return
	if no_ar:
		_prompt.text = "FM PIRATA NO AR\nPropaganda a cada %d s: R$ %d por sopro, +1 de reputacao.\nPropagandas: %d" % [
			int(SEGUNDOS_POR_PROPAGANDA), CUSTO_PROPAGANDA, propagandas]
		_botao.text = "DESLIGAR A ANTENA"
		_botao.disabled = false
		return
	_prompt.text = "Antena guardada. Liga e a fama volta a correr."
	_botao.text = "LIGAR A FM"
	_botao.disabled = false

func _acionar() -> void:
	if not _player_perto:
		return
	if not comprada:
		if not Grana.gastar(PRECO_TRANSMISSOR):
			return
		comprada = true
		no_ar = true
		_atualizar_prompt()
		return
	no_ar = not no_ar
	_tick = 0.0
	_atualizar_prompt()

func _process(delta: float) -> void:
	if not comprada or not no_ar:
		return
	_tick += delta
	# Fatia 134 (Placa de Cobre): com a placa, a propaganda corre mais vezes.
	if _tick < PlacaDeCobre.segundos_propaganda():
		return
	_tick = 0.0
	_propagar()

func _propagar() -> void:
	if Grana.grana < CUSTO_PROPAGANDA:
		no_ar = false
		return
	Grana.gastar(CUSTO_PROPAGANDA)
	Clientela.reputacao = mini(Clientela.reputacao + 1 + AntenaNovinha.reputacao_extra(), MAX_REPUTACAO)
	propagandas += 1
	if _player_perto:
		_atualizar_prompt()

func _instalar_voz() -> void:
	if not _player_perto or not comprada or VozDoChefao.instalada:
		return
	VozDoChefao.instalar()
	_botao_voz.visible = false
	_atualizar_prompt()
