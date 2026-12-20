extends Node
class_name ClubeDaLuta

const ARENAS := {
	"quadra": {"nome": "Quadra do Set", "vida_inimiga": 70, "dano_inimigo": 8, "premio": 80, "calor": 2.0},
	"galpao": {"nome": "Galpão do Norte", "vida_inimiga": 100, "dano_inimigo": 12, "premio": 140, "calor": 4.0},
	"torneio": {"nome": "Torneio da Temporada", "vida_inimiga": 140, "dano_inimigo": 16, "premio": 240, "calor": 6.0},
}
const ATAQUES := ["golpear", "defender", "esquivar"]

static var luta := {}
static var temporada := 1
static var vitorias := 0
static var total_lutas := 0
static var eventos_realizados := 0
static var sequencia_atual := 0
static var melhor_sequencia := 0
static var mensagem := ""
static var _rng := RandomNumberGenerator.new()

var _rotulo: Label
var _opcoes: OptionButton
var _botao_iniciar: Button
var _botao_golpear: Button
var _botao_defender: Button
var _botao_esquivar: Button
var _botao_evento: Button
var _tick_ui := 0.0

static func iniciar_luta(arena_id: String, seed: int) -> bool:
	if not ARENAS.has(arena_id):
		return false
	if not luta.is_empty() and not bool(luta.get("finalizada", false)):
		return false
	ClubeDaLuta.luta = {
		"arena": arena_id,
		"vida_jogador": 100,
		"vida_inimiga": int(ARENAS[arena_id]["vida_inimiga"]),
		"rodada": 1,
		"seed": seed,
		"finalizada": false,
		"vencedor": "",
	}
	_rng.seed = seed
	mensagem = "Luta iniciada na %s." % ARENAS[arena_id]["nome"]
	return true

static func acao(escolha: String) -> Dictionary:
	if luta.is_empty() or bool(luta.get("finalizada", false)) or not escolha in ATAQUES:
		return {}
	var arena_id := str(luta["arena"])
	_rng.seed = int(luta["seed"]) + int(luta["rodada"]) * 101
	var dano_jogador := 0
	var defesa := 1.0
	match escolha:
		"golpear":
			dano_jogador = 14 + _rng.randi_range(0, 6)
		"defender":
			dano_jogador = 5 + _rng.randi_range(0, 3)
			defesa = 0.45
		"esquivar":
			dano_jogador = 3 + _rng.randi_range(0, 3)
			if _rng.randf() < 0.65:
				defesa = 0.0
	luta["vida_inimiga"] = maxi(0, int(luta["vida_inimiga"]) - dano_jogador)
	var dano_inimigo := 0
	if int(luta["vida_inimiga"]) > 0:
		dano_inimigo = int(float(ARENAS[arena_id]["dano_inimigo"] + _rng.randi_range(0, 4)) * defesa)
		luta["vida_jogador"] = maxi(0, int(luta["vida_jogador"]) - dano_inimigo)
	var vencedor := ""
	if int(luta["vida_inimiga"]) <= 0:
		vencedor = "jogador"
	elif int(luta["vida_jogador"]) <= 0:
		vencedor = "inimigo"
	if not vencedor.is_empty():
		luta["finalizada"] = true
		luta["vencedor"] = vencedor
		total_lutas += 1
		if vencedor == "jogador":
			vitorias += 1
			sequencia_atual += 1
			melhor_sequencia = maxi(melhor_sequencia, sequencia_atual)
			Grana.adicionar(int(ARENAS[arena_id]["premio"]))
			Calor.adicionar(float(ARENAS[arena_id]["calor"]))
			GuerraDaFaccao.vitorias_smoke += 1
			mensagem = "Vitória! Prêmios da arena recebidos."
		else:
			sequencia_atual = 0
			mensagem = "Derrota. A temporada continua."
	luta["rodada"] = int(luta["rodada"]) + 1
	return {
		"rodada": int(luta["rodada"]) - 1,
		"dano_jogador": dano_jogador,
		"dano_inimigo": dano_inimigo,
		"vida_jogador": int(luta["vida_jogador"]),
		"vida_inimiga": int(luta["vida_inimiga"]),
		"vencedor": vencedor,
	}

static func evento_disponivel() -> bool:
	return total_lutas >= (eventos_realizados + 1) * 3

static func avancar_evento() -> int:
	if not evento_disponivel():
		return 0
	eventos_realizados += 1
	temporada += 1
	var premio := 100 + temporada * 25
	Grana.adicionar(premio)
	Grana.adicionar_diamantes(1)
	mensagem = "Evento da temporada %d concluído: R$ %d e D$ 1." % [temporada, premio]
	return premio

static func estado_save() -> Dictionary:
	return {
		"luta": luta.duplicate(true),
		"temporada": temporada,
		"vitorias": vitorias,
		"total_lutas": total_lutas,
		"eventos_realizados": eventos_realizados,
		"sequencia_atual": sequencia_atual,
		"melhor_sequencia": melhor_sequencia,
	}

