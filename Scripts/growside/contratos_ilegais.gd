extends Node
class_name ContratosIlegais

const MAX_ATIVOS := 3
const MOTOS_PROIBIDAS := true
const FUGA_OBRIGATORIA := true
const PORTES := {
	"pequeno": {"participantes_max": 2, "pagamento": 120, "calor": 4.0, "tempo": 60.0},
	"medio": {"participantes_max": 4, "pagamento": 220, "calor": 7.0, "tempo": 90.0},
	"grande": {"participantes_max": 6, "pagamento": 350, "calor": 10.0, "tempo": 120.0},
}

static var ativos := {}
static var concluidos := 0
static var proximo_id := 1

var _rotulo: Label
var _opcoes_porte: OptionButton
var _opcoes_contratos: OptionButton
var _opcoes_veiculos: OptionButton
var _botao_abrir: Button
var _botao_entrar: Button
var _botao_fuga: Button
var _botao_concluir: Button
var _botao_cancelar: Button
var _tick_ui := 0.0
var _ultimo_resultado := ""

static func abrir_porte(porte: String) -> String:
	if not PORTES.has(porte) or ativos.size() >= MAX_ATIVOS:
		return ""
	var id := "ilegal_%d" % proximo_id
	proximo_id += 1
	ativos[id] = {
		"porte": porte,
		"participantes": 1,
		"tempo": float(PORTES[porte]["tempo"]),
		"fuga_iniciada": false,
		"veiculo": "",
	}
	return id

static func entrar_participante(id: String) -> bool:
	if not ativos.has(id):
		return false
	var contrato: Dictionary = ativos[id]
	if bool(contrato.get("fuga_iniciada", false)):
		return false
	var maximo := int(PORTES[contrato["porte"]]["participantes_max"])
	if int(contrato["participantes"]) >= maximo:
		return false
	contrato["participantes"] = int(contrato["participantes"]) + 1
	return true

static func sair_participante(id: String) -> bool:
	if not ativos.has(id):
		return false
	var contrato: Dictionary = ativos[id]
	if bool(contrato.get("fuga_iniciada", false)) or int(contrato["participantes"]) <= 1:
		return false
	contrato["participantes"] = int(contrato["participantes"]) - 1
	return true

static func iniciar_fuga(id: String, modelo: String, eh_moto: bool) -> bool:
	if not ativos.has(id) or modelo.is_empty():
		return false
	var contrato: Dictionary = ativos[id]
	if bool(contrato.get("fuga_iniciada", false)) or int(contrato["participantes"]) <= 0:
		return false
	if MOTOS_PROIBIDAS and eh_moto:
		return false
	contrato["fuga_iniciada"] = true
	contrato["veiculo"] = modelo
	return true

static func concluir(id: String) -> int:
	if not ativos.has(id):
		return 0
	var contrato: Dictionary = ativos[id]
	if FUGA_OBRIGATORIA and not bool(contrato.get("fuga_iniciada", false)):
		return 0
	var porte := str(contrato["porte"])
	var pagamento := int(PORTES[porte]["pagamento"]) + (int(contrato["participantes"]) - 1) * 20
	Grana.grana_suja += pagamento
	Calor.adicionar(float(PORTES[porte]["calor"]))
	concluidos += 1
	ativos.erase(id)
	return pagamento

static func cancelar(id: String) -> void:
	ativos.erase(id)

static func atualizar(delta: float) -> void:
	for id in ativos.keys():
		var contrato: Dictionary = ativos[id]
		contrato["tempo"] = float(contrato.get("tempo", 0.0)) - maxf(delta, 0.0)
		if float(contrato["tempo"]) <= 0.0:
			ativos.erase(id)

static func estado_save() -> Dictionary:
	return {
		"ativos": ativos.duplicate(true),
		"concluidos": concluidos,
		"proximo_id": proximo_id,
	}

