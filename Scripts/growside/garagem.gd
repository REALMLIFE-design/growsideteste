extends Node3D
class_name GaragemDoNino

## A Garagem do Levi: do pe na estrada pro carro na vaga. Compra um
## Sedan Smoke Way da base (entra e sai igual os outros carros da
## cidade) e melhora o motor quando a grana sobrar. O carro renasce na
## vaga toda vez que o jogo abre.

const PRECO_CARRO := 800
const PRECO_MOTOR := 400
const PRECO_SOM := 250
const GORJETA_SOM := 20
const FORCA_MOTOR_PADRAO := 40.0
const FORCA_MOTOR_TURBO := 65.0
const CAMINHO_SEDAN := "res://scenes/Sedan.tscn"
const PRECO_LITRO := 2
const PRECO_PECAS := {"suspensao": 300, "freios": 250, "transmissao": 350}

static var carro_comprado := false
static var motor_aprimorado := false
static var som_instalado := false
static var pecas_adicionais := {}

static var _carro_na_vaga: Node3D = null

var _player_perto := false
var _painel: PanelContainer
var _prompt: Label
var _botao: Button
var _botao_carro: Button
var _botao_motor: Button
var _botao_som: Button
var _botao_bomba: Button
var _botao_galao: Button
var _botoes_pecas := {}

func _ready() -> void:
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

	var totem := Label3D.new()
	totem.text = "GARAGEM DO LEVI"
	totem.font_size = 64
	totem.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	totem.position.y = 2.8
	add_child(totem)

	var vaga := MeshInstance3D.new()
	var piso := BoxMesh.new()
	piso.size = Vector3(3.5, 0.05, 5.5)
	vaga.mesh = piso
	vaga.position.x = 4.0
	add_child(vaga)

	_montar_hud()
	_recolocar_carro()

func _montar_hud() -> void:
	var hud := CanvasLayer.new()
	hud.layer = 47
	add_child(hud)

	_prompt = Label.new()
	_prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_prompt.add_theme_font_size_override("font_size", 24)
	_prompt.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	_prompt.offset_top = -160.0
	_prompt.offset_bottom = -120.0
	_prompt.visible = false
	hud.add_child(_prompt)

	_botao = Button.new()
	_botao.text = "GARAGEM"
	_botao.add_theme_font_size_override("font_size", 28)
	_botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao.offset_top = -110.0
	_botao.offset_bottom = -50.0
	_botao.visible = false
	_botao.pressed.connect(_alternar_painel)
	hud.add_child(_botao)

	_painel = PanelContainer.new()
	_painel.set_anchors_preset(Control.PRESET_CENTER)
	_painel.visible = false
	hud.add_child(_painel)
	var caixa := VBoxContainer.new()
	_painel.add_child(caixa)
	_botao_carro = Button.new()
	_botao_carro.pressed.connect(_comprar_carro)
	caixa.add_child(_botao_carro)
	_botao_motor = Button.new()
	_botao_motor.pressed.connect(_melhorar_motor)
	caixa.add_child(_botao_motor)
	_botao_som = Button.new()
	_botao_som.pressed.connect(_instalar_som)
	caixa.add_child(_botao_som)
	_botao_bomba = Button.new()
	_botao_bomba.pressed.connect(_abastecer_bomba)
	caixa.add_child(_botao_bomba)
	_botao_galao = Button.new()
	_botao_galao.pressed.connect(_abastecer_galao)
	caixa.add_child(_botao_galao)
	for peca in PRECO_PECAS:
		var botao_peca := Button.new()
		botao_peca.pressed.connect(_comprar_peca.bind(peca))
		caixa.add_child(botao_peca)
		_botoes_pecas[peca] = botao_peca
	var fechar := Button.new()
	fechar.text = "fechar"
	fechar.pressed.connect(_alternar_painel)
	caixa.add_child(fechar)

