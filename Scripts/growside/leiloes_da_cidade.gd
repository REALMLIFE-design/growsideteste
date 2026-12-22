extends Node
class_name LeiloesDaCidade

const ITENS := {
	"combustivel": {"nome": "Galão de Combustível", "minimo": 30, "incremento": 10},
	"tat": {"nome": "TAT", "minimo": 80, "incremento": 20},
	"municao": {"nome": "Munição de ficção", "minimo": 20, "incremento": 5},
}

static var leilao := {}
static var historico: Array = []
static var mensagem := ""

var _rotulo: Label
var _opcoes: OptionButton
var _botao_abrir: Button
var _botao_rs: Button
var _botao_ds: Button
var _botao_npc: Button
var _botao_encerrar: Button
var _tick_ui := 0.0

static func abrir_leilao(item_id: String) -> bool:
	if not ITENS.has(item_id) or not leilao.is_empty():
		return false
	LeiloesDaCidade.leilao = {
		"item": item_id,
		"atual": int(ITENS[item_id]["minimo"]),
		"moeda": "grana",
		"melhor": "npc",
	}
	mensagem = "Leilão aberto: %s." % ITENS[item_id]["nome"]
	return true

static func dar_lance(valor: int, vip: bool = false) -> bool:
	if leilao.is_empty() or valor <= int(leilao["atual"]):
		return false
	if vip:
		if Grana.diamantes < valor:
			return false
	else:
		if Grana.grana < valor:
			return false
	leilao["atual"] = valor
	leilao["moeda"] = "diamantes" if vip else "grana"
	leilao["melhor"] = "jogador"
	mensagem = "Lance de %s registrado." % ("D$" if vip else "R$")
	return true

static func lance_npc() -> bool:
	if leilao.is_empty():
		return false
	var item_id := str(leilao["item"])
	leilao["atual"] = int(leilao["atual"]) + int(ITENS[item_id]["incremento"])
	leilao["moeda"] = "grana"
	leilao["melhor"] = "npc"
	mensagem = "NPC fez contra-oferta."
	return true

static func encerrar() -> Dictionary:
	if leilao.is_empty():
		return {}
	var item_id := str(leilao["item"])
	var vencedor := str(leilao["melhor"])
	var preco := int(leilao["atual"])
	var moeda := str(leilao["moeda"])
	if vencedor == "jogador":
		if moeda == "diamantes":
			if not Grana.gastar_diamantes(preco):
				return {}
		else:
			if not Grana.gastar(preco):
				return {}
		SmokeNPC.inventario[item_id] = int(SmokeNPC.inventario.get(item_id, 0)) + 1
	historico.append({"item": item_id, "vencedor": vencedor, "preco": preco, "moeda": moeda})
	LeiloesDaCidade.leilao.clear()
	mensagem = "Item entregue ao jogador." if vencedor == "jogador" else "Item arrematado pelo NPC."
	return {"item": item_id, "vencedor": vencedor, "preco": preco, "moeda": moeda}

static func cancelar() -> void:
	if leilao.is_empty():
		return
	LeiloesDaCidade.leilao.clear()
	mensagem = "Leilão cancelado."

static func estado_save() -> Dictionary:
	return {
		"leilao": leilao.duplicate(true),
		"historico": historico.duplicate(true),
	}

static func carregar_save(valor: Variant) -> void:
	LeiloesDaCidade.leilao.clear()
	LeiloesDaCidade.historico.clear()
	if typeof(valor) != TYPE_DICTIONARY:
		return
	var item: Variant = valor.get("leilao", {})
	if typeof(item) == TYPE_DICTIONARY and not item.is_empty():
		var item_id := str(item.get("item", ""))
		if ITENS.has(item_id):
			LeiloesDaCidade.leilao = {
				"item": item_id,
				"atual": maxi(int(item.get("atual", ITENS[item_id]["minimo"])), int(ITENS[item_id]["minimo"])),
				"moeda": str(item.get("moeda", "grana")),
				"melhor": str(item.get("melhor", "npc")),
			}
	var salvos: Variant = valor.get("historico", [])
	if typeof(salvos) == TYPE_ARRAY:
		for registro in salvos:
			if typeof(registro) != TYPE_DICTIONARY:
				continue
			var item_id := str(registro.get("item", ""))
			if not ITENS.has(item_id):
				continue
			historico.append({
				"item": item_id,
				"vencedor": str(registro.get("vencedor", "npc")),
				"preco": maxi(int(registro.get("preco", 0)), 0),
				"moeda": str(registro.get("moeda", "grana")),
			})

