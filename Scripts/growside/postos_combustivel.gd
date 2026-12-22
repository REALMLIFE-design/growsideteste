extends Node3D
class_name PostosDeCombustivel

const POSICOES := [Vector3(18.0, 0.0, 18.0), Vector3(-32.0, 0.0, 12.0), Vector3(42.0, 0.0, -28.0)]
const PRECO_LITRO := 2
const DISTANCIA := 7.0

var _painel: PanelContainer
var _rotulo: Label
var _botao_bomba: Button
var _botao_galao: Button
var _carro_selecionado: Node3D = null

func _ready() -> void:
	for posicao in POSICOES:
		_criar_posto(posicao)
	_montar_hud()

func _criar_posto(posicao: Vector3) -> void:
	var posto := Node3D.new()
	posto.position = posicao
	add_child(posto)
	var base := MeshInstance3D.new()
	var forma := BoxMesh.new()
	forma.size = Vector3(0.8, 1.8, 0.8)
	base.mesh = forma
	base.position.y = 0.9
	posto.add_child(base)
	var rotulo := Label3D.new()
	rotulo.text = "POSTO\nCOMBUSTIVEL"
	rotulo.font_size = 48
	rotulo.position.y = 2.4
	rotulo.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	posto.add_child(rotulo)

func _montar_hud() -> void:
	var hud := CanvasLayer.new()
	hud.layer = 48
	add_child(hud)
	_painel = PanelContainer.new()
	_painel.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_painel.offset_left = -310.0
	_painel.offset_right = 310.0
	_painel.offset_top = -190.0
	_painel.offset_bottom = -70.0
	_painel.visible = false
	hud.add_child(_painel)
	var caixa := VBoxContainer.new()
	_painel.add_child(caixa)
	_rotulo = Label.new()
	_rotulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_rotulo.add_theme_font_size_override("font_size", 20)
	caixa.add_child(_rotulo)
	_botao_bomba = Button.new()
	_botao_bomba.pressed.connect(_abastecer_bomba)
	caixa.add_child(_botao_bomba)
	_botao_galao = Button.new()
	_botao_galao.pressed.connect(_abastecer_galao)
	caixa.add_child(_botao_galao)

func _process(_delta: float) -> void:
	var referencia := _referencia()
	if referencia == null:
		_painel.visible = false
		_carro_selecionado = null
		return
	var menor := DISTANCIA
	var posto_encontrado := false
	for posicao in POSICOES:
		if referencia.global_position.distance_to(to_global(posicao)) <= menor:
			menor = referencia.global_position.distance_to(to_global(posicao))
			posto_encontrado = true
	_painel.visible = posto_encontrado
	if not posto_encontrado:
		_carro_selecionado = null
		return
	_carro_selecionado = _carro_perto(referencia)
	if _carro_selecionado == null:
		_rotulo.text = "POSTO DE COMBUSTIVEL — ENTRE EM UM CARRO"
		_botao_bomba.disabled = true
		_botao_galao.disabled = true
		return
	var atual := float(_carro_selecionado.get("combustivel"))
	var capacidade := Veiculos.capacidade_tanque(str(_carro_selecionado.get("model_hash")))
	_rotulo.text = "TANQUE %.1f / %.1f L | %s" % [atual, capacidade, _carro_selecionado.categoria()]
	var litros := minf(Veiculos.LITROS_POR_GALAO, capacidade - atual)
	_botao_bomba.text = "BOMBA: %.1f L (R$ %d)" % [litros, ceili(litros * PRECO_LITRO)]
	_botao_bomba.disabled = litros <= 0.0 or Grana.grana < ceili(litros * PRECO_LITRO)
	_botao_galao.text = "GALÃO: combustivel x%d" % int(SmokeNPC.inventario.get("combustivel", 0))
	_botao_galao.disabled = litros <= 0.0 or int(SmokeNPC.inventario.get("combustivel", 0)) <= 0

func _referencia() -> Node3D:
	if is_instance_valid(Veiculos.carro_ativo):
		return Veiculos.carro_ativo as Node3D
	var player := get_tree().get_first_node_in_group("Player")
	return player as Node3D

func _carro_perto(referencia: Node3D) -> Node3D:
	if is_instance_valid(Veiculos.carro_ativo):
		return Veiculos.carro_ativo as Node3D
	var menor := 9.0
	var encontrado: Node3D = null
	for veiculo in get_tree().get_nodes_in_group("vehicles"):
		if veiculo is Node3D:
			var distancia: float = veiculo.global_position.distance_to(referencia.global_position)
			if distancia <= menor:
				menor = distancia
				encontrado = veiculo as Node3D
	return encontrado

func _abastecer_bomba() -> void:
	if _carro_selecionado == null:
		return
	var atual := float(_carro_selecionado.get("combustivel"))
	var capacidade := Veiculos.capacidade_tanque(str(_carro_selecionado.get("model_hash")))
	var litros := minf(Veiculos.LITROS_POR_GALAO, capacidade - atual)
	if litros <= 0.0:
		return
	var custo := ceili(litros * PRECO_LITRO)
	if not Grana.gastar(custo):
		return
	_carro_selecionado.abastecer_na_bomba(litros)

func _abastecer_galao() -> void:
	if _carro_selecionado != null:
		_carro_selecionado.abastecer_com_galao(SmokeNPC.inventario)
