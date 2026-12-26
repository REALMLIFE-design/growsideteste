extends Node3D
class_name EsquinaDeVenda

## A esquina do Nino D Scott. Sem ponto fixo ainda: ele fica no poste,
## o cliente vem, e a venda rola no minigame de conversa.
## Cliente satisfeito paga mais e volta. Cliente desconfiado paga menos.
## A cada 3 vendas na rua, os vizinho comeca a reparar (o Calor, fatia 5).

var _cliente := ""
var _player_perto := false
var _hud: CanvasLayer
var _prompt: Label
var _botao: Button
var _ocupado := false

func _ready() -> void:
    var poste := MeshInstance3D.new()
    var cilindro := CylinderMesh.new()
    cilindro.top_radius = 0.12
    cilindro.bottom_radius = 0.16
    cilindro.height = 5.0
    poste.mesh = cilindro
    poste.position.y = 2.5
    add_child(poste)

    var caixa := MeshInstance3D.new()
    var volume := BoxMesh.new()
    volume.size = Vector3(1.0, 0.8, 1.0)
    caixa.mesh = volume
    caixa.position.y = 0.4
    add_child(caixa)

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
    _cliente = Clientela.proximo_cliente()
    _atualizar_prompt()

func _montar_hud() -> void:
    _hud = CanvasLayer.new()
    _hud.layer = 40
    add_child(_hud)
    _prompt = Label.new()
    _prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    _prompt.add_theme_font_size_override("font_size", 24)
    _prompt.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
    _prompt.offset_top = -160.0
    _prompt.offset_bottom = -120.0
    _prompt.visible = false
    _hud.add_child(_prompt)
    _botao = Button.new()
    _botao.text = "OFERTAR"
    _botao.add_theme_font_size_override("font_size", 30)
    _botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    _botao.offset_top = -110.0
    _botao.offset_bottom = -40.0
    _botao.offset_left = -90.0
    _botao.offset_right = 90.0
    _botao.visible = false
    _botao.pressed.connect(_ofertar)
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
    if Grana.brisa <= 0:
        _prompt.text = "SEM BRISA NO BOLSO, CHEFE. COLHE MAIS NO QUINTAL."
        _botao.disabled = true
        return
    _botao.disabled = false
    var combo := ""
    if CorrenteDaBoca.seguidas > 0:
        combo = "\nCORRENTE: %d seguidas (x%.1f)" % [CorrenteDaBoca.seguidas, CorrenteDaBoca.fator_combo()]
    _prompt.text = "%s  -  R$ %d\n\"%s\"%s" % [
        Clientela.rotulo(_cliente),
        Clientela.preco_para(_cliente),
        Clientela.fala_de(_cliente),
        combo,
    ]