func _ready() -> void:
	_montar_painel()
	_atualizar_painel()

func _montar_painel() -> void:
	var hud := CanvasLayer.new()
	hud.layer = 68
	add_child(hud)
	var painel := PanelContainer.new()
	painel.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	painel.offset_left = -350.0
	painel.offset_right = 350.0
	painel.offset_top = -250.0
	painel.offset_bottom = -70.0
	hud.add_child(painel)
	var caixa := VBoxContainer.new()
	painel.add_child(caixa)
	_rotulo = Label.new()
	_rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_rotulo.add_theme_font_size_override("font_size", 18)
	caixa.add_child(_rotulo)
	_opcoes = OptionButton.new()
	for item_id in ITENS:
		_opcoes.add_item(str(ITENS[item_id]["nome"]))
		_opcoes.set_item_metadata(_opcoes.item_count - 1, item_id)
	caixa.add_child(_opcoes)
	_botao_abrir = Button.new()
	_botao_abrir.text = "ABRIR LEILÃO"
	_botao_abrir.pressed.connect(_abrir)
	caixa.add_child(_botao_abrir)
	_botao_rs = Button.new()
	_botao_rs.text = "LANCE EM R$"
	_botao_rs.pressed.connect(_lance_rs)
	caixa.add_child(_botao_rs)
	_botao_ds = Button.new()
	_botao_ds.text = "LANCE EM D$"
	_botao_ds.pressed.connect(_lance_ds)
	caixa.add_child(_botao_ds)
	_botao_npc = Button.new()
	_botao_npc.text = "NPC CONTRA-OFERTA"
	_botao_npc.pressed.connect(_npc)
	caixa.add_child(_botao_npc)
	_botao_encerrar = Button.new()
	_botao_encerrar.text = "ENCERRAR E ENTREGAR"
	_botao_encerrar.pressed.connect(_encerrar)
	caixa.add_child(_botao_encerrar)

func _process(delta: float) -> void:
	_tick_ui += delta
	if _tick_ui >= 0.25:
		_tick_ui = 0.0
		_atualizar_painel()

func _item_selecionado() -> String:
	if _opcoes == null or _opcoes.selected < 0:
		return ""
	return str(_opcoes.get_item_metadata(_opcoes.selected))

func _atualizar_painel() -> void:
	if _rotulo == null:
		return
	var texto := "LEILÃO DA CIDADE | %s | %s" % [Grana.formatar(), Grana.formatar_diamantes()]
	if leilao.is_empty():
		texto += "\nNenhum leilão ativo."
	else:
		var item_id := str(leilao["item"])
		texto += "\n%s | oferta %d %s | melhor: %s" % [ITENS[item_id]["nome"], int(leilao["atual"]), "D$" if str(leilao["moeda"]) == "diamantes" else "R$", str(leilao["melhor"])]
	if not historico.is_empty():
		var ultimo: Dictionary = historico[historico.size() - 1]
		texto += "\nÚltimo: %s — %s" % [ITENS[str(ultimo["item"])]["nome"], str(ultimo["vencedor"])]
	if not mensagem.is_empty():
		texto += "\n" + mensagem
	_rotulo.text = texto
	_botao_abrir.disabled = not leilao.is_empty()
	_botao_rs.disabled = leilao.is_empty() or Grana.grana <= int(leilao.get("atual", 0))
	_botao_ds.disabled = leilao.is_empty() or Grana.diamantes <= int(leilao.get("atual", 0))
	_botao_npc.disabled = leilao.is_empty()
	_botao_encerrar.disabled = leilao.is_empty()

func _abrir() -> void:
	abrir_leilao(_item_selecionado())
	_atualizar_painel()

func _lance_rs() -> void:
	if not leilao.is_empty():
		dar_lance(int(leilao["atual"]) + int(ITENS[str(leilao["item"])]["incremento"]), false)
	_atualizar_painel()

func _lance_ds() -> void:
	if not leilao.is_empty():
		dar_lance(int(leilao["atual"]) + int(ITENS[str(leilao["item"])]["incremento"]), true)
	_atualizar_painel()

func _npc() -> void:
	lance_npc()
	_atualizar_painel()

func _encerrar() -> void:
	encerrar()
	_atualizar_painel()
