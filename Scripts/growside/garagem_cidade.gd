extends Node3D
class_name GaragemDaCidade

const DONOS := ["Connor", "Levi", "Dylan"]
const CALOR_ROUBO := 8.0
const PERCENTUAL_GRANA_SUJA := 0.35
const CARROS := {
	"connor_hatchback": {"dono": "Connor", "nome": "Hatchback do Connor", "modelo": "hatchback", "cena": "res://scenes/Hatchback.tscn", "preco": 900},
	"connor_sedan": {"dono": "Connor", "nome": "Sedan do Connor", "modelo": "sedan", "cena": "res://scenes/Sedan.tscn", "preco": 1200},
	"connor_stationwagon": {"dono": "Connor", "nome": "Stationwagon do Connor", "modelo": "stationwagon", "cena": "res://scenes/Stationwagon.tscn", "preco": 1600},
	"levi_hatchback": {"dono": "Levi", "nome": "Hatchback do Levi", "modelo": "hatchback", "cena": "res://scenes/Hatchback.tscn", "preco": 800},
	"levi_sedan": {"dono": "Levi", "nome": "Sedan do Levi", "modelo": "sedan", "cena": "res://scenes/Sedan.tscn", "preco": 1100},
	"levi_taxi": {"dono": "Levi", "nome": "Taxi do Levi", "modelo": "taxi", "cena": "res://scenes/Taxi.tscn", "preco": 1000},
	"dylan_sedan": {"dono": "Dylan", "nome": "Sedan do Dylan", "modelo": "sedan", "cena": "res://scenes/Sedan.tscn", "preco": 1300},
	"dylan_stationwagon": {"dono": "Dylan", "nome": "Stationwagon do Dylan", "modelo": "stationwagon", "cena": "res://scenes/Stationwagon.tscn", "preco": 1700},
	"dylan_taxi": {"dono": "Dylan", "nome": "Taxi do Dylan", "modelo": "taxi", "cena": "res://scenes/Taxi.tscn", "preco": 1100},
	"connor_sport": {"dono": "Connor", "nome": "Esportivo do Connor", "modelo": "sport", "cena": "res://scenes/SportScar.tscn", "preco": 2400, "cor": "#d32f2f"},
	"levi_sport": {"dono": "Levi", "nome": "Esportivo do Levi", "modelo": "sport", "cena": "res://scenes/SportScar.tscn", "preco": 2600, "cor": "#eeeeee"},
	"dylan_sport": {"dono": "Dylan", "nome": "Esportivo do Dylan", "modelo": "sport", "cena": "res://scenes/SportScar.tscn", "preco": 2800, "cor": "#1976d2"},
}

static var comprados := {}
static var roubados := {}
static var mensagem := ""

var _rotulo: Label
var _opcoes: OptionButton
var _botao_comprar: Button
var _botao_roubar: Button
var _carros_na_vaga := {}
var _tick_ui := 0.0

static func carros_do_dono(dono: String) -> Array:
	var resultado: Array = []
	for carro_id in CARROS:
		if str(CARROS[carro_id]["dono"]) == dono:
			resultado.append(carro_id)
	return resultado

static func possui(carro_id: String) -> bool:
	return comprados.has(carro_id) or roubados.has(carro_id)

static func comprar_carro(carro_id: String) -> bool:
	if not CARROS.has(carro_id) or possui(carro_id):
		return false
	if not Grana.gastar(int(CARROS[carro_id]["preco"])):
		return false
	comprados[carro_id] = true
	mensagem = "%s comprado na garage." % CARROS[carro_id]["nome"]
	return true

static func roubar_carro(carro_id: String) -> bool:
	if not CARROS.has(carro_id) or possui(carro_id):
		return false
	roubados[carro_id] = true
	var valor := maxi(1, int(round(float(CARROS[carro_id]["preco"]) * PERCENTUAL_GRANA_SUJA)))
	Grana.grana_suja += valor
	Calor.adicionar(CALOR_ROUBO)
	mensagem = "%s roubado na rua: +R$ %d sujos e +%.1f de Calor." % [CARROS[carro_id]["nome"], valor, CALOR_ROUBO]
	return true

static func estado_save() -> Dictionary:
	return {
		"comprados": comprados.duplicate(true),
		"roubados": roubados.duplicate(true),
	}

static func carregar_save(valor: Variant) -> void:
	GaragemDaCidade.comprados.clear()
	GaragemDaCidade.roubados.clear()
	if typeof(valor) != TYPE_DICTIONARY:
		return
	var salvo_comprados: Variant = valor.get("comprados", {})
	if typeof(salvo_comprados) == TYPE_DICTIONARY:
		for carro_id in salvo_comprados:
			if CARROS.has(str(carro_id)) and bool(salvo_comprados[carro_id]):
				GaragemDaCidade.comprados[str(carro_id)] = true
	var salvo_roubados: Variant = valor.get("roubados", {})
	if typeof(salvo_roubados) == TYPE_DICTIONARY:
		for carro_id in salvo_roubados:
			var id := str(carro_id)
			if CARROS.has(id) and bool(salvo_roubados[carro_id]) and not GaragemDaCidade.comprados.has(id):
				GaragemDaCidade.roubados[id] = true

func _ready() -> void:
	_montar_painel()
	call_deferred("_recolocar_carros")
	_atualizar_painel()

