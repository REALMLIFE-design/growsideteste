extends Node
class_name HierarquiaDeChefaos

const ORDEM := ["teo", "nina", "caio", "bia", "ricardo", "lucia"]
const CHEFAOS := {
    "teo": {
        "nome": "Téo do Armazém",
        "papel": "fornecedor_arma",
        "poder": 2,
        "custo": 30,
        "recompensa": 140,
    },
    "nina": {
        "nome": "Nina da Fazenda",
        "papel": "fornecedor_droga",
        "poder": 2,
        "custo": 25,
        "recompensa": 140,
    },
    "caio": {
        "nome": "Caio do Beco",
        "papel": "contato_rua",
        "poder": 3,
        "custo": 40,
        "recompensa": 180,
    },
    "bia": {
        "nome": "Bia do QG",
        "papel": "gerente_logistica",
        "poder": 3,
        "custo": 50,
        "recompensa": 200,
    },
    "ricardo": {
        "nome": "Ricardo do Cerro",
        "papel": "chefe_faccao",
        "poder": 5,
        "custo": 80,
        "recompensa": 300,
    },
    "lucia": {
        "nome": "Lúcia das Alamedas",
        "papel": "chefe_rival",
        "poder": 5,
        "custo": 80,
        "recompensa": 300,
    },
}
const ORDEM_TRABALHADORES := ["davi", "miguel", "lucas"]
const TRABALHADORES := {
    "davi": {
        "nome": "Davi do Volante",
        "idade": 19,
        "custo": 200,
        "trabalhos": ["missoes_dinheiro", "invasao_mansoes", "roubo_casas", "roubo_carros", "plantio_sementes", "fabricacao_qg", "fuga_moto", "fuga_carro", "procura_armas", "criar_arma", "desmanche", "negociacoes_ilegais", "venda_droga_pista", "entregador", "motoboy", "laranja", "cobrador"],
    },
    "miguel": {
        "nome": "Miguel da Rua",
        "idade": 20,
        "custo": 250,
        "trabalhos": ["recrutamento", "guerra_faccao", "venda_itens", "vender_arma", "vender_droga", "vendedor", "olheiro", "cartao", "negociacao_veiculos", "fuga_moto", "fuga_carro"],
    },
    "lucas": {
        "nome": "Lucas do Comério",
        "idade": 21,
        "custo": 300,
        "trabalhos": ["vender_drogas_luna", "entrega_municoes", "compra_armas_guerra", "emprego_novo", "cozinhar", "assalto_lojinha", "hackeamento", "tunagem", "lavagem", "produzir_droga", "gerente", "cuidador", "zelador", "faxina", "ronda"],
    },
}
const TRABALHOS := {
    "entregador": {"nome": "Entregador Smokeway", "pagamento": 120, "sujo": true, "calor": 4.0},
    "motoboy": {"nome": "Motoboy de frete", "pagamento": 90, "sujo": true, "calor": 3.0},
    "laranja": {"nome": "Bico de laranja", "pagamento": 90, "sujo": true, "calor": 2.0},
    "cobrador": {"nome": "Cobrador do ônibus", "pagamento": 40, "sujo": false, "calor": 1.0},
    "vendedor": {"nome": "Vendor na esquina", "pagamento": 60, "sujo": false, "calor": 3.0},
    "olheiro": {"nome": "Olheiro da quadra", "pagamento": 35, "sujo": false, "calor": 0.0, "alivio": 2.0},
    "cartao": {"nome": "Cartão clonado", "pagamento": 220, "sujo": true, "calor": 6.0},
    "lavagem": {"nome": "Lavagem de grana", "pagamento": 0, "sujo": true, "calor": 0.0, "lavagem": 0.75, "chefe": "bia"},
    "criar_arma": {"nome": "Criar arma", "pagamento": 0, "sujo": false, "calor": 4.0, "pecas": 2, "custo": 50, "chefe": "teo"},
    "desmanche": {"nome": "Desmanche de arma", "pagamento": 30, "sujo": true, "calor": 2.0, "pecas_ganhas": 2, "chefe": "teo"},
    "produzir_droga": {"nome": "Produzir droga", "pagamento": 0, "sujo": false, "calor": 1.0, "brisa": 3, "chefe": "nina"},
    "vender_arma": {"nome": "Vender arma", "pagamento": 50, "sujo": false, "calor": 2.0, "chefe": "teo"},
    "vender_droga": {"nome": "Vender droga", "pagamento": 35, "sujo": false, "calor": 1.0, "chefe": "nina"},
    "gerente": {"nome": "Gerência da facção", "pagamento": 80, "sujo": false, "calor": 0.0},
    "cuidador": {"nome": "Cuidador do roçado", "pagamento": 0, "sujo": false, "calor": 1.0, "brisa": 2},
    "zelador": {"nome": "Zelador do prédio", "pagamento": 80, "sujo": false, "calor": 1.0},
    "faxina": {"nome": "Faxina do ponto", "pagamento": 25, "sujo": true, "calor": 0.0, "alivio": 12.0},
    "ronda": {"nome": "Ronda da cidade", "pagamento": 40, "sujo": false, "calor": 3.0},
    "missoes_dinheiro": {"nome": "Missão para ganhar dinheiro", "pagamento": 70, "sujo": true, "calor": 2.0},
    "invasao_mansoes": {"nome": "Invasão de mansões", "pagamento": 180, "sujo": true, "calor": 8.0},
    "roubo_casas": {"nome": "Roubo de casas", "pagamento": 150, "sujo": true, "calor": 7.0},
    "roubo_carros": {"nome": "Roubo de carros", "pagamento": 160, "sujo": true, "calor": 7.0},
    "plantio_sementes": {"nome": "Plantio de sementes", "pagamento": 0, "sujo": false, "calor": 1.0, "sementes": 2},
    "fabricacao_qg": {"nome": "Fabricação no QG", "pagamento": 0, "sujo": false, "calor": 3.0, "consome_sementes": 1, "brisa": 4},
    "recrutamento": {"nome": "Recrutamento do grupo", "pagamento": 60, "sujo": false, "calor": 0.0, "respecto": 1},
    "fuga_moto": {"nome": "Fuga de moto", "pagamento": 90, "sujo": true, "calor": 4.0},
    "fuga_carro": {"nome": "Fuga de carro", "pagamento": 110, "sujo": true, "calor": 5.0},
    "procura_armas": {"nome": "Procurar armas nas casas", "pagamento": 0, "sujo": false, "calor": 5.0, "arma": 1},
    "negociacoes_ilegais": {"nome": "Negociações ilegais", "pagamento": 100, "sujo": true, "calor": 4.0},
    "venda_droga_pista": {"nome": "Venda de drogas na pista", "pagamento": 45, "sujo": false, "calor": 2.0, "requer_brisa": 1, "consome_brisa": 1},
    "venda_itens": {"nome": "Venda de itens", "pagamento": 70, "sujo": false, "calor": 2.0},
    "guerra_faccao": {"nome": "Guerra de facção", "pagamento": 100, "sujo": true, "calor": 6.0, "respecto": 1},
    "vender_drogas_luna": {"nome": "Venda de drogas com Luna", "pagamento": 40, "sujo": false, "calor": 2.0, "requer_brisa": 1, "consome_brisa": 1},
    "negociacao_veiculos": {"nome": "Negociação de veículos", "pagamento": 120, "sujo": false, "calor": 1.0},
    "entrega_municoes": {"nome": "Entrega de munições", "pagamento": 140, "sujo": true, "calor": 5.0, "requer_arma": 1, "consome_arma": 1},
    "compra_armas_guerra": {"nome": "Compra de armas para guerra", "pagamento": 0, "sujo": false, "calor": 4.0, "custo": 100, "arma": 1},
    "emprego_novo": {"nome": "Novo emprego", "pagamento": 50, "sujo": false, "calor": 0.0},
    "cozinhar": {"nome": "Cozinhar no novo trabalho", "pagamento": 45, "sujo": false, "calor": 0.0},
    "assalto_lojinha": {"nome": "Assalto a lojinha", "pagamento": 130, "sujo": true, "calor": 6.0},
    "hackeamento": {"nome": "Hackeamento", "pagamento": 100, "sujo": true, "calor": 5.0},
    "tunagem": {"nome": "Tunagem de veículos", "pagamento": 90, "sujo": false, "calor": 1.0},
}
const PRECO_VENDA_DROGA := 35
const RENDIMENTO_DROGA := 3
const RESP_RANK_FINAL := 3
const MISSOES_PARA_FINAL := 2

