extends Node3D
class_name CorridaDaMoto

## Corrida da Moto: o frete da quadra. Uma corrida por vez, no bico
## fisico: chega na moto, pega a encomenda, leva no prazo e o frete
## entra sujo (ninguem emite nota). Errar o prazo e entregar frio:
## paga metade. Bico de rua pra laranja que quer virar alguma coisa.

const FRETE := 60
const FRETE_ATRASADO := 30
const PRAZO_SEGUNDOS := 45.0
const COOLDOWN_SEGUNDOS := 90.0
const CALOR_POR_CORRIDA := 4.0

static var corridas := 0

var _player_perto := false
var _em_corrida := false
var _prazo_msec := 0
var _cooldown_ate_ms := 0
var _hud: CanvasLayer
var _prompt: Label
var _botao: Button

func _ready() -> void:
	var moto := MeshInstance3D.new()
	var caixa := BoxMesh.new()
	caixa.size = Vector3(1.6, 0.8, 0.6)
	moto.mesh = caixa
	moto.position.y = 0.4
	add_child(moto)

	var area := Area3D.new()
	area.monitoring = true
	var forma := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(5.0, 2.5, 5.0)
	forma.shape = shape
	area.add_child(forma)
	area.body_entered.connect(_entrou)
	area.body_exited.connect(_saiu)
	add_child(area)

	var totem := Label3D.new()
	totem.text = "FRETE DA QUADRA"
	totem.font_size = 40
	totem.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	totem.position.y = 2.2
	add_child(totem)

	_montar_hud()

func _montar_hud() -> void:
	_hud = CanvasLayer.new()
	_hud.layer = 43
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
	_botao.text = "PEGAR FRETE"
	_botao.add_theme_font_size_override("font_size", 28)
	_botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao.offset_top = -110.0
	_botao.offset_bottom = -50.0
	_botao.visible = false
	_botao.pressed.connect(_pegar)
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

func _process(_delta: float) -> void:
	if not _player_perto:
		return
	if _em_corrida and Time.get_ticks_msec() >= _prazo_msec:
		_entregar(true)
	elif not _em_corrida and Time.get_ticks_msec() >= _cooldown_ate_ms:
		_atualizar_prompt()

func _atualizar_prompt() -> void:
	if _em_corrida:
		var sobra := maxi(0, (_prazo_msec - Time.get_ticks_msec()) / 1000)
		_prompt.text = "ENCOMENDA NO BANCO. Corre! (%ds)" % sobra
		_botao.disabled = true
		return
	if Time.get_ticks_msec() < _cooldown_ate_ms:
		_prompt.text = "Sem encomenda agora. A moto volta logo."
		_botao.disabled = true
		return
	_prompt.text = "Frete de R$ %d sujo. Prazo de %ds." % [FRETE, int(PRAZO_SEGUNDOS)]
	_botao.disabled = false

func _pegar() -> void:
	if not _player_perto or _em_corrida or Time.get_ticks_msec() < _cooldown_ate_ms:
		return
	_em_corrida = true
	_prazo_msec = Time.get_ticks_msec() + int(PRAZO_SEGUNDOS * 1000.0)
	_atualizar_prompt()

func _entregar(atrasada: bool) -> void:
	_em_corrida = false
	corridas += 1
	Calor.adicionar(CALOR_POR_CORRIDA)
	_cooldown_ate_ms = Time.get_ticks_msec() + int(COOLDOWN_SEGUNDOS * RotaDaMoto.fator_cooldown() * 1000.0)
	if atrasada:
		# Fatia 132 (Capa de Chuva): com a capa, a entrega fria paga melhor.
		Grana.grana_suja += CapaDeChuva.frete_atrasado()
		_prompt.text = "Entrega fria. %s sujo pela dor de cabeca." % ("R$ %d" % CapaDeChuva.frete_atrasado())
	else:
		Grana.grana_suja += GuildaDosMotos.frete_no_prazo() + ChaveiroDoSindicatoDoFrete.gorjeta_extra()
		Grana.grana_suja += CordaDoFrete.embalado_firme() # Fatia 389: a corda de sisal rende a gorjeta da encomenda firme
		Grana.grana_suja += CaixaDoFrete.gorjeta_caixa() # Fatia 402: a caixa reforçada rende a gorjeta da encomenda inteira
		Grana.grana_suja += LuvaDaGarupa.gorjeta_guidao() # Fatia 411: a luva antiderrapante rende a gorjeta do frete firme
		Grana.grana_suja += EspelhoRetrovisor.gorjeta_retorno() # Fatia 431: o retrovisor do sucata rende a gorjeta do retorno limpo
		Grana.grana_suja += BagageiroDaMoto.gorjeta_bagageiro() # Fatia 444: o bagageiro de ferro rende a gorjeta da carga inteira
		Grana.grana_suja += BauDaMoto.gorjeta_bau() # Fatia 484: o baú da garupa rende a gorjeta da carga seca de chuva
		Grana.grana_suja += CapaDeChuvaDoFrete.gorjeta_capa() # Fatia 507: a capa de chuva rende a gorjeta da carga sequinha de novo
		Grana.grana_suja += FaixaRefletivaDoFrete.gorjeta_faixa() # Fatia 530: a faixa refletiva rende a gorjeta da carga vista de longe
		Grana.grana_suja += CintaDaCargaDoFrete.gorjeta_cinta() # Fatia 544: a cinta rende a gorjeta da carga que nao danca na lombada
		_prompt.text = "Frete entregue. %s sujo na carteira." % ("R$ %d" % GuildaDosMotos.frete_no_prazo())
	var farol := FarolDeLed.bonus_noite()
	if farol > 0:
		Grana.grana_suja += farol
		_prompt.text += "\nFarol de LED: +%s pela madrugada." % ("R$ %d" % farol)
	_atualizar_prompt()