func _ofertar() -> void:
    if not _player_perto or _ocupado or Grana.brisa <= 0:
        return
    _ocupado = true
    var primeira_venda: bool = Clientela.total_vendas == 0
    var aprovado: bool = await MinigamePlantio.novo(self).iniciar("vender")
    var preco := Clientela.preco_para(_cliente)
    if aprovado:
        preco = int(preco * PrecoDaRua.fator_preco())
        if TurnosDaCidade.noite:
            # Fatia 150: o sobretudo do corre rende 35% na madrugada em vez de 20%
            # (1.2 x 1.125 = 1.35), por cima do fator congelado do turno.
            preco = int(preco * TurnosDaCidade.FATOR_NOITE * SobretudoDoCorre.fator_extra())
        if CartazDoSet.ativo():
            preco = int(preco * CartazDoSet.FATOR_FAMA * TintaDoLetreiro.fator_extra())
        preco = int(preco * MochilaTermica.fator_carga())
        preco = int(preco * CorrenteDaBoca.fator_combo())
        preco = int(preco * BalancaDePrecisao.fator())
        preco = int(preco * ToalhaDaMao.fator_extra()) # Fatia 205: a toalha da mão valoriza o preço
        preco = int(preco * PesoDeCalibracao.fator_peso()) # Fatia 250: o peso de latão calibra na medida cheia
        Grana.adicionar(Eventos.preco_com_rush(LarDoNino.preco_com_bonus(preco)))
        Grana.adicionar(SireneDaRonda.taxa_pressa()) # Fatia 253: no rush, a taxa de pressa entra na conta
        Grana.adicionar(PlacaDaEsquina.meia_boca()) # Fatia 267: a placa de giz rende a meia-boca do poste
        Grana.adicionar(MoedinhaDaCarteira.troco()) # Fatia 277: a moedinha da sorte rende o troco contado
        Grana.adicionar(GaitaDoRush.dedilhado()) # Fatia 288: no rush, a gaita de boca dedilha o extra
        Grana.adicionar(ToldoDaEsquina.gorjeta_venda()) # Fatia 307: o toldo do poste rende +R$10 de gorjeta
        Grana.adicionar(CaixaDeGiz.gorjeta_calcada()) # Fatia 318: o giz da calçada rende a gorjeta do poste
        Grana.adicionar(CarteiraDeCouro.gorjeta_trocado()) # Fatia 327: a carteira de couro rende a gorjeta do trocado
        Grana.adicionar(PomboDoPoste.gorjeta_pombo()) # Fatia 341: o pombo do poste rende a gorjeta da companhia
        Grana.adicionar(CartaozinhoDaEsquina.gorjeta_fiel()) # Fatia 380: o cartãozinho rende a gorjeta do cliente que volta sempre
        Grana.adicionar(BalaozinhoDaVenda.alegria_balao()) # Fatia 409: o balãozinho de brinde rende a alegria do cliente
        Grana.adicionar(BanquinhoDoPoste.gorjeta_banquinho()) # Fatia 438: o banquinho dobrável rende a gorjeta do cliente sentado
        var gorjeta_fiel := FidelidadeDaEsquina.bonus_venda()
        if gorjeta_fiel > 0:
            Grana.adicionar(gorjeta_fiel)
        # Fatia 114 (Gravata do Fechamento): a gorjeta do som cai em 50% das vendas.
        if GaragemDoNino.som_instalado and randf() < GravataDoFechamento.chance_som():
            # Fatia 128 (Caixa de Gelo): com a caixa de gelo, a gorjeta do som dobra.
            Grana.adicionar(CaixaDeGelo.gorjeta_som())
        Clientela.registrar(_cliente, true)
        PrecoDaRua.vendeu()
        CorrenteDaBoca.vendeu()
        _toast("\"%s\"\nFechou. +%s na carteira." % [Clientela.fala_de(_cliente), Grana.formatar()])
    else:
        # Fatia 105 (Carteira de Veludo): a venda tremida paga 90% em vez da metade.
        Grana.adicionar(int(preco * CarteiraDeVeludo.fator_tremida()))
        Grana.adicionar(PaninhoDaEsquina.desculpa_extra())
        Grana.adicionar(ApitoDaEsquina.resenha_noite()) # Fatia 245: tremida de madrugada paga a diferença
        Grana.adicionar(BrasaDaEsquina.alivio_brasa()) # Fatia 394: a brasa acesa rende o alívio do cigarro
        Grana.adicionar(CinzeiroDaEsquina.desconto_paz()) # Fatia 428: o cinzeiro de lata rende o desconto da paz na quadra
        Grana.adicionar(DifusorDaQuadra.gorjeta_difusor()) # Fatia 454: o difusor de lavanda rende o desconto da vizinhança calma
        Grana.adicionar(BalaDeMenta.menta_fresca()) # Fatia 477: a bala de menta rende o pedido de desculpas fresquinho
        Grana.adicionar(PastilhaDaEsquina.gorjeta_pastilha()) # Fatia 515: a pastilha rende a gorjeta da quadra que parou pra olhar
        Grana.adicionar(BancoDaEsquina.gorjeta_banco()) # Fatia 566: o banco rende a gorjeta do vizinho que sentou pra bater papo
        Grana.adicionar(FosforoDaEsquina.gorjeta_fosforo()) # Fatia 1227: a caixa de fosforo riscada no meio da conversa da esquina acendia o cigarro do vizinho e quem acende no teu fosforo fica mais um papo e cada risquinho rendia prata
        Grana.adicionar(CaixaDeSomDaEsquina.gorjeta_som()) # Fatia 1235: a caixa de som no parapeito da esquina tocava o pagode do Nino baixinho e a visita parava o pe no chao e ficava ouvindo e cada visita rendia prata
        Grana.adicionar(LanternaVerdeDaEsquina.gorjeta_lampada()) # Fatia 1240: a lanterna verde no poste da esquina acendia a noite e virava ponto de encontro de quem voltava tarde e cada visita rendia prata
        Grana.adicionar(PosteDeLuzDaEsquina.gorjeta_poste()) # Fatia 1245: o poste de luz na esquina acendia a noite toda e a visita achava a esquina de longe e parava pra bater papo e cada visita rendia prata
        Grana.adicionar(CaixaDeCorreioDaEsquina.gorjeta_caixa()) # Fatia 1250: a caixa de correio na esquina recebia carta de quem morava longe e a visita que escrevia voltava pra ler a resposta e cada visita rendia prata
        Grana.adicionar(BicicletaDaEsquina.gorjeta_bici()) # Fatia 1259: a bicicleta encostada no poste da esquina com o capacete no guidão virava assunto de quem passava e a visita parava pra elogiar o batch e cada visita rendia prata e cada visita rendia prata
        Grana.adicionar(BolaDeGudeDaEsquina.gorjeta_gude()) # Fatia 1264: as bolas de gude desenhadas na calçada da esquina chamavam a meninada da vila pra rodada e os pais que vinham buscar ficavam vendo o jogo e cada visita rendia prata e cada visita rendia prata
        Grana.adicionar(FloreiraDaEsquina.gorjeta_floreira()) # Fatia 1269: a floreira de cimento no canto da esquina dava cor com os cravos da vizinha e a visita parava pra cheirar e começava o papo e cada visita rendia prata
        Grana.adicionar(LixeiraDaEsquina.gorjeta_lixeira()) # Fatia 1274: a lixeira pintada de verde no canto da esquina mantinha a calçada limpa da vila e a visita que jogava o papel no lugar certo elogiava a quadra e cada visita rendia prata
        Grana.adicionar(FerraduraDaEsquina.gorjeta_ferradura()) # Fatia 1279: a ferradura enferrujada pendurada no poste da esquina era amuleto de sorte da quadra e a visita tocava nela antes de seguir viagem e cada visita rendia prata
        Grana.adicionar(GuitarraDaEsquina.gorjeta_guitarra()) # Fatia 1284: a guitarra emprestada encostada no muro da esquina virava roda de música no sábado e a visita que sabia um solo ficava a noite toda e cada visita rendia prata
        Grana.adicionar(GrafiteDaEsquina.gorjeta_grafite()) # Fatia 1289: o grafite do menino de boné no muro da esquina virava ponto de foto e a visita tirava retrato e contava que veio pela arte e cada visita rendia prata
        Grana.adicionar(TabuleiroDeDamaDaEsquina.gorjeta_dama()) # Fatia 1294: o tabuleiro de dama pintado na caixa de banana da esquina puxava campeonato de calçada e a rodada de espectadores não deixava ninguém ir embora e cada visita rendia prata
        Grana.adicionar(FaixaDePedestreDaEsquina.gorjeta_faixa()) # Fatia 1299: a faixa de pedestre repintada em frente a esquina deixava a travessia segura e a mae da vila parava pra agradecer e puxava papo e cada visita rendia prata
        Grana.adicionar(CampainhaDaEsquina.gorjeta_campainha()) # Fatia 1304: a campainha de metal no muro da esquina avisava a chegada do vizinho e o toque curto chamava todo mundo pra janela e cada visita rendia prata
        Grana.adicionar(CaixaDaguaDaEsquina.gorjeta_caixadagua()) # Fatia 1309: a caixa d'agua pintada de azul no alto da esquina era o marco da quadra e quem voltava pra vila sabia que tinha chegado quando via ela e cada visita rendia prata
        Grana.adicionar(PlantaPenduradaDaEsquina.gorjeta_planta()) # Fatia 1314: a planta pendurada no beiral da esquina caia em cascata verde e a visita parava pra perguntar o nome dela e levava um mudinha de presente e cada visita rendia prata
        Grana.adicionar(PontoDeOnibusDaEsquina.gorjeta_onibus()) # Fatia 1319: o ponto de ônibus com banco de cimento na esquina era o ponto de encontro da vila e a visita que esperava o busão ficava sabendo de tudo que rolava e cada visita rendia prata
        Grana.adicionar(BancaDeJornalDaEsquina.gorjeta_banca()) # Fatia 1329: a banca de jornal na quina da esquina vendia o dia e a fofoca da vila e a visita que comprava o jornal ficava mais meia hora conversando e cada visita rendia prata
        Grana.adicionar(RelogioDeSolDaEsquina.gorjeta_relogio()) # Fatia 1339: o relógio de sol na mureta da esquina marcava a hora da rodada pela sombra e a visita que chegava na hora marcada jantava com a sombra ainda no nove e cada visita rendia prata
        Grana.adicionar(ParquinhoDaEsquina.gorjeta_parquinho()) # Fatia 1349: o parquinho de balanço na calçada da esquina era a alegria da meninada e a visita que empurrava o balanço ganhava o coração da vila inteira e cada visita rendia prata
        Grana.adicionar(QuadroDeAvisoDaEsquina.gorjeta_quadro()) # Fatia 1359: o quadro de aviso na parede da esquina pregava o recado da vila inteira e a visita que lia o quadro ficava sabendo da festa antes do rádio contar e cada visita rendia prata
        Grana.adicionar(CanteiroDeErvasDaEsquina.gorjeta_canteiro()) # Fatia 1369: o canteiro de ervas na mureta da esquina emprestava o hortelã pro chá da vizinhança e a visita que arrancava um ramo levava o cheiro da vila no bolso e cada visita rendia prata
        Grana.adicionar(MuralDeDesenhoDaEsquina.gorjeta_mural()) # Fatia 1374: o mural de desenho na parede da esquina reunia o giz da meninada e a visita que desenhava um sol no mural virava recordação da vila e cada visita rendia prata
        Grana.adicionar(CalçadaDeMosaicoDaEsquina.gorjeta_mosaico()) # Fatia 1379: a calçada de mosaico em onda na frente da esquina era a assinatura da quadra e a visita que tirava foto nos pedrinhos levava a vila pro álbum da família e cada visita rendia prata
        Grana.adicionar(PosteDeAvisoDaEsquina.gorjeta_posteaviso()) # Fatia 1384: o poste de aviso na esquina carregava o cartaz da festa do dia e a visita que parava pra ler o cartaz já saia combinando com quem passava e cada visita rendia prata
        Grana.adicionar(PortaBicicletaDaEsquina.gorjeta_portabici()) # Fatia 1389: o porta-bicicleta de ferro na calçada da esquina segurava a magrela da vila e a visita que chegava de bicicleta entrava direto na conversa sem se preocupar e cada visita rendia prata
        Grana.adicionar(LixeiraComunitariaDaEsquina.gorjeta_lixeira()) # Fatia 1394: a lixeira comunitária pintada de verde na esquina ensinava a vila a não jogar no chão e a visita que jogava o papel certo recebia o agradecimento da calçada e cada visita rendia prata
        Grana.adicionar(BicicletarioDaEsquina.gorjeta_bicicletario()) # Fatia 1399: o bicicletário de cano na esquina guardava a magrela da roda e a visita que trancava a bike ficava até a última história sem pressa do caminho e cada visita rendia prata
        Grana.adicionar(BocaDeLoboDaEsquina.gorjeta_bocalobo()) # Fatia 1404: a boca de lobo na esquina engolia a chuva da tarde e a visita que saltava por cima dela na brincadeira ficava sem molhar o pé e com a fama de ligeiro e cada visita rendia prata
        Grana.adicionar(LombadaDaEsquina.gorjeta_lombada()) # Fatia 1409: a lombada pintada de amarelo na esquina segurava a velocidade da rua e a visita que freava na lombada acenava pra roda da calçada sem deixar a conversa e cada visita rendia prata
        Grana.adicionar(PlacaDaRuaDaEsquina.gorjeta_placa()) # Fatia 1414: a placa da rua na esquina batizada com nome de santo era o endereço do coração da vila e a visita que fotografava a placa levava o CEP da saudade e cada visita rendia prata
        Grana.adicionar(MeioFioPintadoDaEsquina.gorjeta_meiofio()) # Fatia 1419: o meio-fio pintado de listras na esquina reservava a vaga do entregador da vila e a visita que parava no meio-fio certo recebia o recado da fila sem perder a vez e cada visita rendia prata
        Grana.adicionar(JardineiraDaMuretaDaEsquina.gorjeta_jardineiraesq()) # Fatia 1424: a jardineira na mureta da esquina florescia o vermelho da tarde e a visita que sentava ao lado das flores recebia o perfume de graça junto com a conversa e cada visita rendia prata
        Grana.adicionar(LampiãoDaEsquina.gorjeta_lampiao()) # Fatia 1429: o lampião de vidro na esquina acendia antes do anoitecer e a visita que voltava tarde via a luz daqui da outra ponta da rua e apressava o passo e cada visita rendia prata
        Grana.adicionar(PlacaDeRuaDaEsquina.gorjeta_placarua()) # Fatia 1434: a placa de rua na esquina virava ponto de encontro da vila e a visita que dizia te espero na placa chegava sempre na hora do sol e cada visita rendia prata
        Grana.adicionar(BancoDePraçaDaEsquina.gorjeta_bancopraca()) # Fatia 1439: o banco de praça na esquina era o parlamento da vila e a visita que sentava no banco resolvia o mundo antes do sol se pôr e cada visita rendia prata
        Grana.adicionar(FlorDaCalçadaDaEsquina.gorjeta_florcalada()) # Fatia 1444: a flor que nasceu na fresta da calçada da esquina virou patrimônio da vila e a visita que passava regava a flor com a sobra do cantil e cada visita rendia prata
        Grana.adicionar(CandeeiroDaEsquina.gorjeta_candeeiro()) # Fatia 1449: o candeeiro de querosene na esquina da vila era o poste do povo e a visita que passava de noite acendia o candeeiro e ficava mais um papo e cada visita rendia prata
        Grana.adicionar(QuiosqueDaEsquina.gorjeta_quiosque()) # Fatia 1454: o quiosque de palha na esquina vendia o coco da tarde e a visita que parava no quiosque tomava a água de coco com o canudo do trapiche e cada visita rendia prata
        Grana.adicionar(PosteDeMadeiraDaEsquina.gorjeta_postemadeira()) # Fatia 1459: o poste de madeira na esquina segurava a lâmpada da rua e a visita que voltava da feira encostava o saco no poste e ficava prosando até escurecer e cada visita rendia prata
        Grana.adicionar(BancaDaFeiraDaEsquina.gorjeta_bancafeira()) # Fatia 1464: a banca da feira na esquina montava todo domingo e a visita que comprava o abacaxi da banca já levava o papo do feirante de brinde e cada visita rendia prata
        Grana.adicionar(BanquinhoDaCalçadaDaEsquina.gorjeta_banquinho()) # Fatia 1469: o banquinho de couro na calçada da esquina era o assento do mascate e a visita que sentava no banquinho comprava o cabelo do alicate e a notícia do dia e cada visita rendia prata
        Grana.adicionar(CanteiroDeCactoDaEsquina.gorjeta_canteirocacto()) # Fatia 1474: o canteiro de cacto na esquina sobrevivia à seca e a visita que olhava o canto florido do cacto dizia que até espinho dá flor na vila e cada visita rendia prata
        Grana.adicionar(CanteiroDeErvaDaEsquina.gorjeta_canteiroerva()) # Fatia 1479: o canteiro de erva-doce na esquina perfumava o vento e a visita que passava apanhava um galhinho de erva e mascava o cheiro até casa e cada visita rendia prata
        Grana.adicionar(PosteDaRuaDaEsquina.gorjeta_posterua()) # Fatia 1484: o poste da rua na esquina acendia a lâmpada de vapor e a visita que ficava debaixo do poste virava figura da noite da vila e cada visita rendia prata
        Grana.adicionar(CanteiroDeHortelãDaEsquina.gorjeta_canteirohortela()) # Fatia 1489: o canteiro de hortelã na esquina espalhava o cheiro pela calçada e a visita que apanhava o raminho de hortelã levava o tempero do chá da noite e cada visita rendia prata
        Grana.adicionar(MuretaDaCalçadaDaEsquina.gorjeta_muretacalcada()) # Fatia 1494: a mureta pintada de azul na calçada da esquina era o banco de espera do ônibus e a visita que sentava na mureta ficava contando os carro que passava e cada visita rendia prata
        Grana.adicionar(FloreiraDaJanelaDaEsquina.gorjeta_floreria()) # Fatia 1499: a floreira na janela da esquina coloria a casa da dona e a visita que passava debaixo da floreira recebia o cheiro da begônia de brinde e cada visita rendia prata
        Grana.adicionar(LixeiraDaCalçadaDaEsquina.gorjeta_lixeira()) # Fatia 1504: a lixeira pintada de amarelo na calçada da esquina era a lixeira mais educada da vila e a visita que jogava o papel na lixeira ouvia o obrigado da placa e cada visita rendia prata
        Grana.adicionar(CacimbaDaEsquina.gorjeta_cacimba()) # Fatia 1509: a cacimba da esquina abastecia a vila inteira de água boa e a visita que puxava a corda da cacimba subia o balde cheio e oferecia pra quem passava e cada visita rendia prata
        Grana.adicionar(MarcadorDeVagaDaEsquina.gorjeta_marcadorvaga()) # Fatia 1514: o marcador de pneu pintado na esquina reservava a vaga do caminhão da feira e a visita que respeitava o marcador recebia a banana do feirante de brinde e cada visita rendia prata
        Grana.adicionar(CaixaDeGeloDaEsquina.gorjeta_caixagelo()) # Fatia 1519: a caixa de gelo da esquina gelava a cerveja do vendedor ambulante e a visita que comprava uma gelada puxava assunto na sombra da caixa e cada visita rendia prata
        Grana.adicionar(BilheteDaLoteriaDaEsquina.gorjeta_bilhete()) # Fatia 1524: o bilhete da loteria da esquina prometia o prêmio da semana e a visita que fazia o jogo voltava pra conferir o bilhete e cada visita rendia prata
        Grana.adicionar(HidranteDaEsquina.gorjeta_hidrante()) # Fatia 1529: o hidrante vermelho da esquina velava o incêndio da vizinhança e a visita que brincava no hidrante no calor tomava o borrifo e agradecia e cada visita rendia prata
        Grana.adicionar(BandeiraDeFeiraDaEsquina.gorjeta_bandeirafeira()) # Fatia 1534: a bandeira de feira na esquina anunciava o dia da fruta barata e a visita que via a bandeira chegava cedo pra garantir a caixa e cada visita rendia prata
        Grana.adicionar(PontoDeTáxiDaEsquina.gorjeta_pontotaxi()) # Fatia 1539: o ponto de táxi da esquina esperava a corrida da madrugada e a visita que pegava o táxi deixava a dica da conversa da volta e cada visita rendia prata
        Grana.adicionar(BancaDeÁguaDeCocoDaEsquina.gorjeta_coco()) # Fatia 1544: a banca de água de coco da esquina refrescava o sol do meio-dia e a visita que tomava o coco gelado puxava a cadeira pra conversar e cada visita rendia prata
        Grana.adicionar(CaixaDeDoaçãoDaEsquina.gorjeta_doacao()) # Fatia 1549: a caixa de doação da esquina juntava o troco do natal da vila e a visita que jogava a moeda entrava no ano com a alma leve e cada visita rendia prata
        Grana.adicionar(MesaDeFutebolDeBotãoDaEsquina.gorjeta_botao()) # Fatia 1554: a mesa de futebol de botão da esquina reunia o campeonato do sábado e a visita que jogava o time de botão voltava todo fim de semana e cada visita rendia prata
        Grana.adicionar(BarracaDePastelDaEsquina.gorjeta_pastel()) # Fatia 1559: a barraca de pastel da esquina fritava o petisco da feira e a visita que comprava o pastel esperava a fila conversando com a vizinhança e cada visita rendia prata
        Grana.adicionar(GirassolDaEsquina.gorjeta_girassol()) # Fatia 1564: o girassol plantado na esquina virava o rosto pro sol da manhã e a visita que parava pra ver o girassol começava o dia com a foto da flor e cada visita rendia prata
        Grana.adicionar(PipaDeCometaDaEsquina.gorjeta_cometa()) # Fatia 1569: a pipa de cometa da esquina subia no vento da tarde e a visita que soltava a pipa da laje chamava a molecada pra brincar e cada visita rendia prata
        Grana.adicionar(MesaDeXadrezDaEsquina.gorjeta_xadrez()) # Fatia 1574: a mesa de xadrez da esquina reunia o xeque-mate da tarde e a visita que assistia a partida aprendia o jogo olhando o tabuleiro e cada visita rendia prata
        Grana.adicionar(BicicletaDeSorveteDaEsquina.gorjeta_sorvete()) # Fatia 1579: a bicicleta de sorvete da esquina tocava o sininho da tarde e a visita que corria atrás da biciclete comprava a casquinha do recreio e cada visita rendia prata
        Grana.adicionar(BanquinhoDeConversaDaEsquina.gorjeta_banquinho()) # Fatia 1584: o banquinho de conversa da esquina recebia o causo da tarde na porta da padaria e a visita que sentava no banquinho demorava o dia inteiro e cada visita rendia prata
        Grana.adicionar(CarroçaDeFeiraDaEsquina.gorjeta_carroca()) # Fatia 1589: a carroça de feira da esquina descia o morro cheia de verdura e a visita que comprava da carroça garantia o molho do domingo e cada visita rendia prata
        Grana.adicionar(CarrinhoDePipocaDaEsquina.gorjeta_pipocaesquina()) # Fatia 1594: o carrinho de pipoca da esquina estourava a pipoca do cinema da praça e a visita que comprava o saco do carrinho guardava o lugar da sessão e cada visita rendia prata
        Grana.adicionar(FonteDeAguaDaEsquina.gorjeta_fonte()) # Fatia 1599: a fonte de água da esquina refrescava o copo do canteiro da tarde e a visita que bebia da fonte ficava mais tempo na roda e cada visita rendia prata
        Grana.adicionar(LataDeLixoDaEsquina.gorjeta_lata()) # Fatia 1604: a lata de lixo da esquina recebia a casca da laranja da vendedora da calçada e a visita que respeitava a lata ganhava o respeito da rua e cada visita rendia prata
        Grana.adicionar(BancaDeFrutaDaEsquina.gorjeta_banca()) # Fatia 1609: a banca de fruta da esquina empilhava a manga da safra na caixa do caminhão e a visita que escolhia na banca levava o doce da semana e cada visita rendia prata
        Grana.adicionar(MesaDeDamaDaEsquina.gorjeta_dama()) # Fatia 1614: a mesa de dama da esquina reunia o desafio da tarde na porta da barbearia e a visita que sentava na mesa da dama virava o rival da rua e cada visita rendia prata
        Grana.adicionar(JornalDaEsquina.gorjeta_jornal()) # Fatia 1619: o jornal da esquina circulava de mão em mão na banca do coreto e a visita que lia o jornal na esquina comentava a manchete com a roda inteira e cada visita rendia prata
        Grana.adicionar(BandeirinhaDaEsquina.gorjeta_bandeirinha()) # Fatia 1624: a bandeirinha da esquina enfeitava o fio da festa de junho da rua e a visita que via a bandeirinha balançando já sabia que o arraiá chegou e cada visita rendia prata
        Grana.adicionar(PosteDaEsquina.gorjeta_poste()) # Fatia 1629: o poste da esquina segurava o fio da luz da calçada e a visita que encostava no poste da esquina marcava o ponto de encontro da rua e cada visita rendia prata
        Grana.adicionar(CoretoDaEsquina.gorjeta_coreto()) # Fatia 1634: o coreto da esquina recebia o violeiro da festa da praça e a visita que ouvia o coreto tocar puxava a roda de samba da rua e cada visita rendia prata
        Grana.adicionar(MuretaDaEsquina.gorjeta_mureta()) # Fatia 1639: a mureta da esquina recebia o sentar da tarde no quebra-vento da calçada e a visita que sentava na mureta assistia o bairro passar e cada visita rendia prata
        Grana.adicionar(SemáforoDaEsquina.gorjeta_semaforo()) # Fatia 1644: o semáforo da esquina dava o sinal do travessia do movimento da avenida e a visita que esperava o semáforo fechou a conversa no verde e cada visita rendia prata
        Grana.adicionar(CruzaMastroDaEsquina.gorjeta_cruzamastro()) # Fatia 1649: o cruza-mastro da esquina amarrava a corda da bandeira da festa da rua e a visita que dependurava o mastro garantia o dia da quermesse e cada visita rendia prata
        Grana.adicionar(ParadaDeÔnibusDaEsquina.gorjeta_parada()) # Fatia 1654: a parada de ônibus da esquina reunia a espera da manhã do trabalho e a visita que esperava a parada dividia o café da lancheira e cada visita rendia prata
        Grana.adicionar(GuaritaDaEsquina.gorjeta_guarita()) # Fatia 1659: a guarita da esquina abrigava o vigia da madrugada da rua e a visita que cumprimentava o vigia da guarita dormia sossegado e cada visita rendia prata
        Grana.adicionar(GuardaChuvaDaEsquina.gorjeta_guardachuva()) # Fatia 1664: o guarda-chuva da esquina cobria a barraca do vendedor no aguaceiro da tarde e a visita que se abrigava no guarda-chuva comprava o grude da chuva e cada visita rendia prata
        Grana.adicionar(BueiroDaEsquina.gorjeta_bueiro()) # Fatia 1669: o bueiro da esquina levava o aguaceiro da tarde sem alagar a calçada e a visita que passava pelo bueiro da esquina cruzava a rua de sapato seco e cada visita rendia prata
        Grana.adicionar(CanteiroDaEsquina.gorjeta_canteiro()) # Fatia 1674: o canteiro da esquina florava na beira do passeio e a visita que sentava no canteiro da esquina levava o perfume da flor pra casa e cada visita rendia prata
        Grana.adicionar(SarjetaDaEsquina.gorjeta_sarjeta()) # Fatia 1679: a sarjeta da esquina encaixava o meio-fio da calçada nova e a visita que pisava na sarjeta da esquina atravessava a rua no passo firme e cada visita rendia prata
        Grana.adicionar(ParadaDaEsquina.gorjeta_parada()) # Fatia 1684: a parada da esquina abrigava o ponto do ônibus da linha velha e a visita que esperava na parada da esquina rendia o papo da espera e cada visita rendia prata
        Grana.adicionar(FioDaEsquina.gorjeta_fio()) # Fatia 1689: o fio da esquina estendia a roupa lavada entre os postes e a visita que passava sob o fio da esquina sentia o cheiro de roupa limpa da rua e cada visita rendia prata
        Grana.adicionar(CorreioDaEsquina.gorjeta_correio()) # Fatia 1694: o correio da esquina guardava a carta do ausente na gaveta da banca e a visita que perguntava do correio da esquina levava o recado da família e cada visita rendia prata
        Grana.adicionar(GiroDaEsquina.gorjeta_giro()) # Fatia 1699: o giro da esquina era a volta que o guarda dava no quarteirão e a visita que via o giro da esquina chegando endireitava o papo e cada visita rendia prata
        Grana.adicionar(JogoDaEsquina.gorjeta_jogo()) # Fatia 1704: o jogo da esquina reunia a turma no banco da calçada e a visita que parava no jogo da esquina virava torcedor do time da rua e cada visita rendia prata
        Grana.adicionar(LadeiraDaEsquina.gorjeta_ladeira()) # Fatia 1709: a ladeira da esquina descia pro antigo mercado da cidade e a visita que rolava a ladeira da esquina de bicicleta chegava primeiro em tudo e cada visita rendia prata
        Grana.adicionar(MuroDaEsquina.gorjeta_muro()) # Fatia 1714: o muro da esquina guardava o recado pintado da turma e a visita que lia o muro da esquina ficava por dentro das novidades da rua e cada visita rendia prata
        Grana.adicionar(CurvaDaEsquina.gorjeta_curva()) # Fatia 1719: a curva da esquina exigia a buzina do carroço do leite e a visita que ouvia a curva da esquina acordava já sabendo a hora e cada visita rendia prata
        Grana.adicionar(PosteDaRodagemDaEsquina.gorjeta_posterodagem()) # Fatia 1724: o poste da rodagem da esquina marcava o ponto final da linha da noite e a visita que descia no poste da rodagem da esquina despedida da rodada e cada visita rendia prata
        Grana.adicionar(PosteDaSarjetaDaEsquina.gorjeta_postesarjeta()) # Fatia 1729: o poste da sarjeta da esquina segurava a placa da rua torta da chuva e a visita que olhava o poste da sarjeta da esquina confirmava o endereço do recado e cada visita rendia prata
        Grana.adicionar(ChafarizDaEsquina.gorjeta_chafariz()) # Fatia 1734: o chafariz da esquina refrescava o bairro no meio da praça pequena e a visita que mojava a mão no chafariz da esquina levava a água da história e cada visita rendia prata
        Grana.adicionar(TaxiDaEsquina.gorjeta_taxi()) # Fatia 1739: o táxi da esquina esperava a corrida da madrugada no posto do quarteirão e a visita que pegava o táxi da esquina chegava em casa sem medo e cada visita rendia prata
        Grana.adicionar(PedraDaEsquina.gorjeta_pedra()) # Fatia 1744: a pedra da esquina servia de banco pra turma da tarde e a visita que sentava na pedra da esquina ficava sabendo da rua inteira e cada visita rendia prata
        Grana.adicionar(TotemDaEsquina.gorjeta_totem()) # Fatia 1749: o totem da esquina apontava a rua certa pro forasteiro perdido e o forasteiro que lia o totem da esquina agradecia com uma moeda de sorte e cada visita rendia prata
        Grana.adicionar(BalancoDaEsquina.gorjeta_balanco()) # Fatia 1754: o balanço da esquina pendurava no galho da árvore do quarteirão e a criança que rodava no balanço da esquina chamava a família toda pra rua e cada visita rendia prata
        Grana.adicionar(BasqueteDaEsquina.gorjeta_basquete()) # Fatia 1759: o basquete da esquina pendurava na parede do quarteirão e a criança que enterrava no basquete da esquina arrumava torcida na calçada e cada visita rendia prata
        Grana.adicionar(PipocaDaEsquina.gorjeta_pipoca()) # Fatia 1764: a pipoca da esquina estourava no carrinho da praça e a criança que comprava a pipoca da esquina ficava vendo o jogo até escurecer e cada visita rendia prata
        Grana.adicionar(DominoDaEsquina.gorjeta_domino()) # Fatia 1769: o dominó da esquina batia na mesa da praça toda tarde e a turma que jogava o dominó da esquina juntava plateia na calçada e cada visita rendia prata
        Grana.adicionar(BolaDaEsquina.gorjeta_bola()) # Fatia 1774: a bola da esquina rolava na rua até o meio-dia e a molecada que corria atrás da bola da esquina chamava o quarteirão inteiro pro jogo e cada visita rendia prata
        Grana.adicionar(PapagaioDaEsquina.gorjeta_papagaio()) # Fatia 1779: o papagaio da esquina repetia o recado da janela pro quarteirão e a visita que ouvia o papagaio da esquina ria e ficava mais tempo na rua e cada visita rendia prata
        Grana.adicionar(CordaDaEsquina.gorjeta_corda()) # Fatia 1784: a corda da esquina girava na calçada na hora do recreio e a criança que saltava a corda da esquina juntava a molecada toda e cada visita rendia prata
        Grana.adicionar(PiaoDaEsquina.gorjeta_piao()) # Fatia 1789: o pião da esquina rodava na calçada com corda de berrante e a molecada que soltava o pião da esquina juntava roda na porta da casa e cada visita rendia prata
        Grana.adicionar(BalaoDaEsquina.gorjeta_balao()) # Fatia 1794: o balão da esquina subia colorido no fim da tarde e a criança que soltava o balão da esquina arrancava olé do quarteirão e cada visita rendia prata
        Grana.adicionar(PipaDaEsquina.gorjeta_pipa()) # Fatia 1799: a pipa da esquina subia no vento do fim de tarde e a molecada que soltava a pipa da esquina roubava a linha do vizinho na brincadeira e cada visita rendia prata
        Grana.adicionar(CocoDaEsquina.gorjeta_coco()) # Fatia 1804: o coco da esquina gelava no carrinho de gelo da praça e a criança que tomava o coco da esquina ficava vendo o sol se pôr no poste e cada visita rendia prata
        Grana.adicionar(GudeDaEsquina.gorjeta_gude()) # Fatia 1809: o gude da esquina desenhava o traçado no chão da calçada e a molecada que jogava o gude da esquina disputava as bolinhas até o jantar e cada visita rendia prata
        Grana.adicionar(BandeiraDaEsquina.gorjeta_bandeira()) # Fatia 1814: a bandeira da esquina tremulava no poste da festa da rua e a visita que via a bandeira da esquina já sabia que tinha forró no sábado e cada visita rendia prata
        Grana.adicionar(DiqueDaEsquina.gorjeta_dique()) # Fatia 1819: o dique da esquina juntava água da chuva no cantinho da rua e a molecada que soltava o barquinho no dique da esquina fazia regata de rua e cada visita rendia prata
        Grana.adicionar(CordaoDaEsquina.gorjeta_cordao()) # Fatia 1824: o cordão da esquina pendurava a roupa lavada entre os postes e a vizinha que estendia no cordão da esquina trocava o riso da janela e cada visita rendia prata
        Grana.adicionar(MalhaDaEsquina.gorjeta_malha()) # Fatia 1829: a malha da esquina mediu a distância na terra batida do canteiro e a turma que jogava a malha da esquina apostava o refrigerante da tarde e cada visita rendia prata
        Grana.adicionar(BecoDaEsquina.gorjeta_beco()) # Fatia 1839: o beco da esquina encurtava o caminho da escola pela laje do vizinho e a molecada que cortava o beco da esquina gritava o apelido na parede e cada visita rendia prata
        Grana.adicionar(BueiroLisoDaEsquina.gorjeta_bueiroliso()) # Fatia 1849: o bueiro liso da esquina juntava a água da chuva em poça brilhante e a molecada que pulava o bueiro liso da esquina chegava molhada em casa e cada visita rendia prata
        Grana.adicionar(BueiroNovoDaEsquina.gorjeta_bueironovo()) # Fatia 1854: o bueiro novo da esquina chegou com a obra da prefeitura na calçada e a molecada que cavou o bueiro novo da esquina achou uma moeda antiga e cada visita rendia prata
        Grana.adicionar(PicoleDaEsquina.gorjeta_picole()) # Fatia 1859: o picolé da esquina derretia mais rápido que a caminhada pra casa e a molecada que lambia o picolé da esquina disputava o último gole da embalagem e cada visita rendia prata
        Grana.adicionar(CiscoDaEsquina.gorjeta_cisco()) # Fatia 1864: o cisco da esquina era o apelido do buraco no asfalto que a turma desviava pisando com cuidado e a molecada que pulava o cisco da esquina levava o ponto do ônibus e cada visita rendia prata
        Grana.adicionar(RachaDaEsquina.gorjeta_racha()) # Fatia 1869: a racha da esquina marcava o asfalto da saída da rua e a molecada que pulava a racha da esquina fazia conta de quem chegava primeiro e cada visita rendia prata
        Grana.adicionar(PlacaDaCasaDaEsquina.gorjeta_placacasa()) # Fatia 1874: a placa da casa da esquina mostrava o nome da rua pintado em azul na parede e a visita que procurava a placa da casa da esquina já escutava o nome do morador na feira e cada visita rendia prata
        Grana.adicionar(VelaDaMesadaDaEsquina.gorjeta_velamesada()) # Fatia 1879: a vela da mesada da esquina queimava no bar da calçada quando escurecia cedo e a turma que rodeava a vela da mesada da esquina jogava cartas até a luz voltar e cada visita rendia prata
        Grana.adicionar(PosteTortoDaEsquina.gorjeta_postetorto()) # Fatia 1884: o poste torto da esquina encostava no fio da roupa estendida e a molecada que corrida ao redor do poste torto da esquina usava ele de base na caçada e cada visita rendia prata
        Grana.adicionar(TapeteDaPortaDaEsquina.gorjeta_tapeteporta()) # Fatia 1889: o tapete da porta da esquina limpava a poeira da rua na soleira da casa e a visita que batia o pé no tapete da porta da esquina já era recebido pelo cheiro do almoço e cada visita rendia prata
        Grana.adicionar(PiabaDaEsquina.gorjeta_piaba()) # Fatia 1894: a piaba da esquina nadava no balde da água da bica que a turma trocava na tarde e a molecada que pescava a piaba da esquina voltava com o anzol emprestado do avô e cada visita rendia prata
        Grana.adicionar(GatoPintadoDaEsquina.gorjeta_gatopintado()) # Fatia 1899: o gato pintado da esquina dormia no muro do meio-dia e acordava pro pão da padaria e a molecada que fazia carinho no gato pintado da esquina ganhava o ronronar da tarde e cada visita rendia prata
        Grana.adicionar(PomboGordoDaEsquina.gorjeta_pombogordo()) # Fatia 1909: o pombo gordo da esquina dominava o fio da luz da rua e a molecada que alimentava o pombo gordo da esquina disputava o milho no meio-fio e cada visita rendia prata
        Grana.adicionar(SinoDaBicicletaDaEsquina.gorjeta_sinobicicleta()) # Fatia 1914: o sino da bicicleta da esquina anunciava a chegada na curva do mercado e a molecada que ouvia o sino da bicicleta da esquina já corria pra ver a encomenda e cada visita rendia prata
        Grana.adicionar(PipaPresaDaEsquina.gorjeta_pipapresa()) # Fatia 1919: a pipa presa da esquina ficava empinada no fio da antena da casa vermelha e a molecada que mirava a pipa presa da esquina apostava a linha inteira no vento e cada visita rendia prata
        Grana.adicionar(BicicletaDoSorveteiroDaEsquina.gorjeta_sorveteiro()) # Fatia 1929: a bicicleta do sorveteiro da esquina chegava tocando o sino na porta gelada da tarde e a molecada que perseguia a bicicleta do sorveteiro da esquina corria com a moeda no punho e cada visita rendia prata
        Grana.adicionar(CordaDaRodaDaEsquina.gorjeta_cordaroda()) # Fatia 1934: a corda da roda da esquina estalava no girote da roda gigante do sítio da vovó e a molecada que subia na corda da roda da esquina gritava lá de cima pra rua inteira e cada visita rendia prata
        Grana.adicionar(AmarelinhaDoMeioFioDaEsquina.gorjeta_amarelinha()) # Fatia 1939: a amarelinha do meio-fio da esquina pintava a calçada com o giz da tarde e a molecada que jogava na amarelinha do meio-fio da esquina saltava até o céu da palavra e cada visita rendia prata
        Grana.adicionar(EstilingueDaMolecadaDaEsquina.gorjeta_estilingue()) # Fatia 1944: o estilingue da molecada da esquina mirava a manga do quintal do vizinho do muro e a molecada que puxava o estilingue da molecada da esquina fugia da bronca no pé de vento e cada visita rendia prata
        Grana.adicionar(FlautaDaBandaDaEsquina.gorjeta_flautabanda()) # Fatia 1949: a flauta da banda da esquina ensaiava o dobrado no banco da praça da tarde e a molecada que ouvia a flauta da banda da esquina assobiava a mesma marcha no caminho e cada visita rendia prata
        Grana.adicionar(PipaDeFestaDaEsquina.gorjeta_pipafesta()) # Fatia 1954: a pipa de festa da esquina empinava o papel da quermesse no céu do largo e a molecada que soltava a pipa de festa da esquina disputava o céu inteiro com a linha encerada e cada visita rendia prata
        Grana.adicionar(PiaoDeMadeiraDaEsquina.gorjeta_piaomadeira()) # Fatia 1959: o piao de madeira da esquina rodava no chao de terra com o chiado da linha e a molecada que girava o piao de madeira da esquina apostava o recreio inteiro no tempo de roda e cada visita rendia prata
        Grana.adicionar(BandejaDeAmendoimDaEsquina.gorjeta_bandejaamendoim()) # Fatia 1964: a bandeja de amendoim da esquina circulava entre as mesas do largo com o casquinha de sempre e a turma que beliscava a bandeja de amendoim da esquina ficava na conversa ate o sol cair e cada visita rendia prata
        Grana.adicionar(CordaDePularDaEsquina.gorjeta_cordapular()) # Fatia 1969: a corda de pular da esquina rodava no ritmo do contar da turma no meio da calada e a molecada que saltava a corda de pular da esquina disputava quem errava primeiro e cada visita rendia prata
        Grana.adicionar(CarrinhoDeCocoDaEsquina.gorjeta_carrinhococo()) # Fatia 1974: o carrinho de coco da esquina tocava o sino do gelado na subida do largo e a molecada que corria atras do carrinho de coco da esquina juntava o troco da merenda e cada visita rendia prata
        Grana.adicionar(CataVentoDaEsquina.gorjeta_catavento()) # Fatia 1979: o cata vento da esquina girava no poste do corredor com o vento da ladeira e a molecada que contava o cata vento da esquina apostava o turno do vento no recreio e cada visita rendia prata
        Grana.adicionar(TabuletaDaEsquina.gorjeta_tabuleta()) # Fatia 1984: a tabuleta da esquina balançava na porta do mercadinho com o anuncio da letra em giz e a turma que leu a tabuleta da esquina juntou o troco da merenda e cada visita rendia prata
        Grana.adicionar(BonecaDePanoDaEsquina.gorjeta_bonecapano()) # Fatia 1989: a boneca de pano da esquina ficava na vitrine da costureira com o vestido de retalho e a menina que ganhou a boneca de pano da esquina carregou o brinquedo até a escola e cada visita rendia prata
        Grana.adicionar(BoleadorDaEsquina.gorjeta_boleador()) # Fatia 1994: o boleador da esquina rodava na jogada do meio fio com o giro cego da tarde e a molecada que laçou no boleador da esquina trocou a bola emprestada do jogo e cada visita rendia prata
        Grana.adicionar(CascalhoDaEsquina.gorjeta_cascalho()) # Fatia 1999: o cascalho da esquina rangeu no degrau da ladeira com o farfalhar da bota e a molecada que brincou no cascalho da esquina juntou a pedrinha lisa da sorte e cada visita rendia prata
        Grana.adicionar(EstilingueDaEsquina.gorjeta_estilingue()) # Fatia 2004: o estilingue da esquina alvejou a manga do pé do vizinho com o estalo do elástico e a molecada que mirou o estilingue da esquina dividiu a fruta da sorte no meio e cada visita rendia prata
        Grana.adicionar(CurvaDaLadeiraDaEsquina.gorjeta_curvaladeira()) # Fatia 2009: a curva da ladeira da esquina ensinou o pedal da descida para os que desafiam o freio e a molecada que gritou na curva da ladeira da esquina viu o ciclista passar voando e cada visita rendia prata
        Grana.adicionar(PoeiraDaEsquina.gorjeta_poeira()) # Fatia 2014: a poeira da esquina levantou no rodar da bola com o rastro do time da rua e a molecada que jogou na poeira da esquina marcou o gol do empate no fim e cada visita rendia prata
        Grana.adicionar(MuroPintadoDaEsquina.gorjeta_muropintado()) # Fatia 2019: o muro pintado da esquina ganhou um grafite novo no domingo com as latas espalhadas de sempre e a molecada que desenhou no muro pintado da esquina e cada visita rendia prata
        Grana.adicionar(BancoDePedraDaEsquina.gorjeta_bancopedra()) # Fatia 2024: o banco de pedra da esquina esfriou no fim da tarde com a pedra lisa de sempre e a turma que conversou no banco de pedra da esquina e cada visita rendia prata
        Grana.adicionar(BolaDeFutebolDaEsquina.gorjeta_bolafutebol()) # Fatia 2029: a bola de futebol da esquina rodou na partida da tarde com os gomos remendados de sempre e a molecada que disputou a bola de futebol da esquina e cada visita rendia prata
        Grana.adicionar(LixeiraGiratoriaDaEsquina.gorjeta_lixeiragiratoria()) # Fatia 2031: a lixeira giratoria da esquina girou na rodada do fim de tarde com o eixo engraxado de sempre e a molecada que disputou quem acertava a lixeira giratoria da esquina e cada visita rendia prata
        Grana.adicionar(LampiaoDePosteDaEsquina.gorjeta_lampiaoposte()) # Fatia 2039: o lampiao de poste da esquina iluminou a prosa da noite com a luz amarelada de sempre e a turma que ficou ate tarde no lampiao de poste da esquina e cada visita rendia prata
        Grana.adicionar(TorcidaDeBandeiraDaEsquina.gorjeta_torcidabandeira()) # Fatia 2044: a torcida de bandeira da esquina esticou as flâmulas no dia do classico com os varais improvisados de sempre e a molecada que pendurou a torcida de bandeira da esquina e cada visita rendia prata
        Grana.adicionar(PosteDeOndaDaEsquina.gorjeta_posteonda()) # Fatia 2049: o poste de onda da esquina curvou com o vento da baixada com a chapa batendo de sempre e a molecada que encostou o ouvido no poste de onda da esquina e cada visita rendia prata
        Grana.adicionar(PedraDoMeioDaEsquina.gorjeta_pedrameio()) # Fatia 2054: a pedra do meio da esquina marcou a posição do gol com a superfície gasta de sempre e a molecada que respeitou a pedra do meio da esquina e cada visita rendia prata
        Grana.adicionar(CavaDoBolaDaEsquina.gorjeta_cavabola()) # Fatia 2059: a cava do bola da esquina engoliu o chute forte da partida com a terra batida de sempre e a molecada que cobrou a falta na cava do bola da esquina e cada visita rendia prata
        Grana.adicionar(ArvoreDaSombraDaEsquina.gorjeta_rvoresombra()) # Fatia 2064: a arvore da sombra da esquina abrigou a roda da conversa com as raízes no asfalto de sempre e a turma que escolheu a sombra da arvore da sombra da esquina e cada visita rendia prata
        FloreiraDaCalcadaDaEsquina.gorjeta_floreiracalc()
        CaixaDeFosforoDaEsquina.gorjeta_caixafosforo()
        ChapaDeBocaDeLoboDaEsquina.gorjeta_chapabocalobo()
        PisoDeMosaicoDaEsquina.gorjeta_pisomosaico()
        LampiaoDeNaquimDaEsquina.gorjeta_lampionaquim()
        MarquiseDaEsquina.gorjeta_marquise()
        PlacaDePareDaEsquina.gorjeta_plapare()
        PlacaDeEstacionarDaEsquina.gorjeta_placesta()
        CanteiroCentralDaEsquina.gorjeta_cantecent()
        BueiroDeRaloDaEsquina.gorjeta_bueiroralo()
        PlacaDeZonaEscolarDaEsquina.gorjeta_placzona()
        CordinhaDaEsquina.gorjeta_cordinha()
        ParadaDeTaxiDaEsquina.gorjeta_paradataxi()
        BarracaDeLancheDaEsquina.gorjeta_barralanche()
        EspiralDeSabaoDaEsquina.gorjeta_espiral()
        BaldeDasTrocasDaEsquina.gorjeta_baldetroc()
        PosteDaCalcadaDaEsquina.gorjeta_postecalc()
        FlorDaEsquina.gorjeta_floresq()
        FaixaDeOfertaDaEsquina.gorjeta_faixaofer()
        BanquinhoDaEsquina.gorjeta_banquinho()
        BilheteDaEsquina.gorjeta_bilhete()
        ConeDeTransitoDaEsquina.gorjeta_cone()
        PlacaDeObrasDaEsquina.gorjeta_placaobras()
        LetreiroDeNeonDaEsquina.gorjeta_letreiro()
        ParreiralDaEsquina.gorjeta_parreiral()
        FitaDeSinalizacaoDaEsquina.gorjeta_fitasinal()
        TampaDeBueiroDaEsquina.gorjeta_tampabue()
        AroDeRodaDaEsquina.gorjeta_aroderoda()
        BaiacuDaEsquina.gorjeta_baiacu()
        CalcadaDaEsquina.gorjeta_calcada()
        TelhadoDeZincoDaEsquina.gorjeta_telhazinc()
        PombaDaEsquina.gorjeta_pomba()
        FarolDaEsquina.gorjeta_farol()
        PredioDaEsquina.gorjeta_predio()
        BuzinaDaEsquina.gorjeta_buzina()
        BandeiraDeFestaDaEsquina.gorjeta_bandfesta()
        JacarandaDaEsquina.gorjeta_jacaranda()
        EspelhoDeEsquina.gorjeta_espeesq()
        CavaleteDaEsquina.gorjeta_cavalete()
        BocaDoMetroDaEsquina.gorjeta_bocametro()
        RelogioDePontoDaEsquina.gorjeta_relogponto()
        CavaDaEsquina.gorjeta_cava()
        GradilDaEsquina.gorjeta_gradil()
        PonteDePescadorDaEsquina.gorjeta_pontepesc()
        LuminariaDeNeonDaEsquina.gorjeta_lumineon()
        CaramanchaoDaEsquina.gorjeta_caramanchao()
        SireneDaEsquina.gorjeta_sirene()
        PlacaDeObraDaEsquina.gorjeta_placaobra()
        CavaleteDeAvisoDaEsquina.gorjeta_cavaviso()
        CanteiroDeFloresDaEsquina.gorjeta_canteflor()
        PlacaPublicitariaDaEsquina.gorjeta_placapub()
        BancoDePegaDaEsquina.gorjeta_bancpega()
        PlacaDeZebrasDaEsquina.gorjeta_plazebras()
        TraveDeFutebolDaEsquina.gorjeta_travfuteb()
        ParquinhoDeAreiaDaEsquina.gorjeta_parareia()
        PedraDaQuinaDaEsquina.gorjeta_pedquina()
        VagaDeEstacionamentoDaEsquina.gorjeta_vagaestac()
        BancaDePeixeDaEsquina.gorjeta_bancpeixe()
        BaldeDeCalDaEsquina.gorjeta_baldcal()
        MolduraDeJanelaDaEsquina.gorjeta_moldjanela()
        ParachoqueDaEsquina.gorjeta_parachoque()
        BuzinaDeCarroDaEsquina.gorjeta_buzcarro()
        LatinhaDaEsquina.gorjeta_latcha()
        BanquinhoDeFrenteDaEsquina.gorjeta_banfrente()
        CasinhaDePomboDaEsquina.gorjeta_caspombo()
        CaixaDeCaboDaEsquina.gorjeta_caixcabo()
        PortaoDeCancelaDaEsquina.gorjeta_portcancela()
        ManilhaDaEsquina.gorjeta_manilha()
        BicaDeAguaDaEsquina.gorjeta_bicaagua()
        FitaDeCebrinhaDaEsquina.gorjeta_fitcebrinha()
        ParalelepipedoDaEsquina.gorjeta_parapedra()
        CachorroDaEsquina.gorjeta_cachoesq()
        LajotaDaEsquina.gorjeta_lajota()
        BocaDeLoboNovaDaEsquina.gorjeta_bocalobonova()
        PlacaDeUmViaDaEsquina.gorjeta_placaumvia()
        CandelabroDaEsquina.gorjeta_candelabro()
        MuroDeGrafiteDaEsquina.gorjeta_murografite()
        ArvoreDaEsquina.gorjeta_arvore()
        TampaoDaEsquina.gorjeta_tampao()
        BueiroVelhoDaEsquina.gorjeta_bueirovelho()
        PredioBaixoDaEsquina.gorjeta_predbaixo()
        CabineDaEsquina.gorjeta_cabine()
        JanelaDaEsquina.gorjeta_janela()
        GarrafaDeLeiteDaEsquina.gorjeta_garraleite()
        VisorDaEsquina.gorjeta_visor()
        BancaDaEsquina.gorjeta_banca()
        PapelaoDaEsquina.gorjeta_papelao()
        BancaDeCocoDaEsquina.gorjeta_bancacoco()
        BancaDeBalaDaEsquina.gorjeta_bancabala()
        BancaDePeixeFrescoDaEsquina.gorjeta_bancapeixe()
        ComedouroDosPombosDaEsquina.gorjeta_comedouro()
        NinhoDoPomboDaEsquina.gorjeta_ninhopombo()
        CaixinhaDeFosforoDaEsquina.gorjeta_caixinha()
        BaldeDosPeixesDaEsquina.gorjeta_baldepeixe()
        BalcaoDosPeixesDaEsquina.gorjeta_balcaopeixe()
        BancaDaCarrocaDaEsquina.gorjeta_bancacarroca()
        AroDaCarrocaDaEsquina.gorjeta_aro()
        CestaDoFeiranteDaEsquina.gorjeta_cestafeirante()
        CordinhaDaFilaDaEsquina.gorjeta_cordinha()
        FeiraDoDomingoDaEsquina.gorjeta_feiradomingo()
        PesinhoDaFeiraDaEsquina.gorjeta_pesinhofeira()
        GamelaDasLaranjasDaEsquina.gorjeta_gamellaranja()
        SacolaDaFeiraDaEsquina.gorjeta_sacola()
        TampaDaGamelaDaEsquina.gorjeta_tampagamela()
        PratoDeBordaDaEsquina.gorjeta_pratoborda()
        CestinhaDaFeiraDaEsquina.gorjeta_cestinhafeira()
        TampaDaCuiaDoAdego.gorjeta_tampacuia()
        TapeteDaBancaDaEsquina.gorjeta_tapetebanca()
        CestinhaDaBancaDaEsquina.gorjeta_cestinhabanca()
        BancadaDaFeiraDaEsquina.gorjeta_bancadafeira()
        RelogioDaFilaDaEsquina.gorjeta_relogiofila()
        CanoaDasFrutasDaEsquina.gorjeta_canoafrutas()
        PregoDaBancaDaEsquina.gorjeta_pregobanca()
        GamelaDasFrutasDaEsquina.gorjeta_gamelafrutas()
        PaneiroDaEsquina.gorjeta_paneiro()
        BalcaoDaFrutaDaEsquina.gorjeta_balcaofruta()
        CordinhaDaBancaDaEsquina.gorjeta_cordinhabanca()
        TabuaDoQueijoDaEsquina.gorjeta_tabuaqueijo()
        CaixinhaDaMoedaDaEsquina.gorjeta_caixinhamoeda()
        FeiraDaTardeDaEsquina.gorjeta_feiratarde()
        JornalDaBancaDaEsquina.gorjeta_jornalbanca()
        BarracaDaSobraDaEsquina.gorjeta_barracasobra()
        CaixaDoJornalDaEsquina.gorjeta_caixajornal()
        ToldoDaFeiraDaEsquina.gorjeta_toldofeira()
        CordinhaDoToldoDaEsquina.gorjeta_cordinhotoldo()
        TabuaDaFrutaDaEsquina.gorjeta_tabuafruta()
        LonaDaBarracaDaEsquina.gorjeta_lonabarraca()
        BalancaDaFrutaDaEsquina.gorjeta_balancafruta()
        CordaDaBarracaDaEsquina.gorjeta_cordabarraca()
        SacolaDaFrutaDaEsquina.gorjeta_sacolafruta()
        LousaDaMangaDaEsquina.gorjeta_lousamanga()
        CestoDaLaranjaDaEsquina.gorjeta_cestolaranja()
        CordaDaMangaDaEsquina.gorjeta_cordamanga()
        GamelaDaLaranjaDaEsquina.gorjeta_gamelalaranja()
        PapelDaMangaDaEsquina.gorjeta_papelmanga()
        PencadaDaBananaDaEsquina.gorjeta_pencadabanana()
        PesoDaBalancaDaEsquina.gorjeta_pesobalanca()
        PrateleiraDaFrutaDaEsquina.gorjeta_prateleirafruta()
        CestaDaUvaDaEsquina.gorjeta_cestauva()
        PratoDaBananaDaEsquina.gorjeta_pratobanana()
        BancadaDaFrutaDaEsquina.gorjeta_bancadafruta()
        PesoDoToldoDaEsquina.gorjeta_pesotoldo()
        CestaDoAbacateDaEsquina.gorjeta_cestaabacate()
        BandejinhaDaBananaDaEsquina.gorjeta_bandejinhabanana()
        CestaDaBergamotaDaEsquina.gorjeta_cestabergamota()
        PratoDaCarambolaDaEsquina.gorjeta_pratocarambola()
        CestaDaFrutaDaEsquina.gorjeta_cestafruta()
        BandejinhaDaMangaDaEsquina.gorjeta_bandejinhamanga()
        CestaDaMangaDaEsquina.gorjeta_cestamanga()
        PesoDaToalhaDaEsquina.gorjeta_pesotoalha()
        PapelDoFigoDaEsquina.gorjeta_papelfigo()
        FeirinhaDoFigoDaEsquina.gorjeta_feirinhafigo()
        GanchoDoFigoDaEsquina.gorjeta_ganchofigo()
        VaralzinhoDoFigoDaEsquina.gorjeta_varalzinhofigo()
        GamelaDoFigoDaEsquina.gorjeta_gamelafigo()
        ToalhinhaDoFigoDaEsquina.gorjeta_toalinhafigo()
        GavetaDoFigoDaEsquina.gorjeta_gavetafigo()
        SacoDoFigoDaEsquina.gorjeta_sacofigo()
        ForquilhaDoFigoDaEsquina.gorjeta_forquinhafigo()
        LonaDoFigoDaEsquina.gorjeta_lonafigo()
        BalcaoDoFigoDaEsquina.gorjeta_gorjeta_balcaofigo()
        PrateleiraDoFigoDaEsquina.gorjeta_prateleirafigo()
        AroDoFigoDaEsquina.gorjeta_arofigo()
        GradeDoFigoDaEsquina.gorjeta_gradefigo()
        LastroDoFigoDaEsquina.gorjeta_lastrofigo()
        TravessaDoFigoDaEsquina.gorjeta_travessafigo()
        TendaDoFigoDaEsquina.gorjeta_tendafigo()
        ForroDoFigoDaEsquina.gorjeta_forrofigo()
        CalhaDoFigoDaEsquina.gorjeta_calhafigo()
        FachadaDoFigoDaEsquina.gorjeta_fachadafigo()
        RamaDoFigoDaEsquina.gorjeta_ramafigo()
        FrutoDoFigoDaEsquina.gorjeta_frutofigo()
        GalhoDoFigoDaEsquina.gorjeta_galhofigo()
        FolhaDoFigoDaEsquina.gorjeta_folhafigo()
        CangalhaDoFigoDaEsquina.gorjeta_cangalhafigo()
        TarimbaDoFigoDaEsquina.gorjeta_tarimbafigo()
        SuporteDoFigoDaEsquina.gorjeta_suportefigo()
        JirauDoFigoDaEsquina.gorjeta_jiraufigo()
        BalaioDoFigoDaEsquina.gorjeta_balaiofigo()
        TaleigaDoFigoDaEsquina.gorjeta_taleigafigo()
        FundoDoFigoDaEsquina.gorjeta_fundofigo()
        CofoDoFigoDaEsquina.gorjeta_cofofigo()
        CaixaDoFigoDaEsquina.gorjeta_caxafigo()
        EsteiraDoFigoDaEsquina.gorjeta_gorjeta_esteirafigo()
        ColchaDoFigoDaEsquina.gorjeta_colchafigo()
        PauzinhoDoFigoDaEsquina.gorjeta_pauzinhofigo()
        EscorredorDoFigoDaEsquina.gorjeta_escorredorfigo()
        MedidaDoFigoDaEsquina.gorjeta_medidafigo()
        TabuinhaDoFigoDaEsquina.gorjeta_tabuinhafigo()
        CestinhaDoFigoDaEsquina.gorjeta_cestinhafigo()
        CumbuquinhaDoFigoDaEsquina.gorjeta_cumbuquinhafigo()
        BandejaDoFigoDaEsquina.gorjeta_bandejafigo()
        PratinhoDoFigoDaEsquina.gorjeta_pratinhofigo()
        MesaDoFigoDaEsquina.gorjeta_mesafigo()
        CestoDoFigoDaEsquina.gorjeta_cestofigo()
        CaixoteDoFigoDaEsquina.gorjeta_caixotefigo()
        CaixoteDoAbacaxiDaEsquina.gorjeta_caixoteabacaxi()
        CaixoteDaPeraDaEsquina.gorjeta_caixotepera()
        CaixoteDaJacaDaEsquina.gorjeta_caixotejaca()
        CaixoteDoPessegoDaEsquina.gorjeta_caixotepessego()
        CaixoteDaJabuticabaDaEsquina.gorjeta_caixotejabuticaba()
        CaixoteDaBergamotaDaEsquina.gorjeta_caixotebergamota()
        CaixoteDaCarambolaDaEsquina.gorjeta_caixotecarambola()
        CaixoteDoMamaoDaEsquina.gorjeta_caixotemamao()
        CaixoteDoAbacateDaEsquina.gorjeta_caixoteabacate()
        CaixoteDaMangaDaEsquina.gorjeta_caixotemanga()
        CaixoteDaUvaDaEsquina.gorjeta_caixoteuva()
        CaixoteDaMacaDaEsquina.gorjeta_caixotemaca()
        CaixoteDaLaranjaDaEsquina.gorjeta_caixotelaranja()
        JarraDaLaranjaDaEsquina.gorjeta_jarralaranja()
        BalancaDoQueijoDaEsquina.gorjeta_balancaqueijo()
        BalancaDaBananaDaEsquina.gorjeta_balancabanana()
        PesinhoDaFilaDoOnibusDaEsquina.gorjeta_pesinhonibus()
        BarracaDaFeiraDaEsquina.gorjeta_barraca()
        FeiraDaManhaDaEsquina.gorjeta_feiramanha()
        PesinhoDaFilaDaEsquina.gorjeta_pesinho()
        ChapeuDePalhaDaEsquina.gorjeta_chapeupalha()
        LonaDaCarrocaDaEsquina.gorjeta_lona()
        PosteDoOnibusDaEsquina.gorjeta_posteonibus()
        TremDaBotijaDaEsquina.gorjeta_trembotija()
        BaciaDasLaranjasDaEsquina.gorjeta_bacialaranja()
        BalancaDeMaoDaEsquina.gorjeta_balanca()
        BaldeDeLaranjaDaEsquina.gorjeta_baldelaranja()
        HidrometroDaEsquina.gorjeta_hidrometro()
        BancaDeVerduraDaEsquina.gorjeta_bancaverdura()
        BancaDeAmendoimDaEsquina.gorjeta_bancamendoim()
        TampoDaEsquina.gorjeta_tampo()
        PortaoDaEsquina.gorjeta_portao()
        TamborDaBandaDaEsquina.gorjeta_tamborbanda()
        CanteiroDeFlorDaEsquina.gorjeta_canteiro()
        GeradorDaEsquina.gorjeta_gerador()
        ParquimetroDaEsquina.gorjeta_parquimetro()
        TampaDoBueiroNovaDaEsquina.gorjeta_tampabueiro()
        MuretaDaCurvaDaEsquina.gorjeta_muretacurva()
        AbrigoDeBusaoDaEsquina.gorjeta_abrigobusao()
        CaixaDeLataDaEsquina.gorjeta_caixalata()
        ArvoreDaQuinaDaEsquina.gorjeta_arvquina()
        CavaletaDaEsquina.gorjeta_cavaleta()
        TampaoDeBueiroDaEsquina.gorjeta_tampbueiro()
        PlacaDeMaoDaEsquina.gorjeta_placamao()
        SinalDeNeutraDaEsquina.gorjeta_sinalneutra()
        CorrimaoDaEsquina.gorjeta_corrimao()
        RadarDaEsquina.gorjeta_radar()
        LixeiraDeChaoDaEsquina.gorjeta_lixchao()
        CarambolaDaEsquina.gorjeta_carambola()
        BancoDeFeiraDaEsquina.gorjeta_bfeira()
        QuadroDeAvisosDaEsquina.gorjeta_qaviso()
        RelogioDaEsquina.gorjeta_relogioesq()
        CabineTelefonicaDaEsquina.gorjeta_cabinetel()
        ItinerarioDeOnibusDaEsquina.gorjeta_itinerario()
        BancoDeRuaDaEsquina.gorjeta_bancorua()
        PedraDaCalcadaDaEsquina.gorjeta_pedracalc()
        OmbreloneDaEsquina.gorjeta_ombrelone()
        LixeiraSeletivaDaEsquina.gorjeta_lixseletiva()
        CaixaDaVendedoraDaEsquina.gorjeta_caixavend()
        EspelhoDeTrafeDaEsquina.gorjeta_esptrafe()
        JardineiraDaEsquina.gorjeta_jardineira()
        MeioPosteDaEsquina.gorjeta_meioposte()
        OmbreiraDaGaleriaDaEsquina.gorjeta_ombgaleria()
        BancaDeFlorDaEsquina.gorjeta_bancaflor()
        PosteDeAvenidaDaEsquina.gorjeta_posteaven()
        MeioFioDaEsquina.gorjeta_meiofio()
        TabuletaDeSaldoDaEsquina.gorjeta_tabsaldo()
        CortaVentoDaEsquina.gorjeta_cortavento()
        GradeDeJanelaDaEsquina.gorjeta_gradejanela()
        OmbreiraDePortaDaEsquina.gorjeta_ombport()
        CachepoDeFlorDaEsquina.gorjeta_cachepoflor()
        BancoDeJardimDaEsquina.gorjeta_bancjardim()
        Grana.adicionar(BalsaDePapelDaEsquina.gorjeta_balsapapel()) # Fatia 1924: a balsa de papel da esquina navegava na vala da chuva depois do temporal e a molecada que soltava a balsa de papel da esquina torcia da beira com os pés na lama e cada visita rendia prata
        Grana.adicionar(CanteiroDePimentaDaEsquina.gorjeta_canteiropimenta()) # Fatia 1904: o canteiro de pimenta da esquina esquentava o meio-fio da casa da esquina e a vizinha que colhia do canteiro de pimenta da esquina dividia o molho com a rua inteira e cada visita rendia prata
        Grana.adicionar(CarrocaDaEsquina.gorjeta_carroca()) # Fatia 1844: a carroça da esquina parava na sombra do poste do meio-dia e o padeiro que descia da carroça da esquina entregava o pão na janela e cada visita rendia prata
        Grana.adicionar(MoedaDaEsquina.gorjeta_moeda()) # Fatia 1834: a moeda da esquina decidia o time na cara ou coroa da calçada e a molecada que jogava a moeda da esquina arrumava o jogo do quarteirão e cada visita rendia prata
        Grana.adicionar(BancoDeOnibusDaEsquina.gorjeta_bancoonibus()) # Fatia 1364: o banco de madeira do ponto de ônibus da esquina descansava a perna da vila e a visita que sentava no banco ficava mais umas horas conversando e perdia o busão de boa e cada visita rendia prata
        Grana.adicionar(FonteDaEsquina.gorjeta_fonte()) # Fatia 1354: a fonte de cimento na praça da esquina jorrava a água gelada da tarde e a visita que enchia a garrafa nela levava a frescura pra casa e cada visita rendia prata
        Grana.adicionar(CarrinhoDePipaDaEsquina.gorjeta_carrinho()) # Fatia 1344: o carrinho de pipa na porta da esquina vendia linha e cerol da tarde e a visita que comprava a pipa voltava voando com a meninada no lote e cada visita rendia prata
        Grana.adicionar(BombaDeGasolinaDaEsquina.gorjeta_bomba()) # Fatia 1334: a bomba de gasolina antiga na esquina abastecia a moto da vila e a visita que chegava de moto saia com o tanque cheio e a conversa em dia e cada visita rendia prata
        Grana.adicionar(OrelhaoDaEsquina.gorjeta_orelhao()) # Fatia 1324: o orelhão azul na esquina era a linha direta da vila e a visita que ligava prã mãe contava que tava tudo bem e voltava sorrindo e cada visita rendia prata
        Grana.adicionar(CestoDoPaoDaEsquina.gorjeta_cestopao()) # Fatia 3409: o cesto de pão quente na banca da esquina cheirava pão fresco para toda a rua
        Grana.adicionar(SacoDoCarvaoDaEsquina.gorjeta_sacocarvao()) # Fatia 3413: o saco de carvão na esquina acendia o churrasco da noite e o cheiro corria a rua
        Grana.adicionar(CestoDeFrutasDaEsquina.gorjeta_cestadefrutas()) # Fatia 3419: o cesto de frutas na banca da esquina trazia cor e cheiro de feira para a rua
        Grana.adicionar(BandejaDeDocesDaEsquina.gorjeta_bandejadedoces()) # Fatia 3423: a bandeja de doces na esquina chamava criança e velhinho para o docinho da tarde
        Grana.adicionar(BananaDaBancaDaEsquina.gorjeta_bananabanca()) # Fatia 3429: a banana da banca da esquina madurava ao sol e virava suco de banana da tarde
        Grana.adicionar(SacoDeAreiaDaEsquina.gorjeta_sacoareia()) # Fatia 3433: o saco de areia na esquina segurava a barricada da blitz e avisava a rua
        Grana.adicionar(LanternaDoFarolDaEsquina.gorjeta_lanterna()) # Fatia 3438: a lanterna do farol na esquina iluminava a rua a noite e guiava a visita em casa
        Grana.adicionar(CadeadoDoBaileDaEsquina.gorjeta_cadeadobaile()) # Fatia 3444: o cadeado do baile na esquina trancava a porta do salao e guardava a festa ate sabado
        Grana.adicionar(CaixoteDoFrioDaEsquina.gorjeta_caixote()) # Fatia 3449: o caixote de frio na esquina guardava a bebida gelada e chamava a roda da tarde
        Grana.adicionar(EspelhoDoVestiarioDaEsquina.gorjeta_espelho()) # Fatia 3454: o espelho do vestiario na esquina devolve o olhar da visita e arruma a fantasia do baile
        Grana.adicionar(MapaDoTesouroDaEsquina.gorjeta_tesouro()) # Fatia 3459: o mapa do tesouro na esquina guardava o tesouro da vila e chamava pirata de visita
        Grana.adicionar(LixeiraDeReciclagemDaEsquina.gorjeta_reciclagem()) # Fatia 3464: a lixeira de reciclagem na esquina separava o lixo da rua e ensina a visita a separar
        Grana.adicionar(MapaDaPraiaDaEsquina.gorjeta_praia()) # Fatia 3469: o mapa da praia na esquina marcava a faixa de areia e chamava banho de sol
        Grana.adicionar(VentosaDoVidroDaEsquina.gorjeta_ventosa()) # Fatia 3480: a ventosa do vidro na esquina segurava o cartaz da banca e resistia ao vento
        Grana.adicionar(CestariaDoPaoDaEsquina.gorjeta_cestaria()) # Fatia 3486: a cestaria de pao na esquina vendia pao quentinho e chamava fila na banca
        Grana.adicionar(CestoDeLixoDaEsquina.gorjeta_lixo()) # Fatia 3491: o cesto de lixo na esquina guardava o lixo da banca e mantinha a rua limpa
        Grana.adicionar(MapaDoBairroDaEsquina.gorjeta_bairro()) # Fatia 3499: o mapa do bairro na esquina marcava as ruas da vila e guiava a visita em casa
        Grana.adicionar(VentosaDoCartazDaEsquina.gorjeta_cartaz()) # Fatia 3510: a ventosa do cartaz na esquina segurava o preco na banca e resistia a chuva
        Grana.adicionar(RadioDoBarDaEsquina.gorjeta_radio()) # Fatia 3515: o radio do bar da esquina tocava a musica da banca e animava a rua
        Grana.adicionar(CadeadoDoPortaoDaEsquina.gorjeta_portao()) # Fatia 3519: o cadeado do portao na esquina trancava a entrada da banca e protegia a marchand
        Grana.adicionar(CadeadoDoMuretaDaEsquina.gorjeta_mureta()) # Fatia 3529: o cadeado da mureta na esquina trancava a caixa de ferramentas e protegia a banca
        Grana.adicionar(TabuletaDePrecosDaEsquina.gorjeta_precos()) # Fatia 3532: a tabuleta de precos na esquina anotava os precos da banca e evitava discussao
        Grana.adicionar(BaldeDeLimpezaDaEsquina.gorjeta_limpeza()) # Fatia 3534: o balde de limpeza na esquina lavava a calcada e deixava a rua limpa
        Grana.adicionar(CestariaDeDocesDaEsquina.gorjeta_doces()) # Fatia 3536: a cestaria de doces na esquina guardava o docinho da banca e chamava a crianca
        Grana.adicionar(VentosaDoAvisoDaEsquina.gorjeta_aviso()) # Fatia 3540: a ventosa do aviso na esquina segurava o recado na parede e resistia a chuva
        Grana.adicionar(FrascosDeErvasDaEsquina.gorjeta_ervas()) # Fatia 3543: os frascos de ervas na esquina guardavam as ervas do cha e perfumavam a banca
        Grana.adicionar(RadioDaCozinhaDaEsquina.gorjeta_radio()) # Fatia 3566: o radio da cozinha da esquina tocava a musica do almoco e animava a banca
        Grana.adicionar(SaboneteDeChoaoDaEsquina.gorjeta_sabonete()) # Fatia 3572: O sabonete de choao na esquina lavava as mao da visita e cheirava a banca limpa.
        Grana.adicionar(PlacaDeNeonDaEsquina.gorjeta_neon()) # Fatia 3580: A placa de neon da esquina piscava o nome da banca mesmo de madrugada.
        Grana.adicionar(MegafoneDaEsquina.gorjeta_som()) # Fatia 3585: O megafone da esquina chamava a visita para a promocao da banca.
        Grana.adicionar(CarrinhoDeComprasDaEsquina.gorjeta_compras()) # Fatia 3586: O carrinho de compras da esquina levava a visita ate a porta de casa.
        Grana.adicionar(CestoDePaoDaEsquina.gorjeta_pao()) # Fatia 3589: O cesto de pao da esquina esquentava o pao frances antes do cafe da manha.
        Grana.adicionar(AmarelinhaDaEsquina.gorjeta_jogo()) # Fatia 3594: A amarelinha da esquina entretetinha as criancas enquanto a banca não abria.
        Grana.adicionar(CestoDeJornalDaEsquina.gorjeta_jornal()) # Fatia 3599: O cesto de jornal da esquina guardava os exemplares do dia para a visita ler.
        Grana.adicionar(SacolaDeComprasDaEsquina.gorjeta_sacola()) # Fatia 3604: A sacola de compras da esquina carregava os pedidos da visita ate em casa.
        Grana.adicionar(LequeDePalhaDaEsquina.gorjeta_leque()) # Fatia 3610: O leque de palha da esquina refrescava a visita no calor do meio dia.
        Grana.adicionar(BancaDeRevistaDaEsquina.gorjeta_revista()) # Fatia 3615: A banca de revista da esquina trazia as novidades da semana para a visita ler.
        Grana.adicionar(PetecaDaEsquina.gorjeta_jogo()) # Fatia 3623: A peteca da esquina animava a pelada da visita no fim da tarde.
        Grana.adicionar(PonchoDaEsquina.gorjeta_chuva()) # Fatia 3630: O poncho da esquina protegia a banca da chuva de verao.
        Grana.adicionar(LixeiroDePapelDaEsquina.gorjeta_lixo()) # Fatia 3634: O lixeiro de papel da esquina mantinha a banca limpa para a visita.
        Grana.adicionar(TendaDaEsquina.gorjeta_tenda()) # Fatia 3640: A tenda da esquina protegia a banca do sol forte do meio dia.
        Grana.adicionar(JornaleiroDaEsquina.gorjeta_jornal()) # Fatia 3644: O jornaleiro da esquina anunciava as manchetes do dia para a visita.
        Grana.adicionar(BoneDePalhaDaEsquina.gorjeta_chapeu()) # Fatia 3650: O bone de palha da esquina protegia a banca do sol da tarde.
        Grana.adicionar(PortaJornalDaEsquina.gorjeta_jornal()) # Fatia 3654: O porta jornal da esquina deixava o diario do dia visivel para a visita.
        Grana.adicionar(ImpermeavelDaEsquina.gorjeta_chuva()) # Fatia 3660: O impermeavel da esquina protegia a banca quando a chuva chegava.
        Grana.adicionar(RevisteiroDaEsquina.gorjeta_revista()) # Fatia 3664: O revisteiro da esquina exibia as revistas da semana para a visita.
        Grana.adicionar(CangaDaEsquina.gorjeta_sombra()) # Fatia 3670: A canga da esquina fazia sombra na banca no calor da tarde.
        Grana.adicionar(AlmanaqueDaEsquina.gorjeta_leitura()) # Fatia 3674: O almanaque da esquina trazia as previsoes do tempo para a visita.
        Grana.adicionar(SombrinhaDaEsquina.gorjeta_sombra()) # Fatia 3680: A sombrinha da esquina protegia a banca do sol forte.
        Grana.adicionar(CalendarioDaEsquina.gorjeta_data()) # Fatia 3684: O calendario da esquina marcava os feriados e datas importantes da visita.
        Grana.adicionar(GuardaSolDaEsquina.gorjeta_sol()) # Fatia 3690: O guarda sol da esquina protegia a banca dos raios do meio dia.
        Grana.adicionar(AgendaDaEsquina.gorjeta_anotacoes()) # Fatia 3694: A agenda da esquina anotava os compromissos da banca e da visita.
        Grana.adicionar(ToldoDeLonaDaEsquina.gorjeta_sombra()) # Fatia 3700: O toldo de lona da esquina fazia sombra na banca no calor da tarde.
        Grana.adicionar(CadernoDaEsquina.gorjeta_notas()) # Fatia 3704: O caderno da esquina anotava os pedidos da visita e as dividas da banca.
        Grana.adicionar(LonaDaEsquina.gorjeta_sombra()) # Fatia 3710: A lona da esquina protegia a banca do sol e da chuva.
        Grana.adicionar(BlocoDeNotasDaEsquina.gorjeta_notas()) # Fatia 3714: O bloco de notas da esquina anotava os recados da banca e da visita.
        Grana.adicionar(LonaDeProtecaoDaEsquina.gorjeta_protecao()) # Fatia 3720: A lona de protecao da esquina cobria a banca quando chovia.
        Grana.adicionar(BlocoDeDesenhoDaEsquina.gorjeta_desenho()) # Fatia 3724: O bloco de desenho da esquina animava as criancas da visita.
        Grana.adicionar(TarpDaEsquina.gorjeta_protecao()) # Fatia 3730: O tarp da esquina cobria a banca quando a chuva apertava.
        Grana.adicionar(BlocoDeAnotacoesDaEsquina.gorjeta_anotacoes()) # Fatia 3734: O bloco de anotacoes da esquina registrava os recados da banca.
        Grana.adicionar(TarpDeLonaDaEsquina.gorjeta_protecao()) # Fatia 3740: O tarp de lona da esquina protegia a banca da chuva forte.
        Grana.adicionar(BlocoDeRecadosDaEsquina.gorjeta_recados()) # Fatia 3744: O bloco de recados da esquina guardava as mensagens da banca.
        Grana.adicionar(TarpDeProtecaoDaEsquina.gorjeta_protecao()) # Fatia 3750: O tarp de protecao da esquina cobria a banca nas horas de chuva.
        Grana.adicionar(BlocoDeMensagensDaEsquina.gorjeta_mensagens()) # Fatia 3754: O bloco de mensagens da esquina anotava os recados para a visita.
        Grana.adicionar(TarpDeChuvaDaEsquina.gorjeta_chuva()) # Fatia 3760: O tarp de chuva da esquina protegia a banca nos dias de temporal.
        Grana.adicionar(BlocoDeLembretesDaEsquina.gorjeta_lembretes()) # Fatia 3764: O bloco de lembretes da esquina anotava as tarefas da banca.
        Grana.adicionar(TarpDeVentoDaEsquina.gorjeta_vento()) # Fatia 3770: O tarp de vento da esquina protegia a banca nos dias de vento forte.
        Grana.adicionar(BlocoDePautaDaEsquina.gorjeta_pauta()) # Fatia 3774: O bloco de pauta da esquina anotava a ordem do dia da banca.
        Grana.adicionar(TarpDeSolDaEsquina.gorjeta_sol()) # Fatia 3780: O tarp de sol da esquina protegia a banca dos raios fortes do meio dia.
        Grana.adicionar(QuadroDeRecadosDaEsquina.gorjeta_recados()) # Fatia 3784: O quadro de recados da esquina exibia as mensagens da banca.
        Grana.adicionar(TarpDeTempestadeDaEsquina.gorjeta_tempestade()) # Fatia 3790: O tarp de tempestade da esquina protegia a banca nos dias de chuva forte.
        Grana.adicionar(MuralDeRecadosDaEsquina.gorjeta_recados()) # Fatia 3794: O mural de recados da esquina exibia as mensagens da banca.
        Grana.adicionar(TarpDeTemporalDaEsquina.gorjeta_temporal()) # Fatia 3800: O tarp de temporal da esquina protegia a banca nos dias de chuva.
        Grana.adicionar(CadernetaDeRecadosDaEsquina.gorjeta_recados()) # Fatia 3804: A caderneta de recados da esquina guardava as mensagens da banca.
        Grana.adicionar(CapaDeProtecaoDaEsquina.gorjeta_protecao()) # Fatia 3810: A capa de protecao da esquina cobria a banca quando chovia.
        Grana.adicionar(LousaDeRecadosDaEsquina.gorjeta_recados()) # Fatia 3814: A lousa de recados da esquina exibia as mensagens da banca com giz.
        Grana.adicionar(CapaDeTemporalDaEsquina.gorjeta_temporal()) # Fatia 3820: A capa de temporal da esquina protegia a banca nos dias de chuva.
        Grana.adicionar(LousaDeMensagensDaEsquina.gorjeta_mensagens()) # Fatia 3824: A lousa de mensagens da esquina exibia as mensagens da banca com giz.
        Grana.adicionar(PonchoDeProtecaoDaEsquina.gorjeta_protecao()) # Fatia 3830: O poncho de protecao da esquina cobria a banca quando chovia.
        Grana.adicionar(LousaDeAnotacoesDaEsquina.gorjeta_anotacoes()) # Fatia 3834: A lousa de anotacoes da esquina exibia os recados da banca com giz.
        Grana.adicionar(PonchoDeChuvaDaEsquina.gorjeta_chuva()) # Fatia 3840: O poncho de chuva da esquina protegia a banca nos dias de temporal.
        Grana.adicionar(LousaDeLembretesDaEsquina.gorjeta_lembretes()) # Fatia 3844: A lousa de lembretes da esquina exibia os recados da banca com giz.
        Grana.adicionar(BandejaDeServicosDaEsquina.gorjeta_servicos()) # Fatia 3850: A bandeja de servicos da esquina reunia os itens da banca.
        Grana.adicionar(LetreiroDePrecosDaEsquina.gorjeta_letreiro_precos()) # Fatia 3855: O letreiro de precos da esquina exibia as ofertas da banca.
        Grana.adicionar(ArrastaoDeRedesDaEsquina.gorjeta_redes()) # Fatia 3860: O arrastao de redes da esquina guardava as redes da banca.
        Grana.adicionar(CaboDeBandeiraDaEsquina.gorjeta_bandeira()) # Fatia 3865: O cabo de bandeira da esquina suportava a bandeira da banca.
        Grana.adicionar(MastroDeBandeiraDaEsquina.gorjeta_mastro_3870()) # Fatia 3870: O mastro de bandeira da esquina sustentava a bandeira da banca.
        Grana.adicionar(EstecaDeSinalizacaoDaEsquina.gorjeta_sinalizacao_3875()) # Fatia 3875: A esteca de sinalizacao da esquina apontava as direcoes da banca.
        Grana.adicionar(FaixaDeAnunciosDaEsquina.gorjeta_anuncios()) # Fatia 3880: A faixa de anuncios da esquina divulgava as ofertas da banca.
        Grana.adicionar(PainelDeAvisosDaEsquina.gorjeta_avisos_3885()) # Fatia 3885: O painel de avisos da esquina exibia os recados da banca.
        Grana.adicionar(FaixaDePrecosDaEsquina.gorjeta_faixa_precos()) # Fatia 3890: A faixa de precos da esquina exibia as ofertas da banca.
        Grana.adicionar(PainelDePrecosDaEsquina.gorjeta_painel_precos()) # Fatia 3895: O painel de precos da esquina destacava os produtos da banca.
        Grana.adicionar(FaixaDeOfertasDaEsquina.gorjeta_ofertas()) # Fatia 3900: A faixa de ofertas da esquina divulgava os precos da banca.
        Grana.adicionar(PainelDeOfertasDaEsquina.gorjeta_painel_ofertas()) # Fatia 3905: O painel de ofertas da esquina destacava as promocoes da banca.
        Grana.adicionar(FaixaDePromocoesDaEsquina.gorjeta_promocoes()) # Fatia 3910: A faixa de promocoes da esquina divulgava as ofertas da banca.
        Grana.adicionar(PainelDePromocoesDaEsquina.gorjeta_painel_promocoes()) # Fatia 3915: O painel de promocoes da esquina destacava as ofertas da banca.
        Grana.adicionar(FaixaDeDestaquesDaEsquina.gorjeta_destaques()) # Fatia 3920: A faixa de destaques da esquina exibia as ofertas da banca.
        Grana.adicionar(PainelDeDestaquesDaEsquina.gorjeta_painel_destaques()) # Fatia 3925: O painel de destaques da esquina destacava as promocoes da banca.
        Grana.adicionar(FaixaDeAvisosDaEsquina.gorjeta_faixa_avisos()) # Fatia 3930: A faixa de avisos da esquina exibia os recados da banca.
        Grana.adicionar(PainelDeRecadosDaEsquina.gorjeta_recados_3935()) # Fatia 3935: O painel de recados da esquina exibia as mensagens da banca.
        Grana.adicionar(FaixaDeRecadosDaEsquina.gorjeta_faixa_recados()) # Fatia 3940: A faixa de recados da esquina exibia as mensagens da banca.
        Grana.adicionar(PainelDeMensagensDaEsquina.gorjeta_mensagens_3945()) # Fatia 3945: O painel de mensagens da esquina exibia os recados da banca.
        Grana.adicionar(FaixaDeMensagensDaEsquina.gorjeta_faixa_mensagens()) # Fatia 3950: A faixa de mensagens da esquina exibia os recados da banca.
        Grana.adicionar(PainelDeComunicadosDaEsquina.gorjeta_comunicados()) # Fatia 3955: O painel de comunicados da esquina exibia os recados da banca.
        Grana.adicionar(FaixaDeComunicadosDaEsquina.gorjeta_faixa_comunicados()) # Fatia 3960: A faixa de comunicados da esquina exibia os recados da banca.
        Grana.adicionar(PainelDeInformacoesDaEsquina.gorjeta_informacoes_painel()) # Fatia 3965: O painel de informacoes da esquina exibia os recados da banca.
        Grana.adicionar(FaixaDeInformacoesDaEsquina.gorjeta_faixa_informacoes()) # Fatia 3970: A faixa de informacoes da esquina exibia os recados da banca.
        Grana.adicionar(PainelDeNoticiasDaEsquina.gorjeta_noticias()) # Fatia 3975: O painel de noticias da esquina exibia os recados da banca.
        Grana.adicionar(FaixaDeNoticiasDaEsquina.gorjeta_faixa_noticias()) # Fatia 3980: A faixa de noticias da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeRecadosDaEsquinaLote3985.gorjeta_mural_recados()) # Fatia 3985: O mural de recados da esquina exibia as mensagens da banca.
        Grana.adicionar(MuralDeInformacoesDaEsquina.gorjeta_mural_informacoes()) # Fatia 3990: O mural de informacoes da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeNoticiasDaEsquina.gorjeta_mural_noticias()) # Fatia 3995: O mural de noticias da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeComunicadosDaEsquina.gorjeta_mural_comunicados()) # Fatia 4000: O mural de comunicados da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeAvisosDaEsquina.gorjeta_mural_avisos()) # Fatia 4005: O mural de avisos da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeAvisosDaEsquinaLote4010.gorjeta_mural_avisos_4010()) # Fatia 4010: O mural de avisos da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeComunicadosDaEsquinaLote4015.gorjeta_mural_comunicados_4015()) # Fatia 4015: O mural de comunicados da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeNoticiasDaEsquinaLote4020.gorjeta_mural_noticias_4020()) # Fatia 4020: O mural de noticias da esquina exibia os recados da banca.
        Grana.adicionar(FaixaDeNoticiasDaEsquinaLote4025.gorjeta_faixa_noticias_4025()) # Fatia 4025: A faixa de noticias da esquina exibia os recados da banca.
        Grana.adicionar(FaixaDeNoticiasDaEsquinaLote4030.gorjeta_faixa_noticias_4030()) # Fatia 4030: A faixa de noticias da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeAvisosDaEsquinaLote4035.gorjeta_mural_avisos_4035()) # Fatia 4035: O mural de avisos da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeComunicadosDaEsquinaLote4040.gorjeta_mural_comunicados_4040()) # Fatia 4040: O mural de comunicados da esquina exibia os recados da banca.
        Grana.adicionar(FaixaDeComunicadosDaEsquinaLote4045.gorjeta_faixa_comunicados_4045()) # Fatia 4045: A faixa de comunicados da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeNoticiasDaEsquinaLote4050.gorjeta_mural_noticias_4050()) # Fatia 4050: O mural de noticias da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeNoticiasDaEsquinaLote4055.gorjeta_mural_noticias_4055()) # Fatia 4055: O mural de noticias da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeNoticiasDaEsquinaLote4060.gorjeta_mural_noticias_4060()) # Fatia 4060: O mural de noticias da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeNoticiasDaEsquinaLote4065.gorjeta_mural_noticias_4065()) # Fatia 4065: O mural de noticias da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeNoticiasDaEsquinaLote4070.gorjeta_mural_noticias_4070()) # Fatia 4070: O mural de noticias da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeNoticiasDaEsquinaLote4075.gorjeta_mural_noticias_4075()) # Fatia 4075: O mural de noticias da esquina exibia os recados da banca.
        Grana.adicionar(MuralDeNoticiasDaEsquinaLote4080.gorjeta_mural_de_noticias_da_esquina()) # Fatia 4080: O mural de noticias da esquina foi adicionado ao jogo.
        Grana.adicionar(FaixaDeNoticiasDaEsquinaLote4085.gorjeta_faixa_de_noticias_da_esquina()) # Fatia 4085: O faixa de noticias da esquina foi adicionado ao jogo.
        Grana.adicionar(MuralDeAvisosDaEsquinaLote4090.gorjeta_mural_de_avisos_da_esquina()) # Fatia 4090: O mural de avisos da esquina foi adicionado ao jogo.
        Grana.adicionar(FaixaDeAvisosDaEsquinaLote4095.gorjeta_faixa_de_avisos_da_esquina()) # Fatia 4095: O faixa de avisos da esquina foi adicionado ao jogo.
        Grana.adicionar(MuralDeComunicadosDaEsquinaLote4100.gorjeta_mural_de_comunicados_da_esquina()) # Fatia 4100: O mural de comunicados da esquina foi adicionado ao jogo.
        Grana.adicionar(FaixaDeComunicadosDaEsquinaLote4105.gorjeta_faixa_de_comunicados_da_esquina()) # Fatia 4105: O faixa de comunicados da esquina foi adicionado ao jogo.
        Grana.adicionar(MuralDeInformacoesDaEsquinaLote4110.gorjeta_mural_de_informacoes_da_esquina()) # Fatia 4110: O mural de informacoes da esquina foi adicionado ao jogo.
        Grana.adicionar(FaixaDeInformacoesDaEsquinaLote4115.gorjeta_faixa_de_informacoes_da_esquina()) # Fatia 4115: O faixa de informacoes da esquina foi adicionado ao jogo.
        Grana.adicionar(MuralDeRecadosDaEsquinaLote4120.gorjeta_mural_de_recados_da_esquina()) # Fatia 4120: O mural de recados da esquina foi adicionado ao jogo.
        Grana.adicionar(FaixaDeRecadosDaEsquinaLote4125.gorjeta_faixa_de_recados_da_esquina()) # Fatia 4125: O faixa de recados da esquina foi adicionado ao jogo.
        Grana.adicionar(MuralDeNoticiasDaEsquinaLote4130.gorjeta_mural_de_noticias_da_esquina_4130()) # Fatia 4130: O mural de noticias da esquina foi adicionado ao jogo.
        Grana.adicionar(FaixaDeNoticiasDaEsquinaLote4135.gorjeta_faixa_de_noticias_da_esquina_4135()) # Fatia 4135: O faixa de noticias da esquina foi adicionado ao jogo.
        Grana.adicionar(MuralDeAvisosDaEsquinaLote4140.gorjeta_mural_de_avisos_da_esquina_4140()) # Fatia 4140: O mural de avisos da esquina foi adicionado ao jogo.
        Grana.adicionar(FaixaDeAvisosDaEsquinaLote4145.gorjeta_faixa_de_avisos_da_esquina_4145()) # Fatia 4145: O faixa de avisos da esquina foi adicionado ao jogo.
        Grana.adicionar(MuralDeRecadosDaEsquinaLote4150.gorjeta_mural_de_recados_da_esquina()) # Fatia 4150: O mural de recados da esquina foi adicionado ao jogo.
        Grana.adicionar(FaixaDeInformesDaEsquinaLote4155.gorjeta_faixa_de_informes_da_esquina()) # Fatia 4155: O faixa de informes da esquina foi adicionado ao jogo.
        Grana.adicionar(MuralDeCartazesDaEsquinaLote4160.gorjeta_mural_de_cartazes_da_esquina()) # Fatia 4160: O mural de cartazes da esquina foi adicionado ao jogo.
        Grana.adicionar(FaixaDeAnunciosDaEsquinaLote4165.gorjeta_faixa_de_anuncios_da_esquina()) # Fatia 4165: O faixa de anuncios da esquina foi adicionado ao jogo.
        Grana.adicionar(MuralDeRecortesDaEsquinaLote4170.gorjeta_mural_de_recortes_da_esquina()) # Fatia 4170: O mural de recortes da esquina foi adicionado ao jogo.
        Grana.adicionar(FaixaDeOrientacoesDaEsquinaLote4175.gorjeta_faixa_de_orientacoes_da_esquina()) # Fatia 4175: O faixa de orientacoes da esquina foi adicionado ao jogo.
        Clientela.registrar(_cliente, false)
        CorrenteDaBoca.quebrou()
        _toast("Tremido na hora H. %s levou na duvida e pagou menos." % _cliente)
    var unidades := MochilaTermica.unidades_por_venda()
    if unidades > Grana.brisa:
        unidades = Grana.brisa
    Grana.brisa -= unidades
    Calor.adicionar(3.0 * CapuzDoSilencio.fator_discrecao() * Gangue.fator_calor() * Temporadas.fator_calor())
    if primeira_venda:
        await _toast_extra("A boca abriu. A partir de agora, quem ta na rua sabe quem produz.")
    if Clientela.aviso_de_calor():
        await _toast_extra("OS VIZINHO TA DE OLHO NO POSTE... (o Calor ta chegando)")
    _cliente = Clientela.proximo_cliente()
    _ocupado = false
    _atualizar_prompt()

func _toast(texto: String) -> void:
    _prompt.text = texto
    _prompt.visible = true
    _botao.visible = false
    await get_tree().create_timer(3.0).timeout
    if not _player_perto:
        _prompt.visible = false

func _toast_extra(texto: String) -> void:
    var aviso := Label.new()
    aviso.text = texto
    aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    aviso.add_theme_font_size_override("font_size", 26)
    aviso.set_anchors_preset(Control.PRESET_CENTER_TOP)
    aviso.offset_top = 90.0
    aviso.offset_bottom = 170.0
    aviso.offset_left = -400.0
    aviso.offset_right = 400.0
    _hud.add_child(aviso)
    await get_tree().create_timer(4.0).timeout
    if is_instance_valid(aviso):
        aviso.queue_free()
