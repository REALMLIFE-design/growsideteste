extends Node3D
class_name SerraDaCidade

const MISSOES := [
    {
        "id": "cafe",
        "titulo": "Café da serra",
        "descricao": "Levar café quente para a família do alto da serra.",
        "recompensa": 120,
        "calor": 4.0,
    },
    {
        "id": "muda",
        "titulo": "Muda de gegen",
        "descricao": "Entregar uma muda protegida para o viveiro novo.",
        "recompensa": 180,
        "calor": 6.0,
    },
    {
        "id": "recado",
        "titulo": "Recado do Comendador",
        "descricao": "Carregar o recado sigiloso até a casa no mirante.",
        "recompensa": 260,
        "calor": 9.0,
    },
]

const CONVERSAS := [
    {
        "id": "dona_lia",
        "nome": "Dona Lia",
        "papel": "dona do viveiro",
        "fala": "Ô Levi, o viveiro tá pedindo ajuda. Quer caretar as mudas ou só escutar as histórias do lugar?",
        "opcao_ajuda": "Vou caretar as mudas hoje.",
        "resposta_ajuda": "Boa, mano. Com suas mãos, o viveiro volta a florescer. Leva isso pra casa.",
        "opcao_escutar": "Quero escutar as histórias do lugar.",
        "resposta_escutar": "Então senta. A serra tem história de gente que começou do zero.",
        "recompensa_ajuda": 60,
        "calor_ajuda": 2.0,
        "calor_escutar": 1.0,
    },
    {
        "id": "seu_bruno",
        "nome": "Seu Bruno",
        "papel": "mecânico",
        "fala": "Seu carro tá falhando? Eu conserto, mas precisa de um par de mãos.",
        "opcao_ajuda": "Vou ajudar no conserto.",
        "resposta_ajuda": "Fechou. Com você ajudando, o motor volta a roncar.",
        "opcao_escutar": "Prefiro escutar as histórias da oficina.",
        "resposta_escutar": "Toda oficina guarda uma história. Senta que eu conto.",
        "recompensa_ajuda": 90,
        "calor_ajuda": 3.0,
        "calor_escutar": 1.5,
    },
    {
        "id": "iara",
        "nome": "Iara",
        "papel": "cantora",
        "fala": "Tá com vontade de cantar? A serra fica melhor com música.",
        "opcao_ajuda": "Vou ajudar a preparar o show.",
        "resposta_ajuda": "Então chama a galera. O show vai ficar grande.",
        "opcao_escutar": "Quero escutar uma música sua.",
        "resposta_escutar": "Essa é pra você: do zero até o topo, sem parar.",
        "recompensa_ajuda": 120,
        "calor_ajuda": 4.0,
        "calor_escutar": 2.0,
    },
]

const ENTREGA_TEMPO := 45.0
const ENTREGA_RECOMPENSA := 140

static var nivel := 0
static var reputacao := 0
static var concluidas := 0
static var missao_ativa := -1
static var conversa_atual := 0
static var conversadas := {}
static var conversa_aberta := false
static var ultima_resposta := ""
static var entregas_concluidas := 0

var _rotulo: Label
var _entrega_ativa := false
var _tempo_entrega := 0.0
var _marcador: MeshInstance3D

func _ready() -> void:
    _montar_cenario()
    _montar_painel()
    _atualizar_painel()

func _montar_cenario() -> void:
    var chao := MeshInstance3D.new()
    var base := BoxMesh.new()
    base.size = Vector3(20, 0.3, 20)
    chao.mesh = base
    chao.position.y = -0.15
    add_child(chao)

    var casa := MeshInstance3D.new()
    var paredes := BoxMesh.new()
    paredes.size = Vector3(6, 4, 5)
    casa.mesh = paredes
    casa.position = Vector3(-4, 2, -4)
    var tijolo := StandardMaterial3D.new()
    tijolo.albedo_color = Color(0.42, 0.25, 0.16)
    casa.material_override = tijolo
    add_child(casa)

    var poste := MeshInstance3D.new()
    var haste := CylinderMesh.new()
    haste.top_radius = 0.10
    haste.bottom_radius = 0.14
    haste.height = 5.0
    poste.mesh = haste
    poste.position = Vector3(5, 2.5, 2)
    add_child(poste)

    var luz := OmniLight3D.new()
    luz.position = Vector3(5, 4.8, 2)
    luz.light_color = Color(1.0, 0.72, 0.35)
    luz.light_energy = 1.4
    luz.omni_range = 12.0
    add_child(luz)

    var placa := Label3D.new()
    placa.text = "SERRA DA CIDADE"
    placa.font_size = 64
    placa.pixel_size = 0.008
    placa.position = Vector3(0, 4.5, 0)
    placa.billboard = BaseMaterial3D.BILLBOARD_ENABLED
    add_child(placa)

    _marcador = MeshInstance3D.new()
    var esfera := SphereMesh.new()
    esfera.radius = 0.6
    esfera.height = 1.2
    _marcador.mesh = esfera
    _marcador.visible = false
    add_child(_marcador)

