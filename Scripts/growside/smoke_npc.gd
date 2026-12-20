extends Node
class_name SmokeNPC

const NPCS := {
    "davi": {
        "nome": "Davi do Volante",
        "idade": 19,
        "trabalhos": ["moto_taxista", "entregas", "fuga", "roubo_carros", "desmanche", "corridas_ilegais"],
    },
    "miguel": {
        "nome": "Miguel da Rua",
        "idade": 20,
        "trabalhos": ["venda_drogas", "venda_armas", "fabricacao_armas", "contratos_ilegais", "hackeamento", "assalto_lojinha"],
    },
    "lucas": {
        "nome": "Lucas do Comério",
        "idade": 21,
        "trabalhos": ["cozinhar", "trabalho_novo", "tunagem", "hackeamento", "jornalista"],
    },
    "arthur": {
        "nome": "Arthur da Patrulha",
        "idade": 22,
        "trabalhos": ["policial", "patrulha", "investigacao", "infiltrado"],
        "familia": {"parceiro": "Camila"},
    },
    "gabriel": {
        "nome": "Gabriel do Hospital",
        "idade": 23,
        "trabalhos": ["medico", "reanimacao"],
        "familia": {"parceiro": "Renata"},
    },
    "sophia": {
        "nome": "Sophia",
        "idade": 21,
        "trabalhos": ["corretor", "gerencia", "lavagem"],
    },
    "bia": {
        "nome": "Bia do QG",
        "idade": 20,
        "trabalhos": ["mechanico", "reparacao", "fabricacao_armas", "producao_drogas"],
    },
    "lucia": {
        "nome": "Lúcia das Alamedas",
        "idade": 22,
        "trabalhos": ["jornalista", "corretor", "venda_itens", "guerra_faccao", "recrutamento", "negociacoes"],
    },
    "teo": {
        "nome": "Téo do Armazém",
        "idade": 23,
        "trabalhos": ["fabricacao_armas", "venda_armas", "negociacoes"],
    },
    "nina": {
        "nome": "Nina da Fazenda",
        "idade": 19,
        "trabalhos": ["plantio", "producao_drogas", "venda_drogas"],
    },
    "caio": {
        "nome": "Caio do Beco",
        "idade": 20,
        "trabalhos": ["pickpocket", "roubo_npc", "roubo_casas", "assalto_lojinha", "venda_drogas", "roubo_carros", "desmanche"],
    },
    "ricardo": {
        "nome": "Ricardo do Cerro",
        "idade": 23,
        "trabalhos": ["guerra_faccao", "roubo_cegonha", "airdrop", "corridas_ilegais"],
    },
    "igor": {
        "nome": "Igor do Beco",
        "idade": 22,
        "trabalhos": ["venda_drogas", "roubo_carros", "desmanche", "fuga"],
    },
    "marina": {
        "nome": "Marina",
        "idade": 21,
        "trabalhos": ["cozinhar", "venda_itens", "jornalista"],
        "familia": {"parceiro": "Daniel"},
    },
    "daniel": {
        "nome": "Daniel",
        "idade": 23,
        "trabalhos": ["mechanico", "entregas", "cozinhar"],
        "familia": {"parceiro": "Marina"},
    },
}

const CATEGORIAS_NPCS := {
    "meus_npcs": {"nome": "Meus NPCs", "npcs": ["davi", "miguel", "lucas", "sophia", "bia", "teo"]},
    "outras_faccoes": {"nome": "NPCs de outras facções", "npcs": ["ricardo", "lucia"]},
    "crime_de_rua": {"nome": "NPCs do crime de rua", "npcs": ["caio", "nina", "igor"]},
    "normais": {"nome": "NPCs normais", "npcs": ["arthur", "gabriel", "marina", "daniel"]},
}