func _process(delta: float) -> void:
	_tick_ui += delta
	if _tick_ui < 0.5:
		return
	_tick_ui = 0.0
	_recolocar_carros()
	_atualizar_painel()

func _montar_painel() -> void:
	var hud := CanvasLayer.new()
	hud.layer = 70
	add_child(hud)
	var painel := PanelContainer.new()
	painel.set_anchors_preset(Control.PRESET_CENTER_RIGHT)
	painel.offset_left = -430.0
	painel.offset_right = -18.0
	painel.offset_top = -230.0
	painel.offset_bottom = 230.0
	hud.add_child(painel)
	var caixa := VBoxContainer.new()
	painel.add_child(caixa)
	_rotulo = Label.new()
	_rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_rotulo.add_theme_font_size_override("font_size", 17)
	caixa.add_child(_rotulo)
	_opcoes = OptionButton.new()
	for carro_id in CARROS:
		var dados: Dictionary = CARROS[carro_id]
		_opcoes.add_item("%s — %s (R$ %d)" % [dados["dono"], dados["nome"], int(dados["preco"])])
		_opcoes.set_item_metadata(_opcoes.item_count - 1, carro_id)
	caixa.add_child(_opcoes)
	_botao_comprar = Button.new()
	_botao_comprar.pressed.connect(_comprar_selecionado)
	caixa.add_child(_botao_comprar)
	_botao_roubar = Button.new()
	_botao_roubar.text = "ROUBAR NA RUA — grana suja e Calor"
	_botao_roubar.pressed.connect(_roubar_selecionado)
	caixa.add_child(_botao_roubar)
	var totem := Label3D.new()
	totem.text = "GARAGEM DA CIDADE\nCONNOR | LEVI | DYLAN"
	totem.font_size = 48
	totem.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	totem.position.y = 3.0
	add_child(totem)

func _carro_selecionado() -> String:
	if _opcoes == null or _opcoes.selected < 0:
		return ""
	return str(_opcoes.get_item_metadata(_opcoes.selected))

func _comprar_selecionado() -> void:
	var carro_id := _carro_selecionado()
	if comprar_carro(carro_id):
		_recolocar_carro(carro_id)
	_atualizar_painel()

func _roubar_selecionado() -> void:
	var carro_id := _carro_selecionado()
	if roubar_carro(carro_id):
		_recolocar_carro(carro_id)
	_atualizar_painel()

func _recolocar_carros() -> void:
	if not is_inside_tree() or get_tree().current_scene == null:
		return
	for carro_id in _carros_na_vaga.keys():
		if not possui(str(carro_id)):
			var carro_velho = _carros_na_vaga[carro_id]
			if is_instance_valid(carro_velho):
				carro_velho.queue_free()
			_carros_na_vaga.erase(carro_id)
	for carro_id in CARROS:
		if not possui(str(carro_id)):
			continue
		if _carros_na_vaga.has(carro_id) and is_instance_valid(_carros_na_vaga[carro_id]):
			continue
		_recolocar_carro(str(carro_id))

func _recolocar_carro(carro_id: String) -> void:
	if not CARROS.has(carro_id) or not possui(carro_id):
		return
	if not is_inside_tree() or get_tree().current_scene == null:
		return
	if _carros_na_vaga.has(carro_id) and is_instance_valid(_carros_na_vaga[carro_id]):
		return
	var dados: Dictionary = CARROS[carro_id]
	var cena: PackedScene = load(str(dados["cena"]))
	if cena == null:
		return
	var carro: Node3D = cena.instantiate()
	carro.set("model_hash", str(dados["modelo"]))
	carro.set("estado_id", "garagem_cidade_" + carro_id)
	carro.set("is_npc", false)
	if dados.has("cor"):
		carro.set_meta("accent_color", str(dados["cor"]))
	get_tree().current_scene.add_child(carro)
	var indice := _carros_na_vaga.size()
	carro.global_position = global_position + Vector3(4.0 + float(indice % 3) * 4.0, 0.6, floori(float(indice) / 3.0) * 6.0)
	_carros_na_vaga[carro_id] = carro

func _atualizar_painel() -> void:
	if _rotulo == null:
		return
	var linhas: Array[String] = []
	linhas.append("GARAGEM DA CIDADE | COMPRA E ROUBO DE RUA")
	for dono in DONOS:
		linhas.append("%s: %d carros" % [dono, carros_do_dono(dono).size()])
	linhas.append("Comprados: %d | Roubados: %d" % [comprados.size(), roubados.size()])
	var carro_id := _carro_selecionado()
	var dados: Dictionary = CARROS.get(carro_id, {})
	if not dados.is_empty():
		linhas.append("Selecionado: %s | %s" % [dados["nome"], Veiculos.categoria_modelo(str(dados["modelo"]))])
	if mensagem != "":
		linhas.append(mensagem)
	_rotulo.text = "\n".join(linhas)
	var preco := int(dados.get("preco", 0))
	var ja_possui := possui(carro_id)
	_botao_comprar.text = "COMPRAR %s (R$ %d)" % [str(dados.get("nome", "carro")), preco]
	_botao_comprar.disabled = carro_id.is_empty() or ja_possui or Grana.grana < preco
	_botao_roubar.disabled = carro_id.is_empty() or ja_possui