func _montar_painel() -> void:
    var hud := CanvasLayer.new()
    hud.layer = 56
    add_child(hud)
    var painel := PanelContainer.new()
    painel.set_anchors_preset(Control.PRESET_TOP_RIGHT)
    painel.offset_left = -390.0
    painel.offset_right = -18.0
    painel.offset_top = 84.0
    painel.custom_minimum_size = Vector2(370, 0)
    hud.add_child(painel)
    var caixa := VBoxContainer.new()
    painel.add_child(caixa)
    _rotulo = Label.new()
    _rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    _rotulo.add_theme_font_size_override("font_size", 18)
    caixa.add_child(_rotulo)
    caixa.add_child(_criar_botao("IR PARA A SERRA", _ir_para_serra))
    caixa.add_child(_criar_botao("ACEITAR MISSÃO", _aceitar_missao))
    caixa.add_child(_criar_botao("CONCLUIR MISSÃO", _concluir_missao))
    caixa.add_child(_criar_botao("CONVERSAR", _conversar))
    var conversa_botoes := HBoxContainer.new()
    caixa.add_child(conversa_botoes)
    conversa_botoes.add_child(_criar_botao("AJUDAR", _responder_ajuda))
    conversa_botoes.add_child(_criar_botao("ESCUTAR", _responder_escutar))
    caixa.add_child(_criar_botao("PRÓXIMA CONVERSA", _proxima_conversa))
    caixa.add_child(_criar_botao("MISSÕES SECUNDÁRIAS", _mostrar_secundarias))
    caixa.add_child(_criar_botao("CONCLUIR SECUNDARIA", _concluir_secundaria))
    caixa.add_child(_criar_botao("INICIAR ENTREGA", _iniciar_entrega))
    caixa.add_child(_criar_botao("COMPRAR FAROL", _comprar_farol))
    caixa.add_child(_criar_botao("COMPRAR MAPA", _comprar_mapa))
    caixa.add_child(_criar_botao("COMPRAR VENDEDORA", _comprar_vendedora))
    caixa.add_child(_criar_botao("GERENCIA DE DONA VERA", _mostrar_gerencia))
    caixa.add_child(_criar_botao("VENDER ARMA", _vender_arma))

func _criar_botao(texto: String, acao: Callable) -> Button:
    var botao := Button.new()
    botao.text = texto
    botao.pressed.connect(acao)
    return botao

static func missao_atual() -> Dictionary:
    if missao_ativa < 0 or missao_ativa >= MISSOES.size():
        return {}
    return MISSOES[missao_ativa]

static func proxima_missao() -> Dictionary:
    if nivel < 0 or nivel >= MISSOES.size():
        return {}
    return MISSOES[nivel]

static func conversa_atual_dados() -> Dictionary:
    if conversa_atual < 0 or conversa_atual >= CONVERSAS.size():
        return {}
    return CONVERSAS[conversa_atual]

static func conversar() -> Dictionary:
    conversa_aberta = true
    ultima_resposta = ""
    return conversa_atual_dados()

static func proxima_conversa() -> void:
    conversa_atual = (conversa_atual + 1) % CONVERSAS.size()
    conversa_aberta = true
    ultima_resposta = ""

static func responder(opcao: String) -> bool:
    var conversa := conversa_atual_dados()
    if conversa.is_empty():
        return false
    var id := str(conversa["id"])
    if bool(conversadas.get(id, false)):
        return false
    var escolha := opcao.to_upper()
    if escolha == "AJUDAR":
        Grana.adicionar(int(conversa["recompensa_ajuda"]))
        Calor.adicionar(float(conversa["calor_ajuda"]))
        ultima_resposta = str(conversa["resposta_ajuda"])
    elif escolha == "ESCUTAR":
        reputacao += 1
        Calor.nivel = maxf(0.0, Calor.nivel - float(conversa["calor_escutar"]))
        ultima_resposta = str(conversa["resposta_escutar"])
    else:
        return false
    conversadas[id] = true
    return true

static func rotulo_conversa() -> String:
    if not conversa_aberta:
        return ""
    var conversa := conversa_atual_dados()
    if conversa.is_empty():
        return ""
    if not ultima_resposta.is_empty():
        return ultima_resposta
    return "%s (%s)\n%s" % [conversa["nome"], conversa["papel"], conversa["fala"]]

static func aceitar_missao() -> bool:
    if missao_ativa >= 0 or nivel >= MISSOES.size():
        return false
    missao_ativa = nivel
    return true