static var alianca := ""
static var estoque := {"arma": 0, "pecas": 0}
static var missao_atual := {}
static var missoes_concluidas := 0
static var respeito := 0
static var lado_final := ""
static var trabalhadores_contratados := {}
static var trabalhos_atribuidos := {}
static var trabalhos_feitos := {}

var _rotulo: Label
var _opcoes: OptionButton
var _opcoes_trabalhador: OptionButton
var _opcoes_trabalho: OptionButton

static func requisitos_missao(id: String) -> Dictionary:
    if not CHEFAOS.has(id):
        return {}
    match str(CHEFAOS[id]["papel"]):
        "fornecedor_arma":
            return {"arma": 2}
        "fornecedor_droga":
            return {"droga": 3}
        "contato_rua":
            return {"arma": 1, "droga": 1}
        "gerente_logistica":
            return {"arma": 2, "droga": 2}
        _:
            return {"arma": 3, "droga": 3}

static func aceitar_alianca(id: String) -> bool:
    if not CHEFAOS.has(id):
        return false
    if alianca == id:
        return true
    alianca = id
    missao_atual = {}
    return true

static func comprar_arma() -> bool:
    if alianca != "teo":
        return false
    if not Grana.gastar(int(CHEFAOS["teo"]["custo"])):
        return false
    estoque["arma"] += 1
    return true

