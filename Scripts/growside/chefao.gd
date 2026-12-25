extends Node3D
class_name Comendador

## O chefao que passa por cima de todo mundo: Don Reyes.
## Quando a cidade ja conhece o Levi (10 vendas) e ele ja rodou cartao
## (bicos nivel 1+), o Comendador manda recado. Aliado dele, o Levi
## recebe encomendas das tres areas: droga, cartao e lavagem.
## Respeito 10 = a cidade inteira sabe o nome. (A dominacao e a Fatia 9.)

const VENDAS_PARA_RECADO := 10
const NIVEL_BICOS_PARA_RECADO := 1
const RESPEITO_MAXIMO := 10
const PAGAMENTO_DROGA := 200
const PAGAMENTO_CARTAO := 300
const RENDIMENTO_LAVAGEM_COMENDADOR := 0.85
const BRISA_POR_ENCOMENDA_DROGA := 2
const INTERVALO_ENCOMENDA := 60.0

const ENCOMENDAS := ["droga", "cartao", "lavagem"]

static var alianca := false
static var respeito := 0
static var encomenda_atual := ""
static var cidade_sabidamente_dele := false

var _player_perto := false
var _tick := 0.0
var _hud: CanvasLayer
var _prompt: Label
var _botao: Button

static func deve_aparecer() -> bool:
    return not alianca \
        and Clientela.total_vendas >= VENDAS_PARA_RECADO \
        and Bicos.nivel >= NIVEL_BICOS_PARA_RECADO

func _ready() -> void:
    var figura := MeshInstance3D.new()
    var capsula := CapsuleMesh.new()
    capsula.radius = 0.45
    capsula.height = 1.95
    figura.mesh = capsula
    figura.position.y = 0.97
    add_child(figura)

    var chapeu := MeshInstance3D.new()
    var cilindro := CylinderMesh.new()
    cilindro.top_radius = 0.4
    cilindro.bottom_radius = 0.4
    cilindro.height = 0.22
    chapeu.mesh = cilindro
    chapeu.position.y = 2.1
    add_child(chapeu)

    var area := Area3D.new()
    area.monitoring = true
    var forma := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = Vector3(6.0, 2.5, 6.0)
    forma.shape = shape
    area.add_child(forma)
    area.body_entered.connect(_entrou)
    area.body_exited.connect(_saiu)
    add_child(area)

    _montar_hud()
    _atualizar_prompt()

func _montar_hud() -> void:
    _hud = CanvasLayer.new()
    _hud.layer = 40
    add_child(_hud)
    _prompt = Label.new()
    _prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    _prompt.add_theme_font_size_override("font_size", 24)
    _prompt.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
    _prompt.offset_top = -170.0
    _prompt.offset_bottom = -120.0
    _prompt.visible = false
    _hud.add_child(_prompt)
    _botao = Button.new()
    _botao.text = "FALAR"
    _botao.add_theme_font_size_override("font_size", 26)
    _botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    _botao.offset_top = -110.0
    _botao.offset_bottom = -40.0
    _botao.offset_left = -120.0
    _botao.offset_right = 120.0
    _botao.visible = false
    _botao.pressed.connect(_interagir)
    _hud.add_child(_botao)

func _entrou(body: Node3D) -> void:
    if body.is_in_group("Player"):
        _player_perto = true
        _atualizar_prompt()
        _prompt.visible = true
        _botao.visible = true

func _saiu(body: Node3D) -> void:
    if body.is_in_group("Player"):
        _player_perto = false
        _prompt.visible = false
        _botao.visible = false

func _atualizar_prompt() -> void:
    if not alianca:
        _prompt.text = "\"Sou o Don Reyes. A cidade gira na minha mao,\ne voce anda chamando atencao demais, garoto.\"\n(respeito: %d/%d)" % [respeito, RESPEITO_MAXIMO]
        _botao.text = "FECHAR ALIANCA"
        return
    if cidade_sabidamente_dele:
        _prompt.text = "A CIDADE INTEIRA SABE DE QUEM E. Respeito maximo (%d/%d)." % [respeito, RESPEITO_MAXIMO]
        _botao.visible = false
        return
    if encomenda_atual == "":
        _prompt.text = "\"Hoje nao tem servico. Volta daqui a pouco.\"\n(respeito: %d/%d)" % [respeito, RESPEITO_MAXIMO]
        _botao.visible = false
        return
    _prompt.text = "ENCOMENDA DE DON REYES: %s\n(respeito: %d/%d)" % [
        encomenda_atual.to_upper(), respeito, RESPEITO_MAXIMO]
    _botao.text = "CUMPRA A ENCOMENDA"
    _botao.visible = true

