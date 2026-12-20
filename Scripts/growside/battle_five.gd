extends Node
class_name BattleFive

const TAMANHO_EQUIPE := 5
const VIDA_EQUIPE := 100
const ACOES := ["ofensiva", "defensiva", "balanceado"]
const TERRENOS := {
    "quadra": {"nome": "Quadra do Set", "recompensa": 150},
    "serra": {"nome": "Serra da Cidade", "recompensa": 220},
    "centro": {"nome": "Centro Smoke Way", "recompensa": 300},
}
const DONOS_INICIAIS := {
    "quadra": "Da Mare",
    "serra": "Smoke Way",
    "centro": "Da Mare",
}

static var batalha: Dictionary = {}
static var territorio: Dictionary = {}
static var vitorias_equipe: Dictionary = {"Smoke Way": 0, "Da Mare": 0}
static var historico: Array = []
static var mensagem: String = ""
static var _rng := RandomNumberGenerator.new()

static func _inicializar() -> void:
    if territorio.is_empty():
        territorio = DONOS_INICIAIS.duplicate(true)

static func time(faccao: String) -> Array:
    _inicializar()
    var integrantes: Array = []
    for lutador in GuerraDaFaccao.LUTADORES:
        if lutador.get("faccao", "") == faccao:
            integrantes.append(lutador)
    return integrantes

static func _forca(faccao: String) -> int:
    var total := 0
    for lutador in time(faccao):
        total += int(lutador.get("dano", 0))
    return total

static func iniciar_batalha(terreno_id: String, seed: int) -> bool:
    _inicializar()
    if not TERRENOS.has(terreno_id):
        return false
    if not batalha.is_empty() and not bool(batalha.get("finalizada", false)):
        return false
    if time("Smoke Way").size() != TAMANHO_EQUIPE or time("Da Mare").size() != TAMANHO_EQUIPE:
        return false
    batalha = {
        "terreno": terreno_id,
        "seed": seed,
        "rodada": 1,
        "smoke_hp": VIDA_EQUIPE,
        "mare_hp": VIDA_EQUIPE,
        "finalizada": false,
        "vencedor": "",
    }
    mensagem = "Batalha iniciada em %s." % TERRENOS[terreno_id]["nome"]
    return true

static func executar_rodada(acao: String = "balanceado") -> Dictionary:
    _inicializar()
    if batalha.is_empty() or bool(batalha.get("finalizada", false)):
        return {}
    var acao_escolhida := acao if ACOES.has(acao) else "balanceado"
    var rodada := int(batalha.get("rodada", 1))
    _rng.seed = int(batalha.get("seed", 0)) + rodada * 37
    var dano_smoke := maxi(1, int(round(float(_forca("Smoke Way")) / TAMANHO_EQUIPE)) + _rng.randi_range(0, 5))
    var dano_mare := maxi(1, int(round(float(_forca("Da Mare")) / TAMANHO_EQUIPE)) + _rng.randi_range(0, 5))
    if acao_escolhida == "ofensiva":
        dano_smoke = int(round(dano_smoke * 1.25))
        dano_mare = int(round(dano_mare * 1.05))
    elif acao_escolhida == "defensiva":
        dano_smoke = int(round(dano_smoke * 0.85))
        dano_mare = int(round(dano_mare * 0.75))
    var smoke_hp := maxi(0, int(batalha.get("smoke_hp", VIDA_EQUIPE)) - dano_mare)
    var mare_hp := maxi(0, int(batalha.get("mare_hp", VIDA_EQUIPE)) - dano_smoke)
    var vencedor := ""
    if smoke_hp == 0 and mare_hp == 0:
        vencedor = "empate"
    elif mare_hp == 0:
        vencedor = "Smoke Way"
    elif smoke_hp == 0:
        vencedor = "Da Mare"
    batalha["smoke_hp"] = smoke_hp
    batalha["mare_hp"] = mare_hp
    batalha["rodada"] = rodada + 1
    if vencedor != "":
        batalha["finalizada"] = true
        batalha["vencedor"] = vencedor
        _registrar_resultado(vencedor, str(batalha.get("terreno", "quadra")))
    return {
        "acao": acao_escolhida,
        "rodada": rodada,
        "dano_smoke": dano_smoke,
        "dano_mare": dano_mare,
        "smoke_hp": smoke_hp,
        "mare_hp": mare_hp,
        "vencedor": vencedor,
    }