static func comprar_semente() -> bool:
    if alianca != "nina":
        return false
    if not Grana.gastar(int(CHEFAOS["nina"]["custo"])):
        return false
    Grana.sementes += 1
    return true

static func produzir_droga() -> int:
    if alianca != "nina" or Grana.sementes <= 0:
        return 0
    Grana.sementes -= 1
    Grana.brisa += RENDIMENTO_DROGA
    Calor.adicionar(1.0)
    return RENDIMENTO_DROGA

static func vender_arma() -> int:
    if int(estoque.get("arma", 0)) <= 0 or not GerenteDaFaccao.ativo:
        return 0
    estoque["arma"] -= 1
    return GerenteDaFaccao.vender_arma()

static func vender_droga() -> int:
    if Grana.brisa <= 0:
        return 0
    Grana.brisa -= 1
    Grana.adicionar(PRECO_VENDA_DROGA)
    Calor.adicionar(1.0)
    return PRECO_VENDA_DROGA

static func aceitar_missao(id: String) -> bool:
    if alianca != id or not missao_atual.is_empty() or not CHEFAOS.has(id):
        return false
    missao_atual = {
        "chefe": id,
        "requisitos": requisitos_missao(id),
        "recompensa": int(CHEFAOS[id]["recompensa"]),
    }
    return true

static func cumprir_missao() -> int:
    if missao_atual.is_empty():
        return 0
    var requisitos: Dictionary = missao_atual.get("requisitos", {})
    if requisitos.is_empty():
        return 0
    for tipo in requisitos:
        var quantidade := int(requisitos[tipo])
        if tipo == "arma" and int(estoque.get("arma", 0)) < quantidade:
            return 0
        if tipo == "droga" and Grana.brisa < quantidade:
            return 0
    for tipo in requisitos:
        var quantidade := int(requisitos[tipo])
        if tipo == "arma":
            estoque["arma"] -= quantidade
        elif tipo == "droga":
            Grana.brisa -= quantidade
    var recompensa := int(missao_atual.get("recompensa", 0))
    Grana.adicionar(recompensa)
    Calor.adicionar(2.0)
    respeito += 1
    missoes_concluidas += 1
    missao_atual = {}
    return recompensa

static func escolher_lado_final(id: String) -> bool:
    if not CHEFAOS.has(id):
        return false
    if int(CHEFAOS[id]["poder"]) < 4:
        return false
    if respeito < RESP_RANK_FINAL or missoes_concluidas < MISSOES_PARA_FINAL:
        return false
    lado_final = id
    return true

static func trabalho_disponivel(trabalho: String) -> bool:
    if not TRABALHOS.has(trabalho):
        return false
    var chefe := str(TRABALHOS[trabalho].get("chefe", ""))
    return chefe.is_empty() or alianca == chefe