static func carregar_save(valor: Variant) -> void:
	ativos.clear()
	concluidos = 0
	proximo_id = 1
	if typeof(valor) != TYPE_DICTIONARY:
		return
	concluidos = maxi(int(valor.get("concluidos", 0)), 0)
	proximo_id = maxi(int(valor.get("proximo_id", 1)), 1)
	var salvos: Variant = valor.get("ativos", {})
	if typeof(salvos) != TYPE_DICTIONARY:
		return
	for id in salvos:
		var item: Variant = salvos[id]
		if typeof(item) != TYPE_DICTIONARY:
			continue
		var porte := str(item.get("porte", "pequeno"))
		if not PORTES.has(porte):
			continue
		var maximo := int(PORTES[porte]["participantes_max"])
		var tempo := clampf(float(item.get("tempo", PORTES[porte]["tempo"])), 0.0, float(PORTES[porte]["tempo"]))
		if tempo <= 0.0:
			continue
		ativos[str(id)] = {
			"porte": porte,
			"participantes": clampi(int(item.get("participantes", 1)), 1, maximo),
			"tempo": tempo,
			"fuga_iniciada": bool(item.get("fuga_iniciada", false)),
			"veiculo": str(item.get("veiculo", "")),
		}

func _ready() -> void:
	_montar_painel()
	_atualizar_painel()

func _montar_painel() -> void:
	var hud := CanvasLayer.new()
	hud.layer = 65
	add_child(hud)
	var painel := PanelContainer.new()
	painel.set_anchors_preset(Control.PRESET_CENTER_RIGHT)
	painel.offset_left = -430.0
	painel.offset_right = -18.0
	painel.offset_top = -250.0
	painel.offset_bottom = 250.0
	hud.add_child(painel)
	var caixa := VBoxContainer.new()
	painel.add_child(caixa)
	_rotulo = Label.new()
	_rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_rotulo.add_theme_font_size_override("font_size", 17)
	caixa.add_child(_rotulo)
	_opcoes_porte = OptionButton.new()
	for porte in PORTES:
		_opcoes_porte.add_item(str(porte).to_upper())
		_opcoes_porte.set_item_metadata(_opcoes_porte.item_count - 1, porte)
	caixa.add_child(_opcoes_porte)
	_botao_abrir = Button.new()
	_botao_abrir.text = "ABRIR CONTRATO"
	_botao_abrir.pressed.connect(_abrir)
	caixa.add_child(_botao_abrir)
	_opcoes_contratos = OptionButton.new()
	_opcoes_contratos.item_selected.connect(func(_indice: int) -> void: _atualizar_painel())
	caixa.add_child(_opcoes_contratos)
	_botao_entrar = Button.new()
	_botao_entrar.text = "ENTRAR NO GRUPO"
	_botao_entrar.pressed.connect(_entrar)
	caixa.add_child(_botao_entrar)
	_opcoes_veiculos = OptionButton.new()
	for veiculo in [["sedan", false], ["hatchback", false], ["stationwagon", false], ["moto", true]]:
		_opcoes_veiculos.add_item(str(veiculo[0]).to_upper())
		_opcoes_veiculos.set_item_metadata(_opcoes_veiculos.item_count - 1, {"modelo": veiculo[0], "moto": veiculo[1]})
	caixa.add_child(_opcoes_veiculos)
	_botao_fuga = Button.new()
	_botao_fuga.text = "INICIAR FUGA DE VEÍCULO"
	_botao_fuga.pressed.connect(_iniciar_fuga)
	caixa.add_child(_botao_fuga)
	_botao_concluir = Button.new()
	_botao_concluir.text = "CONCLUIR CONTRATO"
	_botao_concluir.pressed.connect(_concluir)
	caixa.add_child(_botao_concluir)
	_botao_cancelar = Button.new()
	_botao_cancelar.text = "CANCELAR"
	_botao_cancelar.pressed.connect(_cancelar)
	caixa.add_child(_botao_cancelar)

func _process(delta: float) -> void:
	atualizar(delta)
	_tick_ui += delta
	if _tick_ui >= 0.5:
		_tick_ui = 0.0
		_atualizar_painel()

