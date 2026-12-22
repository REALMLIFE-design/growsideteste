extends Node
class_name Investigacao

const DURACAO_VESTIGIO := 180.0
const DISTANCIA_COLETA := 6.0
const KITS := {
	1: {"nome": "Kit Básico", "preco": 200, "alivio_calor": 8.0},
	2: {"nome": "Kit Perícia", "preco": 500, "alivio_calor": 16.0},
}

static var vestigios := {}
static var kit_nivel := 0
static var proximo_id := 1

var _painel: PanelContainer
var _rotulo: Label
var _opcoes: OptionButton
var _botao_coletar: Button
var _botao_analisar: Button
var _botao_kit: Button
var _tick_ui := 0.0
var _ultimo_resultado := ""

static func posicao_jogador() -> Vector3:
	var tree := Engine.get_main_loop() as SceneTree
	if tree == null:
		return Vector3.ZERO
	var player := tree.get_first_node_in_group("Player")
	if player is Node3D:
		return player.global_position
	return Vector3.ZERO

static func registrar_roubo_atm(posicao: Vector3 = Vector3.ZERO) -> Dictionary:
	if posicao == Vector3.ZERO:
		posicao = posicao_jogador()
	var id := "atm_%d" % proximo_id
	proximo_id += 1
	vestigios[id] = {
		"posicao": [posicao.x, posicao.y, posicao.z],
		"tempo": DURACAO_VESTIGIO,
		"coletado": false,
		"analisado": false,
	}
	return vestigios[id].duplicate(true)

static func atualizar(delta: float) -> void:
	for id in vestigios.keys():
		var item: Dictionary = vestigios[id]
		item["tempo"] = float(item.get("tempo", 0.0)) - maxf(delta, 0.0)
		if float(item["tempo"]) <= 0.0:
			vestigios.erase(id)

static func kit_nome() -> String:
	if not KITS.has(kit_nivel):
		return "Sem kit"
	return str(KITS[kit_nivel]["nome"])

static func comprar_kit() -> bool:
	var proximo := kit_nivel + 1
	if not KITS.has(proximo):
		return false
	if not Grana.gastar(int(KITS[proximo]["preco"])):
		return false
	kit_nivel = proximo
	return true

static func coletar_vestigio(id: String) -> bool:
	if kit_nivel <= 0 or not vestigios.has(id):
		return false
	var item: Dictionary = vestigios[id]
	if bool(item.get("coletado", false)):
		return false
	item["coletado"] = true
	return true

static func analisar_vestigio(id: String) -> Dictionary:
	if kit_nivel <= 0 or not vestigios.has(id):
		return {}
	var item: Dictionary = vestigios[id]
	if not bool(item.get("coletado", false)) or bool(item.get("analisado", false)):
		return {}
	item["analisado"] = true
	var alivio := float(KITS[kit_nivel]["alivio_calor"])
	Calor.nivel = maxf(0.0, Calor.nivel - alivio)
	return {"vestigio": id, "alivio_calor": alivio, "kit": kit_nome()}

static func _posicao_vestigio(item: Dictionary) -> Vector3:
	var posicao: Variant = item.get("posicao", [0.0, 0.0, 0.0])
	if typeof(posicao) == TYPE_ARRAY and posicao.size() == 3:
		return Vector3(float(posicao[0]), float(posicao[1]), float(posicao[2]))
	return Vector3.ZERO

static func estado_save() -> Dictionary:
	return {
		"vestigios": vestigios.duplicate(true),
		"kit_nivel": kit_nivel,
		"proximo_id": proximo_id,
	}

static func carregar_save(valor: Variant) -> void:
	vestigios.clear()
	kit_nivel = 0
	proximo_id = 1
	if typeof(valor) != TYPE_DICTIONARY:
		return
	kit_nivel = clampi(int(valor.get("kit_nivel", 0)), 0, KITS.size())
	proximo_id = maxi(int(valor.get("proximo_id", 1)), 1)
	var salvos: Variant = valor.get("vestigios", {})
	if typeof(salvos) != TYPE_DICTIONARY:
		return
	for id in salvos:
		var item: Variant = salvos[id]
		if typeof(item) != TYPE_DICTIONARY:
			continue
		var posicao: Variant = item.get("posicao", [])
		if typeof(posicao) != TYPE_ARRAY or posicao.size() != 3:
			continue
		vestigios[str(id)] = {
			"posicao": [float(posicao[0]), float(posicao[1]), float(posicao[2])],
			"tempo": clampf(float(item.get("tempo", DURACAO_VESTIGIO)), 0.0, DURACAO_VESTIGIO),
			"coletado": bool(item.get("coletado", false)),
			"analisado": bool(item.get("analisado", false)),
		}