static func contratar_trabalhador(id: String) -> bool:
    if not TRABALHADORES.has(id) or trabalhadores_contratados.has(id):
        return false
    if alianca.is_empty():
        return false
    if not Grana.gastar(int(TRABALHADORES[id]["custo"])):
        return false
    trabalhadores_contratados[id] = true
    var primeiros: Array = TRABALHADORES[id]["trabalhos"]
    for trabalho in primeiros:
        if trabalho_disponivel(str(trabalho)):
            trabalhos_atribuidos[id] = str(trabalho)
            break
    return true

static func atribuir_trabalho(id: String, trabalho: String) -> bool:
    if not TRABALHADORES.has(id) or not trabalhadores_contratados.has(id):
        return false
    if not TRABALHOS.has(trabalho) or not trabalho_disponivel(trabalho):
        return false
    if not TRABALHADORES[id]["trabalhos"].has(trabalho):
        return false
    trabalhos_atribuidos[id] = trabalho
    return true

static func executar_trabalho(id: String) -> int:
    if not trabalhadores_contratados.has(id):
        return 0
    var trabalho := str(trabalhos_atribuidos.get(id, ""))
    if not TRABALHOS.has(trabalho) or not trabalho_disponivel(trabalho):
        return 0
    var dados: Dictionary = TRABALHOS[trabalho]
    if trabalho == "criar_arma":
        if int(estoque.get("pecas", 0)) < int(dados["pecas"]):
            return 0
        if not Grana.gastar(int(dados["custo"])):
            return 0
        estoque["pecas"] = int(estoque["pecas"]) - int(dados["pecas"])
        estoque["arma"] = int(estoque.get("arma", 0)) + 1
        Calor.adicionar(float(dados["calor"]))
        _registrar_trabalho(id)
        return 1
    if trabalho == "desmanche":
        if int(estoque.get("arma", 0)) <= 0:
            return 0
        estoque["arma"] = int(estoque["arma"]) - 1
        estoque["pecas"] = int(estoque.get("pecas", 0)) + int(dados["pecas_ganhas"])
        Grana.grana_suja += int(dados["pagamento"])
        Calor.adicionar(float(dados["calor"]))
        _registrar_trabalho(id)
        return int(dados["pagamento"])
    if trabalho == "produzir_droga":
        if Grana.sementes <= 0:
            return 0
        Grana.sementes -= 1
        Grana.brisa += int(dados["brisa"])
        Calor.adicionar(float(dados["calor"]))
        _registrar_trabalho(id)
        return int(dados["brisa"])
    if trabalho == "vender_arma":
        var recebido_arma := vender_arma()
        if recebido_arma <= 0:
            return 0
        _registrar_trabalho(id)
        return recebido_arma
    if trabalho == "vender_droga":
        var recebido_droga := vender_droga()
        if recebido_droga <= 0:
            return 0
        _registrar_trabalho(id)
        return recebido_droga
    if trabalho == "lavagem":
        if Grana.grana_suja <= 0:
            return 0
        var limpo := int(Grana.grana_suja * float(dados["lavagem"]))
        Grana.adicionar(limpo)
        Grana.grana_suja = 0
        _registrar_trabalho(id)
        return limpo
    if trabalho == "cuidador":
        Grana.brisa += int(dados["brisa"])
        Calor.adicionar(float(dados["calor"]))
        _registrar_trabalho(id)
        return int(dados["brisa"])
    if dados.has("requer_arma") and int(estoque.get("arma", 0)) < int(dados["requer_arma"]):
        return 0
    if dados.has("requer_sementes") and Grana.sementes < int(dados["requer_sementes"]):
        return 0
    if dados.has("requer_brisa") and Grana.brisa < int(dados["requer_brisa"]):
        return 0
    if dados.has("requer_grana_suja") and Grana.grana_suja < int(dados["requer_grana_suja"]):
        return 0
    if dados.has("custo") and not Grana.gastar(int(dados["custo"])):
        return 0
    if dados.has("consome_arma"):
        estoque["arma"] = int(estoque.get("arma", 0)) - int(dados["consome_arma"])
    if dados.has("consome_sementes"):
        Grana.sementes -= int(dados["consome_sementes"])
    if dados.has("consome_brisa"):
        Grana.brisa -= int(dados["consome_brisa"])
    if dados.has("sementes"):
        Grana.sementes += int(dados["sementes"])
    if dados.has("arma"):
        estoque["arma"] = int(estoque.get("arma", 0)) + int(dados["arma"])
    if dados.has("brisa"):
        Grana.brisa += int(dados["brisa"])
    if dados.has("respecto"):
        respeito += int(dados["respecto"])
    var pagamento := int(dados["pagamento"])
    if bool(dados["sujo"]):
        Grana.grana_suja += pagamento
    else:
        Grana.adicionar(pagamento)
    if float(dados["calor"]) > 0.0:
        Calor.adicionar(float(dados["calor"]))
    if dados.has("alivio"):
        Calor.nivel = maxf(Calor.nivel - float(dados["alivio"]), 0.0)
    if trabalho == "ronda" or trabalho == "vendedor":
        CidadeViva.registrar_acao("esquina")
    _registrar_trabalho(id)
    return pagamento