func _porte_selecionado() -> String:
	if _opcoes_porte == null or _opcoes_porte.selected < 0:
		return ""
	return str(_opcoes_porte.get_item_metadata(_opcoes_porte.selected))

func _id_contrato() -> String:
	if _opcoes_contratos == null or _opcoes_contratos.selected < 0:
		return ""
	return str(_opcoes_contratos.get_item_metadata(_opcoes_contratos.selected))

func _contrato_selecionado() -> Dictionary:
	var id := _id_contrato()
	if id.is_empty() or not ativos.has(id):
		return {}
	return ativos[id]

func _veiculo_selecionado() -> Dictionary:
	if _opcoes_veiculos == null or _opcoes_veiculos.selected < 0:
		return {}
	var dados: Variant = _opcoes_veiculos.get_item_metadata(_opcoes_veiculos.selected)
	if typeof(dados) == TYPE_DICTIONARY:
		return dados
	return {}

func _atualizar_painel() -> void:
	if _rotulo == null:
		return
	var anterior := _id_contrato()
	_opcoes_contratos.clear()
	var ids: Array = ativos.keys()
	ids.sort()
	for indice in ids.size():
		var id := str(ids[indice])
		_opcoes_contratos.add_item(id)
		_opcoes_contratos.set_item_metadata(indice, id)
		if id == anterior:
			_opcoes_contratos.select(indice)
	if _opcoes_contratos.item_count > 0 and _opcoes_contratos.selected < 0:
		_opcoes_contratos.select(0)
	var contrato := _contrato_selecionado()
	var texto := "CONTRATOS ILEGAIS | ativos %d/%d | concluídos %d" % [ativos.size(), MAX_ATIVOS, concluidos]
	if not contrato.is_empty():
		var porte := str(contrato["porte"])
		var maximo := int(PORTES[porte]["participantes_max"])
		texto += "\n%s | %s | grupo %d/%d | %.1fs" % [_id_contrato(), porte, int(contrato["participantes"]), maximo, float(contrato["tempo"])]
		texto += "\nFuga: %s | veículo: %s" % ["iniciada" if bool(contrato.get("fuga_iniciada", false)) else "obrigatória", str(contrato.get("veiculo", "-"))]
	if not _ultimo_resultado.is_empty():
		texto += "\n" + _ultimo_resultado
	_rotulo.text = texto
	_botao_abrir.disabled = ativos.size() >= MAX_ATIVOS
	_botao_entrar.disabled = contrato.is_empty() or bool(contrato.get("fuga_iniciada", false)) or int(contrato.get("participantes", 0)) >= int(PORTES[str(contrato.get("porte", "pequeno"))]["participantes_max"])
	var veiculo := _veiculo_selecionado()
	_botao_fuga.disabled = contrato.is_empty() or bool(contrato.get("fuga_iniciada", false)) or bool(veiculo.get("moto", false)) or str(veiculo.get("modelo", "")).is_empty()
	_botao_concluir.disabled = contrato.is_empty() or not bool(contrato.get("fuga_iniciada", false))
	_botao_cancelar.disabled = contrato.is_empty()

func _abrir() -> void:
	var id := abrir_porte(_porte_selecionado())
	if not id.is_empty():
		_ultimo_resultado = "Contrato %s aberto." % id
	_atualizar_painel()

func _entrar() -> void:
	if entrar_participante(_id_contrato()):
		_ultimo_resultado = "Participante entrou no grupo."
	_atualizar_painel()

func _iniciar_fuga() -> void:
	var veiculo := _veiculo_selecionado()
	if iniciar_fuga(_id_contrato(), str(veiculo.get("modelo", "")), bool(veiculo.get("moto", false))):
		_ultimo_resultado = "Fuga iniciada com veículo permitido."
	_atualizar_painel()

func _concluir() -> void:
	var pagamento := concluir(_id_contrato())
	if pagamento > 0:
		_ultimo_resultado = "Contrato concluído: R$ %d sujos." % pagamento
	_atualizar_painel()

func _cancelar() -> void:
	cancelar(_id_contrato())
	_ultimo_resultado = "Contrato cancelado."
	_atualizar_painel()