static func _registrar_resultado(vencedor: String, terreno_id: String) -> void:
    if vencedor == "Smoke Way":
        GuerraDaFaccao.vitorias_smoke += 1
    elif vencedor == "Da Mare":
        GuerraDaFaccao.vitorias_damare += 1
    if vencedor == "empate":
        mensagem = "A batalha terminou empatada."
        return
    territorio[terreno_id] = vencedor
    vitorias_equipe[vencedor] = int(vitorias_equipe.get(vencedor, 0)) + 1
    if terreno_id == "quadra":
        DaMare.dominada = vencedor == "Smoke Way"
    if vencedor == "Smoke Way":
        Grana.adicionar(int(TERRENOS[terreno_id]["recompensa"]))
        mensagem = "Smoke Way venceu em %s e recebeu R$ %d." % [TERRENOS[terreno_id]["nome"], int(TERRENOS[terreno_id]["recompensa"])]
    else:
        mensagem = "Da Mare venceu em %s." % TERRENOS[terreno_id]["nome"]
    historico.append({
        "terreno": terreno_id,
        "vencedor": vencedor,
        "rodadas": int(batalha.get("rodada", 1)) - 1,
    })

static func territorio_atual(terreno_id: String) -> String:
    _inicializar()
    return str(territorio.get(terreno_id, ""))

static func reiniciar_territorio() -> void:
    batalha.clear()
    territorio = DONOS_INICIAIS.duplicate(true)
    mensagem = "Os territórios foram reiniciados para a nova temporada."

static func estado_save() -> Dictionary:
    _inicializar()
    return {
        "batalha": batalha.duplicate(true),
        "territorio": territorio.duplicate(true),
        "vitorias_equipe": vitorias_equipe.duplicate(true),
        "historico": historico.duplicate(true),
        "mensagem": mensagem,
    }

static func carregar_save(dados: Dictionary) -> void:
    _inicializar()
    if dados.is_empty():
        batalha.clear()
        territorio = DONOS_INICIAIS.duplicate(true)
        vitorias_equipe = {"Smoke Way": 0, "Da Mare": 0}
        historico.clear()
        mensagem = ""
        return
    var salvo_territorio = dados.get("territorio", {})
    if salvo_territorio is Dictionary:
        for terreno_id in DONOS_INICIAIS.keys():
            var dono = salvo_territorio.get(terreno_id, DONOS_INICIAIS[terreno_id])
            if dono in ["Smoke Way", "Da Mare"]:
                territorio[terreno_id] = dono
    var salvo_batalha = dados.get("batalha", {})
    if salvo_batalha is Dictionary and not salvo_batalha.is_empty():
        batalha = salvo_batalha.duplicate(true)
        batalha["terreno"] = str(batalha.get("terreno", "quadra"))
        batalha["seed"] = int(batalha.get("seed", 0))
        batalha["rodada"] = int(batalha.get("rodada", 1))
        batalha["smoke_hp"] = int(batalha.get("smoke_hp", VIDA_EQUIPE))
        batalha["mare_hp"] = int(batalha.get("mare_hp", VIDA_EQUIPE))
        batalha["finalizada"] = bool(batalha.get("finalizada", false))
        batalha["vencedor"] = str(batalha.get("vencedor", ""))
    var salvo_vitorias = dados.get("vitorias_equipe", {})
    if salvo_vitorias is Dictionary:
        vitorias_equipe["Smoke Way"] = int(salvo_vitorias.get("Smoke Way", 0))
        vitorias_equipe["Da Mare"] = int(salvo_vitorias.get("Da Mare", 0))
    var salvo_historico = dados.get("historico", [])
    if salvo_historico is Array:
        historico.clear()
        for item in salvo_historico:
            if item is Dictionary:
                historico.append(item.duplicate(true))
    mensagem = str(dados.get("mensagem", ""))