static func _registrar_trabalho(id: String) -> void:
    trabalhos_feitos[id] = int(trabalhos_feitos.get(id, 0)) + 1
    if int(trabalhos_feitos[id]) % 3 == 0:
        respeito += 1

static func rotulo() -> String:
    var texto := "HIERARQUIA DE CHEFÕES\n"
    if alianca.is_empty():
        texto += "Aliança: nenhuma\n"
    else:
        texto += "Aliança: %s\n" % CHEFAOS[alianca]["nome"]
    texto += "Carteira: %s\n" % Grana.formatar()
    texto += "Estoque: %d arma(s) | %d semente(s) | %d droga(s)\n" % [
        int(estoque.get("arma", 0)), Grana.sementes, Grana.brisa]
    texto += "Peças: %d\n" % int(estoque.get("pecas", 0))
    if missao_atual.is_empty():
        texto += "Missão: nenhuma\n"
    else:
        texto += "Missão: %s\n" % CHEFAOS[str(missao_atual["chefe"])]["nome"]
    texto += "Respeito: %d | Missões: %d\n" % [respeito, missoes_concluidas]
    if lado_final.is_empty():
        texto += "Lado final: não escolhido\n"
    else:
        texto += "Lado final: %s\n" % CHEFAOS[lado_final]["nome"]
    texto += "TRABALHADORES\n"
    for id in ORDEM_TRABALHADORES:
        if not trabalhadores_contratados.has(id):
            continue
        var trabalho := str(trabalhos_atribuidos.get(id, ""))
        var nome_trabalho := "sem atribuir"
        if TRABALHOS.has(trabalho):
            nome_trabalho = str(TRABALHOS[trabalho]["nome"])
        texto += "%s (%d anos): %s | %d serviços\n" % [
            str(TRABALHADORES[id]["nome"]), int(TRABALHADORES[id]["idade"]),
            nome_trabalho, int(trabalhos_feitos.get(id, 0))]
    return texto

func _ready() -> void:
    _montar_painel()
    _atualizar_painel()

func _montar_painel() -> void:
    var hud := CanvasLayer.new()
    hud.layer = 62
    add_child(hud)
    var painel := PanelContainer.new()
    painel.set_anchors_preset(Control.PRESET_CENTER_RIGHT)
    painel.offset_left = -410.0
    painel.offset_right = -18.0
    painel.offset_top = -360.0
    painel.offset_bottom = 360.0
    hud.add_child(painel)
    var caixa := VBoxContainer.new()
    painel.add_child(caixa)
    _rotulo = Label.new()
    _rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    _rotulo.add_theme_font_size_override("font_size", 17)
    caixa.add_child(_rotulo)
    _opcoes = OptionButton.new()
    for indice in ORDEM.size():
        var id: String = ORDEM[indice]
        _opcoes.add_item(str(CHEFAOS[id]["nome"]))
        _opcoes.set_item_metadata(indice, id)
    caixa.add_child(_opcoes)
    caixa.add_child(_criar_botao("ALIAR CHEFE SELECIONADO", _aliar_selecionado))
    caixa.add_child(_criar_botao("COMPRAR ARMA", _comprar_arma))
    caixa.add_child(_criar_botao("COMPRAR SEMENTE", _comprar_semente))
    caixa.add_child(_criar_botao("PRODUZIR DROGA", _produzir_droga))
    caixa.add_child(_criar_botao("VENDER ARMA", _vender_arma))
    caixa.add_child(_criar_botao("VENDER DROGA", _vender_droga))
    caixa.add_child(_criar_botao("ACEITAR MISSION", _aceitar_missao))
    caixa.add_child(_criar_botao("CUMPRIR MISSION", _cumprir_missao))
    caixa.add_child(_criar_botao("ESCOLHER LADO FINAL", _escolher_lado_final))
    _opcoes_trabalhador = OptionButton.new()
    for indice in ORDEM_TRABALHADORES.size():
        var id: String = ORDEM_TRABALHADORES[indice]
        _opcoes_trabalhador.add_item("%s (%d anos)" % [
            str(TRABALHADORES[id]["nome"]), int(TRABALHADORES[id]["idade"])])
        _opcoes_trabalhador.set_item_metadata(indice, id)
    _opcoes_trabalhador.item_selected.connect(_ao_mudar_trabalhador)
    caixa.add_child(_opcoes_trabalhador)
    caixa.add_child(_criar_botao("CONTRATAR Working", _contratar_trabalhador))
    _opcoes_trabalho = OptionButton.new()
    caixa.add_child(_opcoes_trabalho)
    caixa.add_child(_criar_botao("ATRIBUIR Working", _atribuir_trabalho))
    caixa.add_child(_criar_botao("EXECTAR Working", _executar_trabalho))
    _atualizar_opcoes_trabalho()