const TRABALHOS := {
    "moto_taxista": {"nome": "Moto taxista", "pagamento": 60, "sujo": false, "calor": 1.0},
    "entregas": {"nome": "Entregas", "pagamento": 80, "sujo": false, "calor": 1.0},
    "policial": {"nome": "Policial", "pagamento": 100, "sujo": false, "calor": 0.0},
    "patrulha": {"nome": "Patrulha", "pagamento": 90, "sujo": false, "calor": 0.0},
    "investigacao": {"nome": "Investigação", "pagamento": 120, "sujo": false, "calor": 0.0},
    "infiltrado": {"nome": "Infiltrado", "pagamento": 150, "sujo": false, "calor": 2.0},
    "medico": {"nome": "Médico", "pagamento": 100, "sujo": false, "calor": 0.0},
    "reanimacao": {"nome": "Reanimação", "pagamento": 80, "sujo": false, "calor": 0.0},
    "jornalista": {"nome": "Jornalista", "pagamento": 70, "sujo": false, "calor": 0.0},
    "corretor": {"nome": "Corretor / imobiliária", "pagamento": 120, "sujo": false, "calor": 0.0},
    "mechanico": {"nome": "Mecânico", "pagamento": 90, "sujo": false, "calor": 0.0},
    "reparacao": {"nome": "Reparação de veículos", "pagamento": 70, "sujo": false, "calor": 0.0},
    "cozinhar": {"nome": "Cozinhar", "pagamento": 45, "sujo": false, "calor": 0.0},
    "tunagem": {"nome": "Tunagem", "pagamento": 90, "sujo": false, "calor": 1.0},
    "trabalho_novo": {"nome": "Novo emprego", "pagamento": 50, "sujo": false, "calor": 0.0},
    "gerencia": {"nome": "Gerência financeira", "pagamento": 80, "sujo": false, "calor": 0.0},
    "venda_itens": {"nome": "Venda de itens", "pagamento": 70, "sujo": false, "calor": 2.0},
    "venda_drogas": {"nome": "Venda de drogas", "pagamento": 40, "sujo": false, "calor": 2.0},
    "venda_armas": {"nome": "Venda de pistola pequena", "pagamento": 50, "sujo": false, "calor": 2.0},
    "fabricacao_armas": {"nome": "Fabricação de pistola pequena", "pagamento": 0, "sujo": false, "calor": 4.0, "custo": 50, "arma": 1},
    "desmanche": {"nome": "Desmanche", "pagamento": 30, "sujo": true, "calor": 2.0, "requer_arma": 1, "consome_arma": 1, "pecas": 2},
    "plantio": {"nome": "Plantio", "pagamento": 0, "sujo": false, "calor": 1.0, "sementes": 2},
    "producao_drogas": {"nome": "Produção de drogas", "pagamento": 0, "sujo": false, "calor": 1.0, "consome_sementes": 1, "brisa": 3},
    "roubo_casas": {"nome": "Roubo de residências", "pagamento": 150, "sujo": true, "calor": 7.0},
    "roubo_carros": {"nome": "Roubo de veículos", "pagamento": 160, "sujo": true, "calor": 7.0},
    "assalto_lojinha": {"nome": "Assalto a lojinha", "pagamento": 130, "sujo": true, "calor": 6.0},
    "contratos_ilegais": {"nome": "Contratos ilegais", "pagamento": 140, "sujo": true, "calor": 5.0},
    "hackeamento": {"nome": "Hackeamento de veículos", "pagamento": 100, "sujo": true, "calor": 5.0},
    "corridas_ilegais": {"nome": "Corridas ilegais", "pagamento": 110, "sujo": true, "calor": 4.0},
    "roubo_cegonha": {"nome": "Roubo a Cegonha", "pagamento": 200, "sujo": true, "calor": 8.0},
    "airdrop": {"nome": "Airdrop", "pagamento": 100, "sujo": true, "calor": 5.0},
    "pickpocket": {"nome": "Pickpocket em NPC", "pagamento": 60, "sujo": true, "calor": 3.0},
    "roubo_npc": {"nome": "Roubo por arrombamento de NPC", "pagamento": 70, "sujo": true, "calor": 3.0},
    "caixa_eletronico": {"nome": "Caixa eletrônico", "pagamento": 180, "sujo": true, "calor": 7.0},
    "lavagem": {"nome": "Lavagem de dinheiro", "pagamento": 0, "sujo": true, "calor": 0.0, "lavagem": 0.75},
    "guerra_faccao": {"nome": "Guerra de facção", "pagamento": 100, "sujo": true, "calor": 6.0, "respecto": 1},
    "recrutamento": {"nome": "Recrutamento", "pagamento": 60, "sujo": false, "calor": 0.0, "respecto": 1},
    "negociacoes": {"nome": "Negociações", "pagamento": 100, "sujo": true, "calor": 4.0},
    "fuga": {"nome": "Fuga de moto ou carro", "pagamento": 90, "sujo": true, "calor": 4.0},
}

