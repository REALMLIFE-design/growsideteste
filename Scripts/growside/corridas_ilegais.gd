extends Node
class_name CorridasIlegais

const CIRCUITOS := {
	"rua": {"nome": "Circuito da Rua", "distancia": 1200.0, "inscricao": 50, "premio": 140, "calor": 4.0, "limite_tempo": 90.0, "categorias": ["C", "B"]},
	"meio_fio": {"nome": "Meio-Fio", "distancia": 2200.0, "inscricao": 100, "premio": 260, "calor": 7.0, "limite_tempo": 150.0, "categorias": ["B", "A"]},
	"madrugada": {"nome": "Madrugada", "distancia": 3500.0, "inscricao": 200, "premio": 450, "calor": 10.0, "limite_tempo": 220.0, "categorias": ["A", "A+", "S"]},
}

static var ativa := {}
static var recordes := {}
static var corridas := 0
static var mensagem := ""

var _rotulo: Label
var _opcoes: OptionButton
var _botao_inscrever: Button
var _botao_finalizar: Button
var _botao_abandonar: Button
var _tick_ui := 0.0

static func pode_inscrever(circuito_id: String, modelo: String) -> bool:
	if not ativa.is_empty() or not CIRCUITOS.has(circuito_id) or not Veiculos.MODELOS.has(modelo):
		return false
	var categoria := Veiculos.categoria_modelo(modelo)
	return categoria in CIRCUITOS[circuito_id]["categorias"]

static func inscrever(circuito_id: String, modelo: String) -> bool:
	if not pode_inscrever(circuito_id, modelo):
		return false
	if not Grana.gastar(int(CIRCUITOS[circuito_id]["inscricao"])):
		return false
	CorridasIlegais.ativa = {
		"circuito": circuito_id,
		"modelo": modelo,
		"progresso": 0.0,
		"tempo": 0.0,
	}
	mensagem = "Inscrição confirmada. Sem apoio ou resgate."
	return true

static func atualizar(delta: float, velocidade: float, veiculo_presente: bool) -> void:
	if ativa.is_empty():
		return
	if not veiculo_presente:
		CorridasIlegais.ativa.clear()
		mensagem = "Sem veículo: corrida perdida, sem resgate."
		return
	CorridasIlegais.ativa["tempo"] = float(ativa["tempo"]) + maxf(delta, 0.0)
	CorridasIlegais.ativa["progresso"] = float(ativa["progresso"]) + maxf(velocidade, 0.0) * maxf(delta, 0.0)
	var circuito_id := str(ativa["circuito"])
	if float(ativa["tempo"]) > float(CIRCUITOS[circuito_id]["limite_tempo"]):
		CorridasIlegais.ativa.clear()
		mensagem = "Tempo esgotado: corrida perdida, sem resgate."
		return
	if float(ativa["progresso"]) >= float(CIRCUITOS[circuito_id]["distancia"]):
		finalizar()

static func finalizar() -> int:
	if ativa.is_empty():
		return 0
	var circuito_id := str(ativa["circuito"])
	if float(ativa["progresso"]) < float(CIRCUITOS[circuito_id]["distancia"]):
		mensagem = "A corrida ainda não foi concluída."
		return 0
	var premio := int(CIRCUITOS[circuito_id]["premio"])
	Grana.grana_suja += premio
	Calor.adicionar(float(CIRCUITOS[circuito_id]["calor"]))
	var tempo := float(ativa["tempo"])
	if not recordes.has(circuito_id) or tempo < float(recordes[circuito_id]):
		recordes[circuito_id] = tempo
	if Veiculos.categoria_modelo(str(ativa["modelo"])) in ["A", "A+", "S"]:
		Grana.adicionar_diamantes(1)
	corridas += 1
	CorridasIlegais.ativa.clear()
	mensagem = "Corrida concluída: R$ %d sujos." % premio
	return premio

static func abandonado(motivo: String = "") -> void:
	if ativa.is_empty():
		return
	CorridasIlegais.ativa.clear()
	mensagem = motivo if not motivo.is_empty() else "Corrida abandonada."

static func estado_save() -> Dictionary:
	return {
		"ativa": ativa.duplicate(true),
		"recordes": recordes.duplicate(true),
		"corridas": corridas,
	}