func _interagir() -> void:
    if not _player_perto:
        return
    if not alianca:
        alianca = true
        encomenda_atual = "droga"
        _atualizar_prompt()
        return
    # Chefao ja e aliado: oferece produtos novos via cutscene cinematografica.
    if encomenda_atual != "":
        var cm := get_tree().root.get_node_or_null("CutsceneManager")
        if cm and cm.has_method("play"):
            cm.play("chefao_oferta_produtos")
            # Quando a cutscene termina, cumpre a encomenda.
            cm.sequence_finished.connect(func(seq_id: String, skipped: bool):
                if seq_id == "chefao_oferta_produtos":
                    _cumprir_encomenda_atual()
            )
            return
        # fallback sem CutsceneManager
        _cumprir_encomenda_atual()
        return
    _prompt.text = "\"Hoje nao tem servico. Volta daqui a pouco.\""
    _botao.visible = false

func _cumprir_encomenda_atual() -> void:
    match encomenda_atual:
        "droga":
            if Grana.brisa < BRISA_POR_ENCOMENDA_DROGA:
                _prompt.text = "\"Sem produto nao tem negocio. Traz %d brisa.\"" % BRISA_POR_ENCOMENDA_DROGA
                return
            Grana.brisa -= BRISA_POR_ENCOMENDA_DROGA
            Grana.adicionar(PAGAMENTO_DROGA)
            Grana.adicionar(LuvaDoChefao.gorjeta_luva()) # Fatia 460: a luva do chefão rende a gorjeta da entrega firme
            Grana.adicionar(PingenteDoChefao.gorjeta_pingente()) # Fatia 502: o pingente rende a gorjeta do brilho no pescoço
            Grana.adicionar(CachimboDoChefao.gorjeta_cachimbo()) # Fatia 562: o cachimbo rende a gorjeta da decisão fumegante
            Grana.adicionar(AnelDoChefao.gorjeta_anel()) # Fatia 578: o anel rende o respeito do sinete brilhando
            Grana.adicionar(CharutoDoChefao.gorjeta_charuto()) # Fatia 591: o charuto rende o respeito da fumaça sorrindo
            Grana.adicionar(CaveiraDoChefao.gorjeta_caveira()) # Fatia 617: a caveira rende o medo que virou respeito
            Grana.adicionar(FraqueDoChefao.gorjeta_fraque()) # Fatia 604: o fraque rende a reverencia da mesa dos pesados
            Grana.adicionar(ChapeuDoChefao.gorjeta_chapeu()) # Fatia 630: o chapeu rende a entrada que fazia a mesa calar
            Grana.adicionar(FitaDoChefao.gorjeta_fita()) # Fatia 643: a fita rende o mes que fechava em dia
            Grana.adicionar(CadeiraDoChefao.gorjeta_cadeira()) # Fatia 656: a cadeira rende o lugar de onde se via tudo
            Grana.adicionar(CinzeiroDoChefao.gorjeta_cinzeiro()) # Fatia 669: o cinzeiro rende a decisao que apagou o cigarro
            Grana.adicionar(RelogioDoChefao.gorjeta_relogio()) # Fatia 682: o relogio rende a conta que fechou na hora certa
            Grana.adicionar(BengalaDoChefao.gorjeta_bengala()) # Fatia 695: a bengala rende o passo que impunha respeito
            Grana.adicionar(MedalhaDoChefao.gorjeta_medalha()) # Fatia 708: a medalha rende o peito que a mesa respeitava
            Grana.adicionar(GravataDoChefao.gorjeta_gravata()) # Fatia 721: a gravata rende o acordo que fechava com um nó
            Grana.adicionar(TramelaDoChefao.gorjeta_tramela()) # Fatia 734: a tramela rende a porta que abria na mesa grande
            Grana.adicionar(PanamaDoChefao.gorjeta_panama()) # Fatia 747: o panama rende a mesura que so o chefe fazia
            Grana.adicionar(BigodeDoChefao.gorjeta_bigode()) # Fatia 760: o bigode rende o respeito que abria qualquer porta
            Grana.adicionar(AbotoaduraDoChefao.gorjeta_abotoadura()) # Fatia 773: a abotoadura rende o brilho de quem manda
            Grana.adicionar(CavanhaqueDoChefao.gorjeta_cavanhaque()) # Fatia 786: o cavanhaque rende o respeito aparado todo domingo
            Grana.adicionar(CartolaDoChefao.gorjeta_cartola()) # Fatia 799: a cartola rende a cortesia tirada do cabecote
            Grana.adicionar(ChumacoDoChefao.gorjeta_chumaco()) # Fatia 813: o chumaco rende o maço que o chefao soltava por conta
            Grana.adicionar(AcendedorDoChefao.gorjeta_acendedor()) # Fatia 826: o acendedor rende o fogo que chegava antes do pedido
            Grana.adicionar(TraguinhoDoChefao.gorjeta_traguinho()) # Fatia 839: o traguinho rende o brinde que selava o negócio
            Grana.adicionar(TamarindoDoChefao.gorjeta_tamarindo()) # Fatia 852: o tamarindo rende a doçura que o chefao chupava conferindo o troco
            Grana.adicionar(CharutinhoDoChefao.gorjeta_charutinho()) # Fatia 865: o charutinho rende a fumaça que acompanhava o chefao no fecho do dia
            Grana.adicionar(FarofaDoChefao.gorjeta_farofa()) # Fatia 878: a farofa rende o prato generoso que selava a parceria com o chefao
            Grana.adicionar(MocaoDoChefao.gorjeta_mocao()) # Fatia 891: a mocao rende o respeito que acalmava o chefao antes da mesa cheia
            Grana.adicionar(LenhaDoChefao.gorjeta_lenha()) # Fatia 904: a lenha rende a brasa que esquentava a mesa do chefao sem fila
            Grana.adicionar(XeretaDoChefao.gorjeta_xereta()) # Fatia 917: a lenha rende a brasa que esquentava a mesa do chefao sem fila
            Grana.adicionar(CasernaDoChefao.gorjeta_caserna()) # Fatia 930: a caserna rende o quarto onde os capangas dormiam de olho aberto
            Grana.adicionar(EngenhoDoChefao.gorjeta_engenho()) # Fatia 943: o engenho rende a moenda que mastigava a cana noite adentro sem pedir licenca
            Grana.adicionar(CaciqueDoChefao.gorjeta_cacique()) # Fatia 956: o cacique falava primeiro e a gangue inteira obedecia sem discutir
            Grana.adicionar(ArroioDoChefao.gorjeta_arroio()) # Fatia 969: o arroio cortava a vala que levava a agua ate o acampamento do chefao
            Grana.adicionar(RebenqueDoChefao.gorjeta_rebenque()) # Fatia 982: o rebenque era o castigo leve que punia o capanga que roubava troco do chefao
            Grana.adicionar(PeiaDoChefao.gorjeta_peia()) # Fatia 995: a peia marcava o capanga desobediente e cada marca rendia prata
            Grana.adicionar(CassinoDoChefao.gorjeta_cassino()) # Fatia 1008: o cassino era a mesa de cartas do fundao onde o chefao apostava a prata da gangue inteira
            Grana.adicionar(CavaloDePauDoChefao.gorjeta_cavalo_de_pau()) # Fatia 1021: o cavalo de pau na estrada do fundao fazia o capanga voltar correndo e cada manobra rendia prata
            Grana.adicionar(TocaiaDoChefao.gorjeta_tocaia()) # Fatia 1034: a tocaia na curva da estrada vigiava quem chegava ao fundao e nada entrava sem o chefao saber e cada vigia rendia prata
            Grana.adicionar(ChumboFrioDoChefao.gorjeta_chumbo_frio()) # Fatia 1047: o chumbo frio do fundao era o pote de prata que ninguem ousava mexer e só o chefao servia e cada dose rendia prata
            Grana.adicionar(ChicoteDoChefao.gorjeta_chicote()) # Fatia 1060: o chicote de couro do chefao estalava alto no fundao e a ordem chegava antes da duvida e ninguem contestava e cada estalo rendia prata
            Grana.adicionar(CaceteDoChefao.gorjeta_cacete()) # Fatia 1072: o cacete encerado do chefao repousava no canto da porta do fundao e a vista dele bastava pra manter a ordem e cada chegada rendia prata
            Grana.adicionar(PombaDoChefao.gorjeta_pomba()) # Fatia 1084: a pomba de correio do chefao cruzava o morro com recado amarrado na pata e ninguem interceptava mensagem do chefao e cada recado rendia prata
            Grana.adicionar(GuardaCostasDoChefao.gorjeta_guarda_costas()) # Fatia 1097: o guarda costas do chefao atravessava a rua com o passo lento e ninguem olhava nos olhos dele e a fila do chefao andava sozinha e cada passada rendia prata
            Grana.adicionar(TiranoDoChefao.gorjeta_tirano()) # Fatia 1110: o espelho do tirano do chefao pendurado na parede do fundao devolvia a silhueta dele de frente pra porta e quem entrava ja saia cumprimentando e cada espelho rendia prata
            Grana.adicionar(CetroDoChefao.gorjeta_cetro()) # Fatia 1123: o cetro de pau ferro do chefao batia duas vezes no chao da sala e a conversa parava no meio da frase e a ordem saia sem duvida nenhuma e cada batida rendia prata
            Grana.adicionar(TronoDePauDoChefao.gorjeta_trono_de_pau()) # Fatia 1133: o trono de pau ferro talhado na sala do chefao era cadeira de braço alto e quem sentava nele falava baixo e ninguem contestava palavra e cada sentada rendia prata
            Grana.adicionar(TrezinhoDoChefao.gorjeta_trezinho()) # Fatia 1143: o trezinho virado na mesa do chefao valia ponto de respeito e quem tirava o tres na primeira carta falava primeiro e ninguem discutia e cada virada rendia prata
            Grana.adicionar(PalheiroDePrataDoChefao.gorjeta_palheiro_de_prata()) # Fatia 1156: o palheiro de prata do chefao ajeitava o recorte da gravata no espelho da sala e o no apertado na altura certa dizia quem mandava e cada ajeitada rendia prata
            Grana.adicionar(CinzeiroDeLataDoChefao.gorjeta_cinzeiro_de_lata()) # Fatia 1169: o cinzeiro de lata na porta da sala do chefao recebia o cigarro apagado do visitante e quem deixava a bituca ali entrava sem pedir licenca e cada bituca rendia prata
            Grana.adicionar(RapaduraDoChefao.gorjeta_chefao()) # Fatia 1180: a rapadura amarrada no barbante enforcada no gancho da sala do chefao era o doce que o visitante levava embora e quem mordia a pedra doce fechava o negocio na hora e cada pedaco rendia prata
            Grana.adicionar(CaixinhaDeZincoDoChefao.gorjeta_chefao()) # Fatia 1206: a caixinha de zinco amassada na gaveta da mesa do chefao guardava o troco da aposta e quem abria a tampa rangida via a prata brilhar e fechava a aposta na hora e cada caixinha rendia prata
            Grana.adicionar(TintaDeOvoDoChefao.gorjeta_chefao()) # Fatia 1219: a tinta de ovo amarela no pote da mesa do chefao marcava o nome do apostador no caderno de capa dura e o risco amarelo que nao saia com agua valia como recibo na hora e cada risco rendia prata
            Grana.adicionar(GangorraDoChefao.gorjeta_chefao()) # Fatia 1193: a gangorra de tabua no quintal da sala do chefao era onde a moleque do bicho equilibrou o peso da barganha e quem sentava no outro lado do negocio saia de mao aberta e cada equilibrada rendia prata
            respeito = VozDoChefao.respeito_ganho(respeito)
        "cartao":
            var aprovado: bool = await MinigamePlantio.novo(self).iniciar("bico")
            if aprovado:
                Grana.grana_suja += PAGAMENTO_CARTAO
                Calor.adicionar(4.0)
                respeito = VozDoChefao.respeito_ganho(respeito)
        "lavagem":
            if Grana.grana_suja <= 0:
                _prompt.text = "\"Nada sujo pra lavar? Ate que enfim, garoto.\""
                encomenda_atual = ""
                return
            Grana.adicionar(int(Grana.grana_suja * RENDIMENTO_LAVAGEM_COMENDADOR))
            Grana.grana_suja = 0
            respeito = VozDoChefao.respeito_ganho(respeito)
    encomenda_atual = ""
    if respeito >= RESPEITO_MAXIMO:
        cidade_sabidamente_dele = true
    _atualizar_prompt()

func _process(delta: float) -> void:
    if not alianca or cidade_sabidamente_dele:
        return
    _tick += delta
    # Fatia 102 (Sinal do Comendador): com o radiozinho codificado,
    # as encomendas chegam 20% mais rapido.
    if _tick < SinalDoComendador.intervalo(INTERVALO_ENCOMENDA):
        return
    _tick = 0.0
    if encomenda_atual == "":
        encomenda_atual = ENCOMENDAS[randi() % ENCOMENDAS.size()]
        if _player_perto:
            _atualizar_prompt()