const ITENS := {
    "agua": {"nome": "Água", "preco": 5, "tipo": "item"},
    "lanche": {"nome": "Lanche", "preco": 12, "tipo": "item"},
    "refrigerante": {"nome": "Refrigerante", "preco": 10, "tipo": "item"},
    "bebida": {"nome": "Bebida de ficção", "preco": 20, "tipo": "item"},
    "carne": {"nome": "Carne", "preco": 25, "tipo": "item"},
    "cardapio": {"nome": "Cardápio japonês", "preco": 35, "tipo": "item"},
    "semente": {"nome": "Semente", "preco": 25, "tipo": "semente"},
    "brisa": {"nome": "Brisa de ficção", "preco": 35, "tipo": "brisa"},
    "pistola_pequena": {"nome": "Beretta pequena de ficção", "preco": 80, "tipo": "arma_pequena"},
    "tat": {"nome": "TAT", "preco": 120, "tipo": "acessorio"},
    "municao": {"nome": "Munição de ficção", "preco": 20, "tipo": "item"},
    "pecas": {"nome": "Peças de ficção", "preco": 30, "tipo": "pecas"},
    "combustivel": {"nome": "Combustível", "preco": 40, "tipo": "item"},
    "roupa": {"nome": "Roupa", "preco": 60, "tipo": "item"},
    "joia": {"nome": "Joia", "preco": 100, "tipo": "item"},
    "tatuagem": {"nome": "Tatuagem", "preco": 75, "tipo": "item"},
    "bilhete": {"nome": "Bilhete de parque", "preco": 30, "tipo": "item"},
    "ficha_cassino": {"nome": "Ficha de cassette", "preco": 50, "tipo": "item"},
    "medicamento": {"nome": "Medicamento", "preco": 45, "tipo": "item"},
}

const CATEGORIAS := {
    "conveniencia": ["agua", "lanche", "refrigerante", "semente"],
    "armas": ["pistola_pequena", "municao", "pecas", "tat"],
    "bebidas": ["agua", "refrigerante", "bebida"],
    "comida": ["agua", "lanche", "carne", "cardapio"],
    "servicos": ["roupa", "joia", "tatuagem", "medicamento"],
    "combustivel": ["combustivel", "pecas"],
    "diversao": ["bilhete", "ficha_cassino", "lanche"],
}