var _rotulo: Label
var _seletor: OptionButton
var _botao_iniciar: Button
var _botao_ofensiva: Button
var _botao_defensiva: Button
var _botao_balanceado: Button
var _tick := 0.0

func _ready() -> void:
    _montar_painel()
    _atualizar_painel()

func _process(delta: float) -> void:
    _tick += delta
    if _tick < 0.5:
        return
    _tick = 0.0
    _atualizar_painel()

func _montar_painel() -> void:
    var hud := CanvasLayer.new()
    hud.layer = 69
    add_child(hud)
    var painel := PanelContainer.new()
    painel.set_anchors_preset(Control.PRESET_CENTER_RIGHT)
    painel.offset_left = -390.0
    painel.offset_right = -18.0
    painel.offset_top = -210.0
    painel.offset_bottom = 210.0
    hud.add_child(painel)
    var caixa := VBoxContainer.new()
    painel.add_child(caixa)
    _rotulo = Label.new()
    _rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    _rotulo.add_theme_font_size_override("font_size", 17)
    caixa.add_child(_rotulo)
    _seletor = OptionButton.new()
    for terreno_id in TERRENOS.keys():
        _seletor.add_item(str(TERRENOS[terreno_id]["nome"]))
        _seletor.set_item_metadata(_seletor.item_count - 1, terreno_id)
    caixa.add_child(_seletor)
    _botao_iniciar = Button.new()
    _botao_iniciar.text = "INICIAR BATTLE FIVE"
    _botao_iniciar.pressed.connect(_iniciar)
    caixa.add_child(_botao_iniciar)
    _botao_ofensiva = Button.new()
    _botao_ofensiva.text = "OFENSIVA"
    _botao_ofensiva.pressed.connect(_executar.bind("ofensiva"))
    caixa.add_child(_botao_ofensiva)
    _botao_defensiva = Button.new()
    _botao_defensiva.text = "DEFENSIVA"
    _botao_defensiva.pressed.connect(_executar.bind("defensiva"))
    caixa.add_child(_botao_defensiva)
    _botao_balanceado = Button.new()
    _botao_balanceado.text = "BALANCEADO"
    _botao_balanceado.pressed.connect(_executar.bind("balanceado"))
    caixa.add_child(_botao_balanceado)

func _terreno_selecionado() -> String:
    var indice := _seletor.selected
    if indice < 0:
        return "quadra"
    return str(_seletor.get_item_metadata(indice))

func _iniciar() -> void:
    iniciar_batalha(_terreno_selecionado(), int(Time.get_ticks_msec()))
    _atualizar_painel()

func _executar(acao: String) -> void:
    executar_rodada(acao)
    _atualizar_painel()

func _atualizar_painel() -> void:
    if _rotulo == null:
        return
    _inicializar()
    var linhas: Array[String] = []
    linhas.append("BATTLE FIVE | 5x5")
    for terreno_id in TERRENOS.keys():
        linhas.append("%s: %s" % [TERRENOS[terreno_id]["nome"], territorio_atual(terreno_id)])
    if batalha.is_empty():
        linhas.append("Escolha um território e inicie a batalha.")
    else:
        linhas.append("Rodada %d | Smoke Way %d | Da Mare %d" % [int(batalha.get("rodada", 1)), int(batalha.get("smoke_hp", 0)), int(batalha.get("mare_hp", 0))])
        if bool(batalha.get("finalizada", false)):
            linhas.append("Vencedor: %s" % batalha.get("vencedor", ""))
        else:
            linhas.append("Escolha a ação da rodada.")
    if mensagem != "":
        linhas.append(mensagem)
    _rotulo.text = "\n".join(linhas)
    var em_andamento := not batalha.is_empty() and not bool(batalha.get("finalizada", false))
    _botao_iniciar.disabled = em_andamento
    _botao_ofensiva.disabled = not em_andamento
    _botao_defensiva.disabled = not em_andamento
    _botao_balanceado.disabled = not em_andamento
