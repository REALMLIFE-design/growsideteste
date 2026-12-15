extends Node3D
class_name Smokeway

## A Central Smokeway: entregas de carro pela cidade. O recado chega na
## central, o Nino pega um carro (entrar em qualquer veiculo serve) e roda
## ate o ponto de queda no tempo. Entrega no prazo paga grana suja — e se
## tiver alianca com o Comendador, sobe o respeito junto. Sem carro, nao
## tem entrega: o Chefe nao corre a pe com pacote.

const PRAZO_ENTREGA := 90.0
const PAGAMENTO_SUJO := 120.0
const BONUS_RESPEITO := 1
const CALOR_RODANDO_SUJO := 4.0
const INTERVALO_RECADO := 45.0

const PONTOS_DE_QUEDA := [
	Vector3(-60, 0, -40),
	Vector3(-40, 0, 50),
	Vector3(55, 0, 45),
	Vector3(70, 0, -30),
	Vector3(-70, 0, 30),
	Vector3(30, 0, -55),
]

static var entregas_feitas := 0

var _recado_disponivel := true
var _job_ativo := false
var _ponto_queda := Vector3.ZERO
var _prazo := 0.0
var _tick_distancia := 0.0
var _marcador: Node3D
var _totem: Label3D
var _hud: CanvasLayer
var _prompt: Label
var _botao: Button
var _aviso: Label

func _ready() -> void:
	_totem = Label3D.new()
	_totem.text = "CENTRAL SMOKeway"
	_totem.font_size = 72
	_totem.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	_totem.position.y = 3.5
	add_child(_totem)

	var mesa := MeshInstance3D.new()
	var bloco := BoxMesh.new()
	bloco.size = Vector3(2.0, 1.0, 1.2)
	mesa.mesh = bloco
	mesa.position.y = 0.5
	add_child(mesa)

	var area := Area3D.new()
	area.monitoring = true
	var forma := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(6.0, 3.0, 6.0)
	forma.shape = shape
	area.add_child(forma)
	area.body_entered.connect(_entrou)
	area.body_exited.connect(_saiu)
	add_child(area)

	_montar_hud()
	_montar_marcador()

func _montar_hud() -> void:
	_hud = CanvasLayer.new()
	_hud.layer = 45
	add_child(_hud)

	_aviso = Label.new()
	_aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_aviso.add_theme_font_size_override("font_size", 22)
	_aviso.set_anchors_preset(Control.PRESET_CENTER_TOP)
	_aviso.offset_top = 84.0
	_aviso.offset_bottom = 120.0
	_aviso.visible = false
	_hud.add_child(_aviso)

	_prompt = Label.new()
	_prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_prompt.add_theme_font_size_override("font_size", 24)
	_prompt.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	_prompt.offset_top = -160.0
	_prompt.offset_bottom = -120.0
	_prompt.visible = false
	_hud.add_child(_prompt)

	_botao = Button.new()
	_botao.text = "PEGAR ENTREGA"
	_botao.add_theme_font_size_override("font_size", 28)
	_botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao.offset_top = -110.0
	_botao.offset_bottom = -50.0
	_botao.visible = false
	_botao.pressed.connect(_aceitar)
	_hud.add_child(_botao)

func _montar_marcador() -> void:
	_marcador = Node3D.new()
	_marcador.visible = false
	add_child(_marcador)
	var pilar := MeshInstance3D.new()
	var cilindro := CylinderMesh.new()
	cilindro.top_radius = 1.2
	cilindro.bottom_radius = 1.2
	cilindro.height = 6.0
	pilar.mesh = cilindro
	pilar.position.y = 3.0
	_marcador.add_child(pilar)
	var rotulo := Label3D.new()
	rotulo.text = "DEIXA AQUI"
	rotulo.font_size = 64
	rotulo.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	rotulo.position.y = 7.0
	_marcador.add_child(rotulo)