const LOJAS := {
    "conveniencia_banco_central": {"nome": "Loja do Banco Central", "categoria": "conveniencia"},
    "conveniencia_china": {"nome": "Loja do China", "categoria": "conveniencia"},
    "conveniencia_sandy_shores": {"nome": "Loja de Sandy Shores", "categoria": "conveniencia"},
    "conveniencia_megamall": {"nome": "Loja do MegaMall", "categoria": "conveniencia"},
    "conveniencia_posto_foguete": {"nome": "Loja Posto Foguete", "categoria": "conveniencia"},
    "conveniencia_rodovia_palomino": {"nome": "Loja da Rodovia Palomino", "categoria": "conveniencia"},
    "conveniencia_pet_shop": {"nome": "Loja do Pet Shop", "categoria": "conveniencia"},
    "conveniencia_praia": {"nome": "Loja da Praia", "categoria": "conveniencia"},
    "conveniencia_universidade": {"nome": "Loja da Universidade", "categoria": "conveniencia"},
    "conveniencia_vanilla": {"nome": "Loja do Vanilla", "categoria": "conveniencia"},
    "conveniencia_barragem": {"nome": "Loja da Barragem", "categoria": "conveniencia"},
    "conveniencia_groove": {"nome": "Loja da Groove", "categoria": "conveniencia"},
    "conveniencia_grapeseed": {"nome": "Loja Grapeseed", "categoria": "conveniencia"},
    "conveniencia_dt_01": {"nome": "Loja 01 DT", "categoria": "conveniencia"},
    "conveniencia_dt_02": {"nome": "Loja 02 DT", "categoria": "conveniencia"},
    "conveniencia_dt_03": {"nome": "Loja 03 DT", "categoria": "conveniencia"},
    "conveniencia_dt_04": {"nome": "Loja 04 DT", "categoria": "conveniencia"},
    "conveniencia_dt_05": {"nome": "Loja 05 DT", "categoria": "conveniencia"},
    "conveniencia_dt_06": {"nome": "Loja 06 DT", "categoria": "conveniencia"},
    "ammunation": {"nome": "Ammunation", "categoria": "armas"},
    "bebidas": {"nome": "Bebidas", "categoria": "bebidas"},
    "barbearia": {"nome": "Barbearia / Salão de Cabeleireiro", "categoria": "servicos"},
    "madeireira": {"nome": "Madeireira", "categoria": "conveniencia"},
    "estacionamento_marrom": {"nome": "Estacionamento Marrom", "categoria": "servicos"},
    "lavanderia": {"nome": "Lavanderia", "categoria": "servicos"},
    "estacao_trem": {"nome": "Estação de Trem", "categoria": "conveniencia"},
    "joalheria": {"nome": "Joalheria", "categoria": "servicos"},
    "usina_eletrica": {"nome": "Usina Elétrica", "categoria": "combustivel"},
    "restaurante_japones": {"nome": "Restaurante Japonês", "categoria": "comida"},
    "cassino_detroit": {"nome": "Cassino Detroit", "categoria": "diversao"},
    "niobio": {"nome": "Nióbio", "categoria": "diversao"},
    "estudio_tatuagem": {"nome": "Estúdio de Tatuagem", "categoria": "servicos"},
    "distribuidora_combustivel": {"nome": "Distribuidora de Combustível", "categoria": "combustivel"},
    "pier_45": {"nome": "Pier 45", "categoria": "conveniencia"},
    "acougue": {"nome": "Açougue", "categoria": "comida"},
    "usina_abandonada": {"nome": "Usina Abandonada", "categoria": "combustivel"},
    "parque_diversoes": {"nome": "Parque de Diversões", "categoria": "diversao"},
}

static var inventario := {}
static var empregos_feitos := {}
static var modificacoes := {}

static func npcs_da_categoria(categoria_id: String) -> Array:
    if not CATEGORIAS_NPCS.has(categoria_id):
        return []
    return CATEGORIAS_NPCS[categoria_id]["npcs"].duplicate()

static func categoria_do_npc(npc_id: String) -> String:
    for categoria_id in CATEGORIAS_NPCS:
        if npcs_da_categoria(categoria_id).has(npc_id):
            return categoria_id
    return ""

static func familia_do_npc(npc_id: String) -> Dictionary:
    if not NPCS.has(npc_id):
        return {}
    return NPCS[npc_id].get("familia", {}).duplicate()

static func acoplar_tat(arma: String, accesorio: String) -> bool:
    return ArsenalDaCidade.acoplar_tat(inventario, modificacoes, arma, accesorio)

static func quantidade_arma_rua() -> int:
    return maxi(int(inventario.get(ProgressaoDeArmas.ITEM_DE_RUA, 0)), 0)

static func arma_do_npc(_npc_id: String) -> String:
    return ProgressaoDeArmas.ARMA_DE_RUA

static func npc_pode_usar(nome_arma: String) -> bool:
    return ProgressaoDeArmas.rua_permite(nome_arma)

var _rotulo: Label
var _categoria_opcoes: OptionButton
var _npc_opcoes: OptionButton
var _emprego_opcoes: OptionButton
var _loja_opcoes: OptionButton
var _item_opcoes: OptionButton