static func carregar_save(valor: Variant) -> void:
	ClubeDaLuta.luta.clear()
	temporada = 1
	vitorias = 0
	total_lutas = 0
	eventos_realizados = 0
	sequencia_atual = 0
	melhor_sequencia = 0
	if typeof(valor) != TYPE_DICTIONARY:
		return
	temporada = maxi(int(valor.get("temporada", 1)), 1)
	vitorias = maxi(int(valor.get("vitorias", 0)), 0)
	total_lutas = maxi(int(valor.get("total_lutas", 0)), 0)
	eventos_realizados = maxi(int(valor.get("eventos_realizados", 0)), 0)
	sequencia_atual = maxi(int(valor.get("sequencia_atual", 0)), 0)
	melhor_sequencia = maxi(int(valor.get("melhor_sequencia", 0)), 0)
	var item: Variant = valor.get("luta", {})
	if typeof(item) != TYPE_DICTIONARY or item.is_empty():
		return
	var arena_id := str(item.get("arena", ""))
	if not ARENAS.has(arena_id):
		return
	ClubeDaLuta.luta = {
		"arena": arena_id,
		"vida_jogador": clampi(int(item.get("vida_jogador", 100)), 0, 100),
		"vida_inimiga": clampi(int(item.get("vida_inimiga", ARENAS[arena_id]["vida_inimiga"])), 0, int(ARENAS[arena_id]["vida_inimiga"])),
		"rodada": maxi(int(item.get("rodada", 1)), 1),
		"seed": int(item.get("seed", 0)),
		"finalizada": bool(item.get("finalizada", false)),
		"vencedor": str(item.get("vencedor", "")),
	}

func _ready() -> void:
	_montar_painel()
	_atualizar_painel()

func _montar_painel() -> void:
	var hud := CanvasLayer.new()
	hud.layer = 67
	add_child(hud)
	var painel := PanelContainer.new()
	painel.set_anchors_preset(Control.PRESET_CENTER_LEFT)
	painel.offset_left = 18.0
	painel.offset_right = 438.0
	painel.offset_top = -250.0
	painel.offset_bottom = 250.0
	hud.add_child(painel)
	var caixa := VBoxContainer.new()
	painel.add_child(caixa)
	_rotulo = Label.new()
	_rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_rotulo.add_theme_font_size_override("font_size", 18)
	caixa.add_child(_rotulo)
	_opcoes = OptionButton.new()
	for arena_id in ARENAS:
		_opcoes.add_item(str(ARENAS[arena_id]["nome"]))
		_opcoes.set_item_metadata(_opcoes.item_count - 1, arena_id)
	caixa.add_child(_opcoes)
	_botao_iniciar = Button.new()
	_botao_iniciar.text = "INICIAR LUTA"
	_botao_iniciar.pressed.connect(_iniciar)
	caixa.add_child(_botao_iniciar)
	_botao_golpear = Button.new()
	_botao_golpear.text = "GOLPEAR"
	_botao_golpear.pressed.connect(_atacar.bind("golpear"))
	caixa.add_child(_botao_golpear)
	_botao_defender = Button.new()
	_botao_defender.text = "DEFENDER"
	_botao_defender.pressed.connect(_atacar.bind("defender"))
	caixa.add_child(_botao_defender)
	_botao_esquivar = Button.new()
	_botao_esquivar.text = "ESQUIVAR"
	_botao_esquivar.pressed.connect(_atacar.bind("esquivar"))
	caixa.add_child(_botao_esquivar)
	_botao_evento = Button.new()
	_botao_evento.text = "ENCERRAR EVENTO DA TEMPORADA"
	_botao_evento.pressed.connect(_evento)
	caixa.add_child(_botao_evento)

func _process(delta: float) -> void:
	_tick_ui += delta
	if _tick_ui >= 0.25:
		_tick_ui = 0.0
		_atualizar_painel()

func _arena_selecionada() -> String:
	if _opcoes == null or _opcoes.selected < 0:
		return ""
	return str(_opcoes.get_item_metadata(_opcoes.selected))

func _atualizar_painel() -> void:
	if _rotulo == null:
		return
	var texto := "CLUBE DA LUTA | temporada %d | vitórias %d | sequência %d/%d" % [temporada, vitorias, sequencia_atual, melhor_sequencia]
	if luta.is_empty():
		texto += "\nNenhuma luta ativa."
	else:
		texto += "\n%s | ronda %d | você %d HP | adversário %d HP" % [ARENAS[str(luta["arena"])]["nome"], int(luta["rodada"]), int(luta["vida_jogador"]), int(luta["vida_inimiga"])]
		if bool(luta.get("finalizada", false)):
			texto += "\nFim: %s" % str(luta.get("vencedor", ""))
	texto += "\nEvento: %s" % ("disponível" if evento_disponivel() else "%d/%d lutas" % [total_lutas % 3, 3])
	if not mensagem.is_empty():
		texto += "\n" + mensagem
	_rotulo.text = texto
	var ativa := not luta.is_empty() and not bool(luta.get("finalizada", false))
	_botao_iniciar.disabled = not luta.is_empty() and not bool(luta.get("finalizada", false))
	_botao_golpear.disabled = not ativa
	_botao_defender.disabled = not ativa
	_botao_esquivar.disabled = not ativa
	_botao_evento.disabled = not evento_disponivel()

func _iniciar() -> void:
	iniciar_luta(_arena_selecionada(), int(Time.get_ticks_msec()))
	_atualizar_painel()

func _atacar(escolha: String) -> void:
	acao(escolha)
	_atualizar_painel()

func _evento() -> void:
	avancar_evento()
	_atualizar_painel()