func _entrou(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = true
		_prompt.text = "A vaga e tua. Ninguem encosta no carro do Smoke Way."
		_prompt.visible = true
		_botao.visible = true

func _saiu(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = false
		_prompt.visible = false
		_botao.visible = false
		_painel.visible = false

func _alternar_painel() -> void:
	_painel.visible = not _painel.visible and _player_perto
	if _painel.visible:
		_atualizar_painel()

func _atualizar_painel() -> void:
	_botao_carro.text = "COMPRAR SEDAN (R$ %d)" % PRECO_CARRO
	_botao_carro.disabled = carro_comprado or Grana.grana < PRECO_CARRO
	_botao_motor.text = "MOTOR TURBO (R$ %d)" % PRECO_MOTOR
	_botao_motor.disabled = not carro_comprado or motor_aprimorado or Grana.grana < PRECO_MOTOR
	_botao_som.text = "SOM DO SET (R$ %d) — gorjeta na venda" % PRECO_SOM
	_botao_som.disabled = not carro_comprado or som_instalado or Grana.grana < PRECO_SOM
	_botao_bomba.text = "BOMBA: 20 L (R$ %d)" % (Veiculos.LITROS_POR_GALAO * PRECO_LITRO)
	_botao_bomba.disabled = not carro_comprado or _carro_na_vaga == null or Grana.grana < Veiculos.LITROS_POR_GALAO * PRECO_LITRO
	_botao_galao.text = "GALÃO: combustivel x%d" % int(SmokeNPC.inventario.get("combustivel", 0))
	_botao_galao.disabled = not carro_comprado or _carro_na_vaga == null or int(SmokeNPC.inventario.get("combustivel", 0)) <= 0
	for peca in _botoes_pecas:
		var botao_peca: Button = _botoes_pecas[peca]
		botao_peca.text = "%s (R$ %d)" % [str(peca).to_upper(), PRECO_PECAS[peca]]
		botao_peca.disabled = not carro_comprado or bool(pecas_adicionais.get(peca, false)) or _carro_na_vaga == null or Grana.grana < PRECO_PECAS[peca]

func _comprar_carro() -> void:
	if carro_comprado or not Grana.gastar(PRECO_CARRO):
		return
	carro_comprado = true
	Grana.adicionar(CalotaDoSedan.rebate()) # Fatia 295: as calotas cromadas rendem o rebate do cambista
	Grana.adicionar(AssoalhoDaGaragem.desconto_borracheiro()) # Fatia 418: o assoalho de borracha rende o desconto do borracheiro
	_recolocar_carro()
	_atualizar_painel()

func _melhorar_motor() -> void:
	if not carro_comprado or motor_aprimorado or not Grana.gastar(PRECO_MOTOR):
		return
	motor_aprimorado = true
	Grana.adicionar(EmbreagemDoNitro.desconto()) # Fatia 296: a embreagem de cerâmica rende o desconto do mecânico
	Grana.adicionar(VelaDoMotor.gorjeta_vela()) # Fatia 447: o jogo de velas rende a gorjeta do arranque redondo
	if _carro_na_vaga != null and "engine_force_value" in _carro_na_vaga:
		_carro_na_vaga.engine_force_value = KitDoNitro.forca_motor()
	if _carro_na_vaga != null:
		_aplicar_tunagem(_carro_na_vaga)
	_atualizar_painel()

func _comprar_peca(peca: String) -> void:
	if not PRECO_PECAS.has(peca) or not carro_comprado or bool(pecas_adicionais.get(peca, false)):
		return
	if not Grana.gastar(int(PRECO_PECAS[peca])):
		return
	pecas_adicionais[peca] = true
	if _carro_na_vaga != null:
		_aplicar_tunagem(_carro_na_vaga)
	_atualizar_painel()

func _abastecer_bomba() -> void:
	if not carro_comprado or _carro_na_vaga == null:
		return
	var atual := float(_carro_na_vaga.get("combustivel"))
	var capacidade := Veiculos.capacidade_tanque(str(_carro_na_vaga.get("model_hash")))
	var litros := minf(Veiculos.LITROS_POR_GALAO, capacidade - atual)
	if litros <= 0.0:
		return
	var custo := ceili(litros * PRECO_LITRO)
	if not Grana.gastar(custo):
		return
	_carro_na_vaga.abastecer_na_bomba(litros)
	_atualizar_painel()

func _abastecer_galao() -> void:
	if not carro_comprado or _carro_na_vaga == null:
		return
	if _carro_na_vaga.abastecer_com_galao(SmokeNPC.inventario) > 0.0:
		_atualizar_painel()

func _instalar_som() -> void:
	if not carro_comprado or som_instalado or not Grana.gastar(PRECO_SOM):
		return
	som_instalado = true
	Grana.adicionar(TampaDaCaixaSom.bonus_som()) # Fatia 278: a tampa da caixa rende o bônus do fornecedor
	Grana.adicionar(CapotaDoSom.gratidao_lojista()) # Fatia 313: a capota de vinil rende a gratidão do lojista
	Grana.adicionar(AntenaDoSom.gorjeta_antena()) # Fatia 467: a antena do som rende a gorjeta da antena firme
	Grana.adicionar(CeraDaCarroceria.gorjeta_cera()) # Fatia 495: a cera da carroceria rende a gorjeta do reflexo na lua
	Grana.adicionar(VentosaDoPainel.gorjeta_ventosa()) # Fatia 522: a ventosa do painel rende a gorjeta do GPS na altura do olho
	Grana.adicionar(VentiladorDaGaragem.gorjeta_ventilador()) # Fatia 535: o ventilador da garagem rende a gorjeta do cliente no frescor
	Grana.adicionar(MangueiraDaGaragem.gorjeta_mangueira()) # Fatia 548: a mangueira rende a gorjeta do carro enxaguado sem ponto de poeira
	_atualizar_painel()

func _aplicar_tunagem(carro: Node3D) -> void:
	if motor_aprimorado and "engine_force_value" in carro:
		carro.engine_force_value = KitDoNitro.forca_motor()
	if "tunagem" in carro:
		if motor_aprimorado:
			carro.tunagem["motor"] = true
			carro.tunagem["turbo"] = true
		for peca in pecas_adicionais:
			if bool(pecas_adicionais[peca]):
				carro.tunagem[peca] = true
		Veiculos.registrar_estado(str(carro.get("estado_id")), carro)

func _recolocar_carro() -> void:
	if not carro_comprado:
		return
	if _carro_na_vaga != null and is_instance_valid(_carro_na_vaga):
		_aplicar_tunagem(_carro_na_vaga)
		return
	var cena: PackedScene = load(CAMINHO_SEDAN)
	if cena == null:
		return
	var carro: Node3D = cena.instantiate()
	carro.set("model_hash", "sedan")
	carro.set("estado_id", "garagem_sedan")
	carro.set("is_npc", false)
	var vaga := global_position + Vector3(4.0, 0.6, 0.0)
	carro.position = vaga
	get_tree().current_scene.add_child(carro)
	_carro_na_vaga = carro
	if motor_aprimorado and "engine_force_value" in carro:
		carro.engine_force_value = KitDoNitro.forca_motor()
	_aplicar_tunagem(carro)