func _entrou(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_atualizar_prompt()
		_prompt.visible = true
		_botao.visible = _recado_disponivel and not _job_ativo

func _saiu(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_prompt.visible = false
		_botao.visible = false

func _process(delta: float) -> void:
	if not _job_ativo:
		if not _recado_disponivel:
			_prazo += delta
			if _prazo >= INTERVALO_RECADO:
				_recado_disponivel = true
		return
	_prazo -= delta
	if _prazo <= 0.0:
		_perder()
		return
	_atualizar_aviso()
	_tick_distancia += delta
	if _tick_distancia >= 0.5:
		_tick_distancia = 0.0
		_checar_queda()

func _atualizar_prompt() -> void:
	if _job_ativo:
		_prompt.text = "Entrega rolando e o relogio correndo.\nPega um carro e segue o marcador."
		_botao.visible = false
	elif _recado_disponivel:
		_prompt.text = "Central Smokeway\nTem recado do Chefe: entrega de carro pela cidade, R$ %d sujos no prazo." % int(PAGAMENTO_SUJO)
		_botao.visible = true
	else:
		_prompt.text = "Central quieto. O proximo recado chega cedo."
		_botao.visible = false

func _aceitar() -> void:
	if not _prompt.visible or _job_ativo or not _recado_disponivel:
		return
	_recado_disponivel = false
	_job_ativo = true
	_prazo = PRAZO_ENTREGA
	_ponto_queda = PONTOS_DE_QUEDA[randi() % PONTOS_DE_QUEDA.size()]
	_marcador.position = _ponto_queda
	_marcador.visible = true
	_prompt.text = "Rodou com pacote e sem carro nao vale.\nPega um veiculo e deixa no ponto marcado."
	_aviso.visible = true
	_atualizar_aviso()
	_botao.visible = false

func _atualizar_aviso() -> void:
	if not _job_ativo:
		_aviso.visible = false
		return
	var restam := int(_prazo)
	_aviso.text = "SMOKeway: entrega em %d:%02d" % [restam / 60, restam % 60]

func _checar_queda() -> void:
	var player := get_tree().get_first_node_in_group("Player")
	if player == null or not player is Node3D:
		return
	if player.driving_car == null:
		return
	var distancia: float = player.driving_car.global_position.distance_to(_ponto_queda)
	if distancia <= 4.0:
		_concluir()

func _concluir() -> void:
	_job_ativo = false
	_marcador.visible = false
	_aviso.visible = false
	Grana.grana_suja += int(PAGAMENTO_SUJO)
	# Fatia 155: com o rádio do carro, o recado corre melhor e a gorjeta da entrega soma.
	Grana.grana_suja += RadioDoCarro.bonus_entrega()
	Grana.grana_suja += BancadaDeCarga.entrega_extra()
	Grana.grana_suja += CapaDaEntrega.bonus_rapida(_prazo > PRAZO_ENTREGA / 2.0) # Fatia 243: entrega antes do tempo vira gorjeta
	Calor.adicionar(CALOR_RODANDO_SUJO)
	entregas_feitas += 1
	var extra := ""
	if Comendador.alianca:
		Comendador.respeito = mini(Comendador.respeito + BONUS_RESPEITO, Comendador.RESPEITO_MAXIMO)
		extra = "\nO Comendador viu: respeito +%d." % BONUS_RESPEITO
	_prazo = 0.0
	_prompt.text = "Entrega feita no prazo. +%s sujos.%s" % [
		"R$ %d" % int(PAGAMENTO_SUJO), extra]
	if not _prompt.visible:
		_prompt.visible = true

func _perder() -> void:
	_job_ativo = false
	_marcador.visible = false
	_aviso.visible = false
	_prazo = 0.0
	_prompt.text = "Prazo estourou. O pacote voltou pra central.\nQuem enrola na Smokeway nao recebe outro recado cedo."
	_prompt.visible = true