static func concluir_missao() -> int:
    if missao_ativa < 0 or missao_ativa >= MISSOES.size():
        return 0
    var missao: Dictionary = MISSOES[missao_ativa]
    var bonificacao := 1.0 + minf(float(reputacao), 20.0) * 0.05
    var recompensa := int(round(float(missao["recompensa"]) * bonificacao))
    Grana.adicionar(recompensa)
    Calor.adicionar(float(missao["calor"]))
    DesafiosDiarios.registrar_acao("serra")
    reputacao += 1
    concluidas += 1
    nivel += 1
    missao_ativa = -1
    return recompensa

static func resumo() -> String:
    if nivel >= MISSOES.size():
        return "SERRA v7 | missões concluídas: %d | reputação: %d" % [concluidas, reputacao]
    var missao := proxima_missao()
    return "SERRA v7 | nível %d | %s | reputação %d" % [nivel + 1, missao["titulo"], reputacao]

func _ir_para_serra() -> void:
    var player := get_tree().get_first_node_in_group("Player")
    if player is Node3D:
        player.global_position = global_position + Vector3(0, 1, 5)

func _aceitar_missao() -> void:
    aceitar_missao()
    _atualizar_painel()

func _concluir_missao() -> void:
    concluir_missao()
    _atualizar_painel()

func _conversar() -> void:
    conversar()
    _atualizar_painel()

func _responder_ajuda() -> void:
    responder("AJUDAR")
    _atualizar_painel()

func _responder_escutar() -> void:
    responder("ESCUTAR")
    _atualizar_painel()

func _proxima_conversa() -> void:
    proxima_conversa()
    _atualizar_painel()

func _mostrar_secundarias() -> void:
    if _rotulo != null:
        _rotulo.text = MissoesSecundariasDaSerra.rotulo()

func _concluir_secundaria() -> void:
    MissoesSecundariasDaSerra.concluir_proxima()
    _mostrar_secundarias()

func _iniciar_entrega() -> void:
    if _entrega_ativa or _marcador == null:
        return
    _entrega_ativa = true
    _tempo_entrega = ENTREGA_TEMPO + MapaMiranteSerra.bonus_tempo()
    _marcador.position = Vector3(12, 1, 10)
    _marcador.visible = true
    _rotulo.text = "ENTREGA INICIADA | vá até o marcador"

func _comprar_farol() -> void:
    FarolDaSerra.comprar()
    _atualizar_painel()

func _comprar_mapa() -> void:
    MapaMiranteSerra.comprar()
    _atualizar_painel()

func _comprar_vendedora() -> void:
    VendedoraDaSerra.comprar()
    _atualizar_painel()

func _mostrar_gerencia() -> void:
    if _rotulo != null:
        _rotulo.text = GerenteDaFaccao.rotulo()

func _vender_arma() -> void:
    GerenteDaFaccao.vender_arma()
    _mostrar_gerencia()

func _process(delta: float) -> void:
    if not _entrega_ativa:
        return
    _tempo_entrega -= delta
    var player := get_tree().get_first_node_in_group("Player")
    if player is Node3D and player.global_position.distance_to(global_position + _marcador.position) <= 2.0:
        _concluir_entrega()
        return
    if _tempo_entrega <= 0.0:
        _entrega_ativa = false
        _marcador.visible = false
        if _rotulo != null:
            _rotulo.text = "ENTREGA PERDIDA | tente novamente"
    elif _rotulo != null:
        _rotulo.text = "ENTREGA | tempo %.1fs" % _tempo_entrega

func _concluir_entrega() -> void:
    _entrega_ativa = false
    _marcador.visible = false
    SerraDaCidade.entregas_concluidas += 1
    var recompensa := ENTREGA_RECOMPENSA + int(_tempo_entrega) + FarolDaSerra.bonus_entrega()
    Grana.adicionar(recompensa)
    Calor.adicionar(3.0)
    DesafiosDiarios.registrar_acao("serra")
    if _rotulo != null:
        _rotulo.text = "ENTREGA CONCLUÍDA | R$ %d" % recompensa

func _atualizar_painel() -> void:
    if _rotulo == null:
        return
    var texto := ""
    if missao_ativa >= 0:
        var missao := missao_atual()
        texto = "%s\n%s\nRecompensa: R$ %d" % [
            missao["titulo"],
            missao["descricao"],
            int(missao["recompensa"]),
        ]
    else:
        texto = resumo()
    if conversa_aberta:
        texto += "\n\n" + rotulo_conversa()
    if FarolDaSerra.comprado:
        texto += "\nFarol da Serra ativo: +R$ 25 por entrega"
    if MapaMiranteSerra.comprado:
        texto += "\nMapa do mirante ativo: +10s por entrega"
    if VendedoraDaSerra.comprada:
        texto += "\n" + VendedoraDaSerra.rotulo()
    if GerenteDaFaccao.ativo:
        texto += "\n" + GerenteDaFaccao.rotulo()
    _rotulo.text = texto