static func executar_emprego(npc_id: String, trabalho_id: String) -> int:
    if not NPCS.has(npc_id) or not TRABALHOS.has(trabalho_id):
        return 0
    if not NPCS[npc_id]["trabalhos"].has(trabalho_id):
        return 0
    var dados: Dictionary = TRABALHOS[trabalho_id]
    if dados.has("requer_arma") and quantidade_arma_rua() < int(dados["requer_arma"]):
        return 0
    if dados.has("requer_sementes") and Grana.sementes < int(dados["requer_sementes"]):
        return 0
    if dados.has("requer_brisa") and Grana.brisa < int(dados["requer_brisa"]):
        return 0
    if dados.has("custo") and not Grana.gastar(int(dados["custo"])):
        return 0
    if dados.has("consome_arma"):
        inventario[ProgressaoDeArmas.ITEM_DE_RUA] = quantidade_arma_rua() - int(dados["consome_arma"])
    if dados.has("consome_sementes"):
        Grana.sementes -= int(dados["consome_sementes"])
    if dados.has("consome_brisa"):
        Grana.brisa -= int(dados["consome_brisa"])
    if dados.has("arma"):
        inventario[ProgressaoDeArmas.ITEM_DE_RUA] = quantidade_arma_rua() + int(dados["arma"])
    if dados.has("pecas"):
        HierarquiaDeChefaos.estoque["pecas"] = int(HierarquiaDeChefaos.estoque.get("pecas", 0)) + int(dados["pecas"])
    if dados.has("sementes"):
        Grana.sementes += int(dados["sementes"])
    if dados.has("brisa"):
        Grana.brisa += int(dados["brisa"])
    if dados.has("respecto"):
        HierarquiaDeChefaos.respeito += int(dados["respecto"])
    if dados.has("lavagem"):
        if Grana.grana_suja <= 0:
            return 0
        var limpo := int(Grana.grana_suja * float(dados["lavagem"]))
        Grana.adicionar(limpo)
        Grana.grana_suja = 0
        _registrar_emprego(npc_id)
        return limpo
    var pagamento := int(dados["pagamento"])
    if bool(dados["sujo"]):
        Grana.grana_suja += pagamento
    else:
        Grana.adicionar(pagamento)
    if float(dados["calor"]) > 0.0:
        Calor.adicionar(float(dados["calor"]))
    if trabalho_id == "caixa_eletronico":
        Investigacao.registrar_roubo_atm()
    if trabalho_id == "contratos_ilegais":
        ContratosIlegais.abrir_porte("medio")
    if trabalho_id == "corridas_ilegais" and is_instance_valid(Veiculos.carro_ativo):
        CorridasIlegais.inscrever("rua", str(Veiculos.carro_ativo.get("model_hash")))
    _registrar_emprego(npc_id)
    return pagamento

static func _registrar_emprego(npc_id: String) -> void:
    empregos_feitos[npc_id] = int(empregos_feitos.get(npc_id, 0)) + 1
    if int(empregos_feitos[npc_id]) % 3 == 0:
        HierarquiaDeChefaos.respeito += 1

static func comprar(loja_id: String, item_id: String) -> bool:
    if not LOJAS.has(loja_id) or not ITENS.has(item_id):
        return false
    var categoria := str(LOJAS[loja_id]["categoria"])
    if not CATEGORIAS.has(categoria) or not CATEGORIAS[categoria].has(item_id):
        return false
    var item: Dictionary = ITENS[item_id]
    if not Grana.gastar(int(item["preco"])):
        return false
    var quantidade := int(item.get("quantidade", 1))
    match str(item["tipo"]):
        "arma_pequena":
            inventario[item_id] = int(inventario.get(item_id, 0)) + quantidade
        "pecas":
            HierarquiaDeChefaos.estoque["pecas"] = int(HierarquiaDeChefaos.estoque.get("pecas", 0)) + quantidade
        "semente":
            Grana.sementes += quantidade
        "brisa":
            Grana.brisa += quantidade
        _:
            inventario[item_id] = int(inventario.get(item_id, 0)) + quantidade
    return true

