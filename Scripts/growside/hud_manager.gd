extends Node
## Organiza os paineis dos sistemas do GROWSIDE.
##
## Varios sistemas (clube da luta, leilao, garagem, contratos...) criam o
## proprio painel sempre visivel, um por cima do outro. Aqui cada sistema
## vira um botao em uma doca lateral: os paineis comecam escondidos e o
## jogador abre um por vez quando quiser.

const CAMADA_DOCA := 95

## Script do sistema -> nome amigavel no botao da doca.
const SISTEMAS := {
	"res://Scripts/growside/clube_da_luta.gd": "Clube da Luta",
	"res://Scripts/growside/leiloes_da_cidade.gd": "Leilao",
	"res://Scripts/growside/garagem_cidade.gd": "Garagem",
	"res://Scripts/growside/contratos_ilegais.gd": "Contratos",
	"res://Scripts/growside/campanha.gd": "Campanha",
	"res://Scripts/growside/temporadas.gd": "Temporadas",
	"res://Scripts/growside/hierarquia_chefaos.gd": "Chefoes",
	"res://Scripts/growside/investigacao.gd": "Investigacao",
	"res://Scripts/growside/corridas_ilegais.gd": "Corridas",
	"res://Scripts/growside/guerra_faccao.gd": "Guerra de Faccao",
	"res://Scripts/growside/desafios.gd": "Desafios",
	"res://Scripts/growside/elenco.gd": "Elenco",
	"res://Scripts/growside/area_entry.gd": "Areas",
	"res://Scripts/growside/dicas.gd": "Dicas",
	"res://Scripts/growside/cidade_viva.gd": "Cidade Viva",
	"res://Scripts/growside/calor.gd": "Calor",
	"res://Scripts/growside/placas.gd": "Placas",
	"res://Scripts/growside/smoke_npc.gd": "Fumaca",
}

var _entradas: Array[Dictionary] = []
var _doca: CanvasLayer
var _botao_doca: Button
var _lista: VBoxContainer
var _aberta := false
var _painel_atual: CanvasLayer
var _cena_processada: Node
var _processando := false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

func _process(_delta: float) -> void:
	var cena := get_tree().current_scene
	if cena != null and cena != _cena_processada and not _processando:
		_processar_cena(cena)

func _processar_cena(cena: Node) -> void:
	_processando = true
	_cena_processada = cena
	_painel_atual = null
	_entradas.clear()
	# Espera dois quadros para todo mundo terminar o _ready e montar seus HUDs.
	await get_tree().process_frame
	await get_tree().process_frame
	if not is_instance_valid(cena) or get_tree().current_scene != cena:
		_processando = false
		return
	_coletar_paineis(cena)
	_montar_doca()
	_processando = false

func _coletar_paineis(cena: Node) -> void:
	var pilha: Array[Node] = [cena]
	while not pilha.is_empty():
		var no: Node = pilha.pop_back()
		for filho in no.get_children():
			pilha.append(filho)
			if not (filho is CanvasLayer):
				continue
			var dono := filho.get_parent()
			if dono == null:
				continue
			var script: Script = dono.get_script() as Script
			if script == null:
				continue
			var caminho := script.resource_path
			if not SISTEMAS.has(caminho):
				continue
			var camada := filho as CanvasLayer
			camada.visible = false
			_entradas.append({"nome": SISTEMAS[caminho], "camada": camada})

func _montar_doca() -> void:
	if _doca == null:
		_doca = CanvasLayer.new()
		_doca.layer = CAMADA_DOCA
		add_child(_doca)

		_botao_doca = Button.new()
		_botao_doca.text = "MENU ▸"
		_botao_doca.set_anchors_preset(Control.PRESET_TOP_RIGHT)
		_botao_doca.offset_left = -128.0
		_botao_doca.offset_top = 16.0
		_botao_doca.offset_right = -16.0
		_botao_doca.offset_bottom = 56.0
		_botao_doca.pressed.connect(_alternar_doca)
		_doca.add_child(_botao_doca)

	var painel: PanelContainer = _doca.get_node_or_null("Lista")
	if painel == null:
		painel = PanelContainer.new()
		painel.name = "Lista"
		painel.set_anchors_preset(Control.PRESET_TOP_RIGHT)
		painel.offset_left = -260.0
		painel.offset_top = 64.0
		painel.offset_right = -16.0
		painel.offset_bottom = 64.0
		_doca.add_child(painel)
		var rolagem := ScrollContainer.new()
		rolagem.custom_minimum_size = Vector2(228, 320)
		painel.add_child(rolagem)
		_lista = VBoxContainer.new()
		_lista.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		rolagem.add_child(_lista)

	for filho in _lista.get_children():
		filho.queue_free()
	_aberta = false
	painel.visible = false
	_botao_doca.visible = not _entradas.is_empty()

	for entrada in _entradas:
		var b := Button.new()
		b.text = str(entrada["nome"])
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.toggle_mode = true
		b.pressed.connect(_alternar_painel.bind(entrada, b))
		_lista.add_child(b)

func _alternar_doca() -> void:
	_aberta = not _aberta
	var painel := _doca.get_node_or_null("Lista") as PanelContainer
	if painel != null:
		painel.visible = _aberta
	_botao_doca.text = "MENU ▾" if _aberta else "MENU ▸"

func _alternar_painel(entrada: Dictionary, botao: Button) -> void:
	var camada: CanvasLayer = entrada["camada"]
	if not is_instance_valid(camada):
		return
	if _painel_atual != null and _painel_atual != camada and is_instance_valid(_painel_atual):
		_painel_atual.visible = false
	if _painel_atual == camada and camada.visible:
		camada.visible = false
		_painel_atual = null
		botao.button_pressed = false
	else:
		camada.visible = true
		_painel_atual = camada
		botao.button_pressed = true