static func carregar_save(valor: Variant) -> void:
	CorridasIlegais.ativa.clear()
	recordes.clear()
	corridas = 0
	if typeof(valor) != TYPE_DICTIONARY:
		return
	corridas = maxi(int(valor.get("corridas", 0)), 0)
	var salvos: Variant = valor.get("recordes", {})
	if typeof(salvos) == TYPE_DICTIONARY:
		for circuito_id in salvos:
			if CIRCUITOS.has(str(circuito_id)) and float(salvos[circuito_id]) > 0.0:
				recordes[str(circuito_id)] = float(salvos[circuito_id])
	var item: Variant = valor.get("ativa", {})
	if typeof(item) != TYPE_DICTIONARY or item.is_empty():
		return
	var circuito_id := str(item.get("circuito", ""))
	var modelo := str(item.get("modelo", ""))
	if not CIRCUITOS.has(circuito_id) or not Veiculos.MODELOS.has(modelo):
		return
	CorridasIlegais.ativa = {
		"circuito": circuito_id,
		"modelo": modelo,
		"progresso": clampf(float(item.get("progresso", 0.0)), 0.0, float(CIRCUITOS[circuito_id]["distancia"])),
		"tempo": maxf(float(item.get("tempo", 0.0)), 0.0),
	}

func _ready() -> void:
	_montar_painel()
	_atualizar_painel()

func _montar_painel() -> void:
	var hud := CanvasLayer.new()
	hud.layer = 66
	add_child(hud)
	var painel := PanelContainer.new()
	painel.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	painel.offset_left = -330.0
	painel.offset_right = 330.0
	painel.offset_top = -230.0
	painel.offset_bottom = -70.0
	hud.add_child(painel)
	var caixa := VBoxContainer.new()
	painel.add_child(caixa)
	_rotulo = Label.new()
	_rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_rotulo.add_theme_font_size_override("font_size", 18)
	caixa.add_child(_rotulo)
	_opcoes = OptionButton.new()
	for circuito_id in CIRCUITOS:
		_opcoes.add_item(str(CIRCUITOS[circuito_id]["nome"]))
		_opcoes.set_item_metadata(_opcoes.item_count - 1, circuito_id)
	caixa.add_child(_opcoes)
	_botao_inscrever = Button.new()
	_botao_inscrever.text = "INSCREVER NA CORRIDA"
	_botao_inscrever.pressed.connect(_inscrever)
	caixa.add_child(_botao_inscrever)
	_botao_finalizar = Button.new()
	_botao_finalizar.text = "CONFIRMAR CHEGADA"
	_botao_finalizar.pressed.connect(_finalizar)
	caixa.add_child(_botao_finalizar)
	_botao_abandonar = Button.new()
	_botao_abandonar.text = "ABANDONAR SEM RESGATE"
	_botao_abandonar.pressed.connect(_abandonar)
	caixa.add_child(_botao_abandonar)

func _process(delta: float) -> void:
	if not ativa.is_empty():
		var carro := Veiculos.carro_ativo as VehicleBody3D
		if carro == null:
			atualizar(delta, 0.0, false)
		else:
			atualizar(delta, carro.linear_velocity.length(), true)
	_tick_ui += delta
	if _tick_ui >= 0.25:
		_tick_ui = 0.0
		_atualizar_painel()

func _circuito_selecionado() -> String:
	if _opcoes == null or _opcoes.selected < 0:
		return ""
	return str(_opcoes.get_item_metadata(_opcoes.selected))

func _carro_atual() -> VehicleBody3D:
	return Veiculos.carro_ativo as VehicleBody3D

func _atualizar_painel() -> void:
	if _rotulo == null:
		return
	var texto := "CORRIDAS ILEGAIS | individual, sem apoio externo"
	if ativa.is_empty():
		texto += "\nNenhuma corrida ativa."
	else:
		var circuito_id := str(ativa["circuito"])
		texto += "\n%s | %.0f / %.0fm | %.1fs / %.0fs" % [
			CIRCUITOS[circuito_id]["nome"], float(ativa["progresso"]), float(CIRCUITOS[circuito_id]["distancia"]),
			float(ativa["tempo"]), float(CIRCUITOS[circuito_id]["limite_tempo"]),
		]
	if not recordes.is_empty():
		texto += "\nRecorde da Rua: %.2fs" % float(recordes.get("rua", 0.0))
	if not mensagem.is_empty():
		texto += "\n" + mensagem
	_rotulo.text = texto
	var carro := _carro_atual()
	var modelo := str(carro.get("model_hash")) if carro != null else ""
	var circuito_id := _circuito_selecionado()
	var preco := int(CIRCUITOS[circuito_id]["inscricao"]) if CIRCUITOS.has(circuito_id) else 0
	_botao_inscrever.disabled = not ativa.is_empty() or carro == null or not CIRCUITOS.has(circuito_id) or not pode_inscrever(circuito_id, modelo) or Grana.grana < preco
	_botao_finalizar.disabled = ativa.is_empty()
	_botao_abandonar.disabled = ativa.is_empty()

func _inscrever() -> void:
	var carro := _carro_atual()
	if carro == null:
		return
	inscrever(_circuito_selecionado(), str(carro.get("model_hash")))
	_atualizar_painel()

func _finalizar() -> void:
	finalizar()
	_atualizar_painel()

func _abandonar() -> void:
	abandonado("Corrida abandonada pelo piloto.")
	_atualizar_painel()