func _ready() -> void:
	_montar_painel()
	_atualizar_painel()

func _montar_painel() -> void:
	var hud := CanvasLayer.new()
	hud.layer = 64
	add_child(hud)
	_painel = PanelContainer.new()
	_painel.set_anchors_preset(Control.PRESET_CENTER_LEFT)
	_painel.offset_left = 18.0
	_painel.offset_right = 438.0
	_painel.offset_top = -220.0
	_painel.offset_bottom = 220.0
	hud.add_child(_painel)
	var caixa := VBoxContainer.new()
	_painel.add_child(caixa)
	_rotulo = Label.new()
	_rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_rotulo.add_theme_font_size_override("font_size", 18)
	caixa.add_child(_rotulo)
	_opcoes = OptionButton.new()
	_opcoes.item_selected.connect(func(_indice: int) -> void: _atualizar_painel())
	caixa.add_child(_opcoes)
	_botao_coletar = Button.new()
	_botao_coletar.text = "COLETAR VESTÍGIO"
	_botao_coletar.pressed.connect(_coletar)
	caixa.add_child(_botao_coletar)
	_botao_analisar = Button.new()
	_botao_analisar.text = "ANALISAR COM KIT"
	_botao_analisar.pressed.connect(_analisar)
	caixa.add_child(_botao_analisar)
	_botao_kit = Button.new()
	_botao_kit.pressed.connect(_comprar_kit)
	caixa.add_child(_botao_kit)

func _process(delta: float) -> void:
	atualizar(delta)
	_tick_ui += delta
	if _tick_ui >= 0.5:
		_tick_ui = 0.0
		_atualizar_painel()

func _id_selecionado() -> String:
	if _opcoes == null or _opcoes.selected < 0:
		return ""
	return str(_opcoes.get_item_metadata(_opcoes.selected))

func _distancia(item: Dictionary) -> float:
	var player := get_tree().get_first_node_in_group("Player")
	if not player is Node3D:
		return 9999.0
	return player.global_position.distance_to(_posicao_vestigio(item))

func _atualizar_painel() -> void:
	if _rotulo == null:
		return
	var anterior := _id_selecionado()
	_opcoes.clear()
	var ids: Array = vestigios.keys()
	ids.sort()
	for indice in ids.size():
		var id := str(ids[indice])
		_opcoes.add_item(str(id))
		_opcoes.set_item_metadata(indice, id)
		if id == anterior:
			_opcoes.select(indice)
	if _opcoes.item_count > 0 and _opcoes.selected < 0:
		_opcoes.select(0)
	var id := _id_selecionado()
	var item := {}
	var distancia := 9999.0
	if not id.is_empty() and vestigios.has(id):
		item = vestigios[id]
		distancia = _distancia(item)
	var status := "sem vestígio"
	if not item.is_empty():
		status = "analisado" if bool(item.get("analisado", false)) else ("coletado" if bool(item.get("coletado", false)) else "no local")
	var texto := "PERÍCIA DA PATRULHA | %s | vestígios: %d" % [kit_nome(), ids.size()]
	texto += "\n%s | %s | %.1fs | distância %.1fm" % [id if not id.is_empty() else "-", status, float(item.get("tempo", 0.0)), distancia]
	if not _ultimo_resultado.is_empty():
		texto += "\n" + _ultimo_resultado
	_rotulo.text = texto
	_botao_coletar.disabled = item.is_empty() or kit_nivel <= 0 or bool(item.get("coletado", false)) or distancia > DISTANCIA_COLETA
	_botao_analisar.disabled = item.is_empty() or kit_nivel <= 0 or not bool(item.get("coletado", false)) or bool(item.get("analisado", false))
	var proximo := kit_nivel + 1
	var preco := int(KITS[proximo]["preco"]) if KITS.has(proximo) else 0
	_botao_kit.text = "KIT: %s" % kit_nome()
	if KITS.has(proximo):
		_botao_kit.text += " | UPGRADE R$ %d" % preco
	_botao_kit.disabled = not KITS.has(proximo) or Grana.grana < preco

func _coletar() -> void:
	var id := _id_selecionado()
	if id.is_empty():
		return
	if coletar_vestigio(id):
		_ultimo_resultado = "Vestígio coletado com sucesso."
	_atualizar_painel()

func _analisar() -> void:
	var id := _id_selecionado()
	if id.is_empty():
		return
	var resultado := analisar_vestigio(id)
	if not resultado.is_empty():
		_ultimo_resultado = "Análise concluída: -%d Calor." % int(resultado["alivio_calor"])
	_atualizar_painel()

func _comprar_kit() -> void:
	if comprar_kit():
		_ultimo_resultado = "Kit atualizado: %s." % kit_nome()
	_atualizar_painel()