func _criar_botao(texto: String, acao: Callable) -> Button:
    var botao := Button.new()
    botao.text = texto
    botao.pressed.connect(acao)
    return botao

func _id_selecionado() -> String:
    if _opcoes == null or _opcoes.selected < 0:
        return ""
    return str(_opcoes.get_item_metadata(_opcoes.selected))

func _id_trabalhador_selecionado() -> String:
    if _opcoes_trabalhador == null or _opcoes_trabalhador.selected < 0:
        return ""
    return str(_opcoes_trabalhador.get_item_metadata(_opcoes_trabalhador.selected))

func _id_trabalho_selecionado() -> String:
    if _opcoes_trabalho == null or _opcoes_trabalho.selected < 0:
        return ""
    return str(_opcoes_trabalho.get_item_metadata(_opcoes_trabalho.selected))

func _ao_mudar_trabalhador(_indice: int) -> void:
    _atualizar_opcoes_trabalho()
    _atualizar_painel()

func _atualizar_opcoes_trabalho() -> void:
    if _opcoes_trabalho == null:
        return
    _opcoes_trabalho.clear()
    var id := _id_trabalhador_selecionado()
    if not TRABALHADORES.has(id):
        return
    var trabalhos: Array = TRABALHADORES[id]["trabalhos"]
    for indice in trabalhos.size():
        var trabalho := str(trabalhos[indice])
        _opcoes_trabalho.add_item(str(TRABALHOS[trabalho]["nome"]))
        _opcoes_trabalho.set_item_metadata(indice, trabalho)

func _aliar_selecionado() -> void:
    aceitar_alianca(_id_selecionado())
    _atualizar_painel()

func _comprar_arma() -> void:
    comprar_arma()
    _atualizar_painel()

func _comprar_semente() -> void:
    comprar_semente()
    _atualizar_painel()

func _produzir_droga() -> void:
    produzir_droga()
    _atualizar_painel()

func _vender_arma() -> void:
    vender_arma()
    _atualizar_painel()

func _vender_droga() -> void:
    vender_droga()
    _atualizar_painel()

func _aceitar_missao() -> void:
    aceitar_missao(alianca)
    _atualizar_painel()

func _cumprir_missao() -> void:
    cumprir_missao()
    _atualizar_painel()

func _escolher_lado_final() -> void:
    escolher_lado_final(_id_selecionado())
    _atualizar_painel()

func _contratar_trabalhador() -> void:
    contratar_trabalhador(_id_trabalhador_selecionado())
    _atualizar_opcoes_trabalho()
    _atualizar_painel()

func _atribuir_trabalho() -> void:
    atribuir_trabalho(_id_trabalhador_selecionado(), _id_trabalho_selecionado())
    _atualizar_painel()

func _executar_trabalho() -> void:
    executar_trabalho(_id_trabalhador_selecionado())
    _atualizar_painel()

func _atualizar_painel() -> void:
    if _rotulo != null:
        _rotulo.text = rotulo()
