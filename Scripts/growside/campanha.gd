extends Node3D
class_name CampanhaDaBrisa

const CAPITULOS := [
    {"id": "primeiro_passo", "titulo": "O primeiro passo", "descricao": "Transformar o backyard em um negócio.", "recompensa": 100, "calor": 2.0},
    {"id": "nome_na_rua", "titulo": "O nome na rua", "descricao": "Fazer a cidade conhecer o Smoke Way.", "recompensa": 180, "calor": 4.0},
    {"id": "equipe", "titulo": "A equipe", "descricao": "Reunir pessoas dispostas a lutar pelo nome.", "recompensa": 250, "calor": 6.0},
    {"id": "rival", "titulo": "A rival", "descricao": "Enfrentar a South Side sem perder a cabeça.", "recompensa": 400, "calor": 8.0},
    {"id": "imperio", "titulo": "O império", "descricao": "Decidir o futuro of the block.", "recompensa": 700, "calor": 12.0},
]

const DICAS := {
    "primeiro_passo": "Comece pelo backyard: plante, colha e faça as primeiras vendas.",
    "nome_na_rua": "Trabalhe o corner e o stand para a cidade conhecer o Smoke Way.",
    "equipe": "Recrute Big Tony, Roxy, Cass Vane e Ivy e cuide do vínculo da equipe.",
    "rival": "Observe a South Side, evite a blitz e escolha entre força ou estratégia.",
    "imperio": "Junte dinheiro, respeito e controle da cidade para decidir o futuro of the block.",
}

static var capitulo := 0
static var concluidos := 0
static var respeito := 0
static var escolhas := {}
static var opcao_ativa := ""
static var entradas := {}

var _rotulo: Label

static func capitulo_atual() -> Dictionary:
    if capitulo < 0 or capitulo >= CAPITULOS.size():
        return {}
    return CAPITULOS[capitulo]

static func registrar_diario(id: String) -> bool:
    if not DICAS.has(id) or bool(entradas.get(id, false)):
        return false
    entradas[id] = true
    return true

static func total_diario() -> int:
    var total := 0
    for id in DICAS:
        if bool(entradas.get(id, false)):
            total += 1
    return total

static func diario() -> String:
    var texto := "DIÁRIO DA CAMPANHA | %d/%d" % [total_diario(), CAPITULOS.size()]
    for id in DICAS:
        if bool(entradas.get(id, false)):
            texto += "\n✓ " + str(DICAS[id])
    if total_diario() == 0:
        texto += "\nConclua capítulos para registrar dicas."
    return texto

static func escolher(opcao: String) -> bool:
    if capitulo >= CAPITULOS.size() or not opcao_ativa.is_empty():
        return false
    var escolha := opcao.to_upper()
    if escolha != "A" and escolha != "B":
        return false
    var atual := capitulo_atual()
    opcao_ativa = escolha
    escolhas[str(atual["id"])] = escolha
    if escolha == "A":
        Grana.adicionar(80)
        Calor.adicionar(5.0)
    else:
        Calor.nivel = maxf(0.0, Calor.nivel - 3.0)
        respeito += 1
    return true

static func concluir_capitulo() -> int:
    if capitulo >= CAPITULOS.size() or opcao_ativa.is_empty():
        return 0
    var atual := capitulo_atual()
    var recompensa := int(atual["recompensa"])
    Grana.adicionar(recompensa)
    Calor.adicionar(float(atual["calor"]))
    concluidos += 1
    registrar_diario(str(atual["id"]))
    capitulo += 1
    opcao_ativa = ""
    return recompensa

static func rotulo() -> String:
    if capitulo >= CAPITULOS.size():
        return "CAMPANHA v10 | império construído | capítulos %d/%d" % [concluidos, CAPITULOS.size()]
    var atual := capitulo_atual()
    var escolha := opcao_ativa if not opcao_ativa.is_empty() else "escolha A ou B"
    return "CAMPANHA v10 | capítulo %d/%d\n%s\n%s\nEscolha: %s" % [
        capitulo + 1,
        CAPITULOS.size(),
        atual["titulo"],
        atual["descricao"],
        escolha,
    ]

func _ready() -> void:
    _montar_cenario()
    _montar_painel()
    _atualizar_painel()

func _montar_cenario() -> void:
    var plataforma := MeshInstance3D.new()
    var base := BoxMesh.new()
    base.size = Vector3(10, 0.25, 10)
    plataforma.mesh = base
    plataforma.position.y = -0.13
    add_child(plataforma)
    var placa := Label3D.new()
    placa.text = "DO BAIRRO AO IMPÉRIO"
    placa.font_size = 56
    placa.pixel_size = 0.008
    placa.position = Vector3(0, 4.0, -2)
    placa.billboard = BaseMaterial3D.BILLBOARD_ENABLED
    add_child(placa)

func _montar_painel() -> void:
    var hud := CanvasLayer.new()
    hud.layer = 59
    add_child(hud)
    var painel := PanelContainer.new()
    painel.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    painel.offset_left = -220.0
    painel.offset_right = 220.0
    painel.offset_top = -250.0
    painel.offset_bottom = -18.0
    hud.add_child(painel)
    var caixa := VBoxContainer.new()
    painel.add_child(caixa)
    _rotulo = Label.new()
    _rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    _rotulo.add_theme_font_size_override("font_size", 18)
    caixa.add_child(_rotulo)
    caixa.add_child(_criar_botao("IR PARA O CAPÍTULO", _ir_para_capitulo))
    var botoes_escolha := HBoxContainer.new()
    caixa.add_child(botoes_escolha)
    botoes_escolha.add_child(_criar_botao("ESCOLHER A", _escolher_a))
    botoes_escolha.add_child(_criar_botao("ESCOLHER B", _escolher_b))
    caixa.add_child(_criar_botao("CONCLUIR CAPÍTULO", _concluir))
    caixa.add_child(_criar_botao("ABRIR DIÁRIO", _abrir_diario))

func _criar_botao(texto: String, acao: Callable) -> Button:
    var botao := Button.new()
    botao.text = texto
    botao.pressed.connect(acao)
    return botao

func _ir_para_capitulo() -> void:
    var player := get_tree().get_first_node_in_group("Player")
    if player is Node3D:
        player.global_position = global_position + Vector3(0, 1, 5)

func _escolher_a() -> void:
    escolher("A")
    _atualizar_painel()

func _escolher_b() -> void:
    escolher("B")
    _atualizar_painel()

func _concluir() -> void:
    concluir_capitulo()
    _atualizar_painel()

func _abrir_diario() -> void:
    if _rotulo != null:
        _rotulo.text = diario()

func _atualizar_painel() -> void:
    if _rotulo != null:
        _rotulo.text = rotulo()