static func rotulo() -> String:
    var texto := "CIDADE SMOKE NPC & LOJAS\n"
    texto += "Arsenal de rua: somente %s x%d\n" % [ProgressaoDeArmas.nome_exibicao(ProgressaoDeArmas.ARMA_DE_RUA), quantidade_arma_rua()]
    texto += "Catálogo: %s | SMGs: %s | Festin e TAT\n" % [", ".join(ArsenalDaCidade.PISTOLAS), ", ".join(ArsenalDaCidade.SMGS)]
    texto += "Brancas: %s\n" % ", ".join(ArsenalDaCidade.ARMAS_BRANCAS)
    texto += "Festin: PMC Sargento+ / NPD Sgt II+ | Escudo: Tática/SWAT\n"
    texto += "%d NPCs | %d pontos comerciais\n" % [NPCS.size(), LOJAS.size()]
    texto += "%d categorias de NPCs\n" % CATEGORIAS_NPCS.size()
    texto += "Carteira: %s | Grana suja: %s\n" % [Grana.formatar(), Grana.formatar_suja()]
    if inventario.is_empty():
        texto += "Inventário de compras: vazio"
    else:
        var partes: Array[String] = []
        for item_id in inventario:
            partes.append("%s x%d" % [str(ITENS[item_id]["nome"]), int(inventario[item_id])])
        texto += "Compras: %s" % ", ".join(partes)
    return texto

func _ready() -> void:
    _montar_painel()
    _atualizar_rotulo()

func _montar_painel() -> void:
    var hud := CanvasLayer.new()
    hud.layer = 63
    add_child(hud)
    var painel := PanelContainer.new()
    painel.set_anchors_preset(Control.PRESET_CENTER_LEFT)
    painel.offset_left = 18.0
    painel.offset_right = 438.0
    painel.offset_top = -360.0
    painel.offset_bottom = 360.0
    hud.add_child(painel)
    var caixa := VBoxContainer.new()
    painel.add_child(caixa)
    _rotulo = Label.new()
    _rotulo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    _rotulo.add_theme_font_size_override("font_size", 16)
    caixa.add_child(_rotulo)
    _categoria_opcoes = OptionButton.new()
    var categoria_ids: Array = CATEGORIAS_NPCS.keys()
    for indice in categoria_ids.size():
        var categoria_id := str(categoria_ids[indice])
        _categoria_opcoes.add_item(str(CATEGORIAS_NPCS[categoria_id]["nome"]))
        _categoria_opcoes.set_item_metadata(indice, categoria_id)
    _categoria_opcoes.item_selected.connect(_ao_mudar_categoria)
    _categoria_opcoes.select(0)
    caixa.add_child(_categoria_opcoes)
    _npc_opcoes = OptionButton.new()
    _npc_opcoes.item_selected.connect(_ao_mudar_npc)
    caixa.add_child(_npc_opcoes)
    _emprego_opcoes = OptionButton.new()
    caixa.add_child(_emprego_opcoes)
    caixa.add_child(_criar_botao("TRABALHAR NPC", _trabalhar_selecionado))
    _loja_opcoes = OptionButton.new()
    var loja_ids: Array = LOJAS.keys()
    for indice in loja_ids.size():
        var loja_id := str(loja_ids[indice])
        _loja_opcoes.add_item(str(LOJAS[loja_id]["nome"]))
        _loja_opcoes.set_item_metadata(indice, loja_id)
    _loja_opcoes.item_selected.connect(_ao_mudar_loja)
    caixa.add_child(_loja_opcoes)
    _item_opcoes = OptionButton.new()
    caixa.add_child(_item_opcoes)
    caixa.add_child(_criar_botao("COMPRAR ITEM", _comprar_selecionado))
    _atualizar_npcs()
    _atualizar_empregos()
    _atualizar_itens()

func _criar_botao(texto: String, acao: Callable) -> Button:
    var botao := Button.new()
    botao.text = texto
    botao.pressed.connect(acao)
    return botao

func _id_categoria() -> String:
    if _categoria_opcoes == null or _categoria_opcoes.selected < 0:
        return ""
    return str(_categoria_opcoes.get_item_metadata(_categoria_opcoes.selected))

func _id_npc() -> String:
    if _npc_opcoes == null or _npc_opcoes.selected < 0:
        return ""
    return str(_npc_opcoes.get_item_metadata(_npc_opcoes.selected))

func _id_emprego() -> String:
    if _emprego_opcoes == null or _emprego_opcoes.selected < 0:
        return ""
    return str(_emprego_opcoes.get_item_metadata(_emprego_opcoes.selected))

func _id_loja() -> String:
    if _loja_opcoes == null or _loja_opcoes.selected < 0:
        return ""
    return str(_loja_opcoes.get_item_metadata(_loja_opcoes.selected))

func _id_item() -> String:
    if _item_opcoes == null or _item_opcoes.selected < 0:
        return ""
    return str(_item_opcoes.get_item_metadata(_item_opcoes.selected))

func _ao_mudar_categoria(_indice: int) -> void:
    _atualizar_npcs()
    _atualizar_empregos()
    _atualizar_rotulo()

func _ao_mudar_npc(_indice: int) -> void:
    _atualizar_empregos()
    _atualizar_rotulo()

func _ao_mudar_loja(_indice: int) -> void:
    _atualizar_itens()

func _atualizar_npcs() -> void:
    if _npc_opcoes == null:
        return
    _npc_opcoes.clear()
    var npc_ids := npcs_da_categoria(_id_categoria())
    for indice in npc_ids.size():
        var npc_id := str(npc_ids[indice])
        if not NPCS.has(npc_id):
            continue
        _npc_opcoes.add_item("%s (%d anos)" % [str(NPCS[npc_id]["nome"]), int(NPCS[npc_id]["idade"])])
        _npc_opcoes.set_item_metadata(_npc_opcoes.item_count - 1, npc_id)
    if _npc_opcoes.item_count > 0:
        _npc_opcoes.select(0)

func _atualizar_empregos() -> void:
    if _emprego_opcoes == null:
        return
    _emprego_opcoes.clear()
    var npc_id := _id_npc()
    if not NPCS.has(npc_id):
        return
    var trabalhos: Array = NPCS[npc_id]["trabalhos"]
    for indice in trabalhos.size():
        var trabalho_id := str(trabalhos[indice])
        _emprego_opcoes.add_item(str(TRABALHOS[trabalho_id]["nome"]))
        _emprego_opcoes.set_item_metadata(indice, trabalho_id)

func _atualizar_itens() -> void:
    if _item_opcoes == null:
        return
    _item_opcoes.clear()
    var loja_id := _id_loja()
    if not LOJAS.has(loja_id):
        return
    var categoria := str(LOJAS[loja_id]["categoria"])
    var itens: Array = CATEGORIAS[categoria]
    for indice in itens.size():
        var item_id := str(itens[indice])
        _item_opcoes.add_item("%s — R$ %d" % [str(ITENS[item_id]["nome"]), int(ITENS[item_id]["preco"])])
        _item_opcoes.set_item_metadata(indice, item_id)

func _trabalhar_selecionado() -> void:
    executar_emprego(_id_npc(), _id_emprego())
    _atualizar_rotulo()

func _comprar_selecionado() -> void:
    comprar(_id_loja(), _id_item())
    _atualizar_rotulo()

func _atualizar_rotulo() -> void:
    if _rotulo == null:
        return
    var texto := rotulo()
    var npc_id := _id_npc()
    if NPCS.has(npc_id):
        var categoria_id := categoria_do_npc(npc_id)
        if CATEGORIAS_NPCS.has(categoria_id):
            texto += "\nSelecionado: %s | %s" % [str(NPCS[npc_id]["nome"]), str(CATEGORIAS_NPCS[categoria_id]["nome"])]
        var familia := familia_do_npc(npc_id)
        if not familia.is_empty():
            texto += "\nFamília: parceiro(a) %s" % str(familia["parceiro"])
    _rotulo.text = texto
