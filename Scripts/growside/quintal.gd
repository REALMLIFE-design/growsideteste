extends Node3D
class_name QuintalDoTrailer

## O quintalzinho atras do trailer do Nino D Scott.
## Ciclo: ESCAVAR -> PLANTAR -> REGAR (x3) -> COLHER -> grana e brisa.
## Coloca esse node na cena perto do trailer e a brisa comeca a rodar.

enum Estado { PRECISA_CAVAR, PRONTO_PLANTAR, MUDA, CRESCENDO, COLHIVEL }

var estado: int = Estado.PRECISA_CAVAR
var regas := 0
var _player_perto := false
var _plant: MeshInstance3D
var _hud: CanvasLayer
var _prompt: Label
var _botao: Button
var _prologo_visto := false

func _ready() -> void:
    var canteiro := MeshInstance3D.new()
    var caixa := BoxMesh.new()
    caixa.size = Vector3(2.6, 0.3, 1.6)
    canteiro.mesh = caixa
    canteiro.position.y = 0.15
    add_child(canteiro)

    _plant = MeshInstance3D.new()
    var haste := CylinderMesh.new()
    haste.top_radius = 0.06
    haste.bottom_radius = 0.08
    haste.height = 1.0
    _plant.mesh = haste
    _plant.position.y = 0.8
    _plant.scale = Vector3.ONE * 0.001
    var verde := StandardMaterial3D.new()
    verde.albedo_color = Color(0.25, 0.55, 0.3)
    _plant.material_override = verde
    add_child(_plant)

    var area := Area3D.new()
    area.monitoring = true
    var forma := CollisionShape3D.new()
    var volume := BoxShape3D.new()
    volume.size = Vector3(4.0, 2.5, 3.0)
    forma.shape = volume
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
    _prompt.offset_top = -160.0
    _prompt.offset_bottom = -120.0
    _prompt.visible = false
    _hud.add_child(_prompt)
    _botao = Button.new()
    _botao.text = "FAZER"
    _botao.add_theme_font_size_override("font_size", 30)
    _botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    _botao.offset_top = -110.0
    _botao.offset_bottom = -40.0
    _botao.offset_left = -90.0
    _botao.offset_right = 90.0
    _botao.visible = false
    _botao.pressed.connect(_interagir)
    _hud.add_child(_botao)

func _entrou(body: Node3D) -> void:
    if body.is_in_group("Player"):
        _player_perto = true
        _prompt.visible = true
        _botao.visible = true

func _saiu(body: Node3D) -> void:
    if body.is_in_group("Player"):
        _player_perto = false
        _prompt.visible = false
        _botao.visible = false

func _frase_do_estado() -> String:
    match estado:
        Estado.PRECISA_CAVAR: return "ESCAVA A TERRA DA VO, CHEFE"
        Estado.PRONTO_PLANTAR: return "PLANTA A MUDA NO BURACO"
        Estado.MUDA: return "REGA AS MENINA (%d/%d)" % [regas, TorneiraDoQuintal.regas_necessarias()]
        Estado.CRESCENDO: return "TA CRESCENDO... ESPERA UM POUCO"
        Estado.COLHIVEL: return "TA NA HORA DA COLHEITA!"
    return ""

func _atualizar_prompt() -> void:
    _prompt.text = _frase_do_estado()
    _botao.text = "FAZER" if estado != Estado.CRESCENDO else "..."
    _botao.disabled = estado == Estado.CRESCENDO

func _interagir() -> void:
    if not _player_perto or estado == Estado.CRESCENDO:
        return
    if not _prologo_visto:
        await _prologo()
        _prologo_visto = true
    var tipo := "escavar"
    match estado:
        Estado.PRECISA_CAVAR: tipo = "escavar"
        Estado.PRONTO_PLANTAR: tipo = "plantar"
        Estado.MUDA: tipo = "regar"
        Estado.COLHIVEL: tipo = "colher"
    var ok: bool = await MinigamePlantio.novo(self).iniciar(tipo)
    if not ok:
        _prompt.text = "sem pressa, chefe... tenta de novo"
        return
    match estado:
        Estado.PRECISA_CAVAR:
            estado = Estado.PRONTO_PLANTAR
            Grana.brisa += BrisaDaEscava.brisa_escava()
        Estado.PRONTO_PLANTAR:
            estado = Estado.MUDA
            regas = 0
            _plant.scale = Vector3.ONE * 0.3
            Grana.brisa += VentarolaDoQuintal.brisa_rega() # Fatia 320: a ventarola de palha traz brisa a cada rega
            Grana.brisa += CercaDeBambu.brisa_cerca() # Fatia 343: a cerca de bambu rende a brisa da segurança no plantio
            Grana.brisa += TonelDaChuva.brisa_plantio() # Fatia 373: o tonel de chuva transborda brisa a cada plantio
        Estado.MUDA:
            regas += 1
            _plant.scale = Vector3.ONE * (0.3 + 0.25 * regas)
            # Fatia 137 (Torneira do Quintal): com a torneira, 2 regas crescem a muda.
            if regas >= TorneiraDoQuintal.regas_necessarias():
                estado = Estado.COLHIVEL
        Estado.COLHIVEL:
            # Fatia 103 (Lampião do Quintal): a luz de sódio rende +R$30 na colheita.
            Grana.adicionar(80 + Moradias.bonus_colheita() + LampiaoDoQuintal.bonus_luz())
            # Fatia 297 (Balaio da Colheita): a colheita inteira cabe no balaio e vale +R$25 a mais.
            Grana.adicionar(BalaioDaColheita.bonus_colheita())
            Grana.adicionar(CarrinhoDeMao.gorjeta_vizinhanca())
            Grana.adicionar(VasoOrnamental.enfeite_colheita()) # Fatia 337: o vaso ornamentado rende o troco do enfeite
            Grana.adicionar(CaixoteDaColheita.venda_extra()) # Fatia 358: o caixote embala a colheita e rende o troco da venda extra
            Grana.adicionar(BuqueDaColheita.buque_vendido()) # Fatia 385: o buque amarrado com cipó rende a gorjeta da porta do trailer
            Grana.adicionar(EstacaDoTomate.gorjeta_estaca()) # Fatia 403: a estaca de bambu rende a gorjeta do pé bem amparado
            Grana.adicionar(JardineiraDaVovó.gorjeta_jardineira()) # Fatia 429: a jardineira de barro rende a gorjeta do matinho bem acomodado
            Grana.adicionar(LuvaDePlanta.gorjeta_luva()) # Fatia 450: a luva de látex rende a gorjeta da colheita inteira
            Grana.adicionar(RegadorDeCobre.gorjeta_cobre()) # Fatia 480: o regador de cobre rende a gorjeta do ribeirinho contente
            Grana.adicionar(CerdinhaDoCanteiro.gorjeta_cerdinha()) # Fatia 514: a cerdinha rende a gorjeta do matinho que ninguém pisou
            Grana.adicionar(EspantalhoDoQuintal.gorjeta_espantalho()) # Fatia 564: o espantalho rende a gorjeta do passarinho que respeita a horta
            Grana.adicionar(CercaDoQuintal.gorjeta_cerca()) # Fatia 580: a cerca rende o cuidado da horta cercada
            Grana.adicionar(TanqueDoQuintal.gorjeta_tanque()) # Fatia 593: o tanque rende a rega garantida no dia de sol
            Grana.adicionar(EstufaDoQuintal.gorjeta_estufa()) # Fatia 606: a estufa rende a colheita que chega antes do tempo
            Grana.adicionar(BancadaDoQuintal.gorjeta_bancada()) # Fatia 619: a bancada rende o jeitinho que a mao faz
            Grana.adicionar(VaralDoQuintal.gorjeta_varal()) # Fatia 632: o varal rende o cheiro que fica na roupa
            Grana.adicionar(MangueiraDoQuintal.gorjeta_mangueira()) # Fatia 645: a mangueira rende a agua que vencia o calor
            Grana.adicionar(CisternaDoQuintal.gorjeta_cisterna()) # Fatia 658: a cisterna rende a reserva que salvava a seca
            Grana.adicionar(RedinhaDoQuintal.gorjeta_redinha()) # Fatia 671: a redinha rende o peixe que virou almoco de domingo
            Grana.adicionar(BalcaoDoQuintal.gorjeta_balcao()) # Fatia 684: o balcao rende o cafe que nunca saiu da conta
            Grana.adicionar(EnxadaDoQuintal.gorjeta_enxada()) # Fatia 697: a enxada rende o cavo que abriu a horta
            Grana.adicionar(CovoDoQuintal.gorjeta_covo()) # Fatia 710: o covo rende o caranguejo que entrava sem pedir licenca
            Grana.adicionar(BorrifadorDoQuintal.gorjeta_borrifador()) # Fatia 723: o borrifador rende a planta que acordava regada
            Grana.adicionar(GalinheiroDoQuintal.gorjeta_galinheiro()) # Fatia 736: o galinheiro rende o ovo que chegava antes do café
            Grana.adicionar(GirassolDoQuintal.gorjeta_girassol()) # Fatia 749: o girassol rende a flor que virava pro sol
            Grana.adicionar(PeDeCabraDoQuintal.gorjeta_pedecabra()) # Fatia 762: o pe de cabra rende o espaco que abriu pra horta
            Grana.adicionar(SarrafoDoQuintal.gorjeta_sarrafo()) # Fatia 775: o sarrafo rende a cerca que protegeu a mudinha do vento
            Grana.adicionar(AdubinhoDoQuintal.gorjeta_adubinho()) # Fatia 788: o adubinho rende a horta que rendeu o dobro na temporada
            Grana.adicionar(CipoDoQuintal.gorjeta_cipo()) # Fatia 801: o cipo rende a sombra de graca no sarrafo
            Grana.adicionar(GambiarraDoQuintal.gorjeta_gambiarra()) # Fatia 815: a gambiarra rende o fio que segurava o quintal em pe
            Grana.adicionar(JalapaoDoQuintal.gorjeta_jalapao()) # Fatia 828: o jalapão rende a flor que nascia sozinha no canto do muro
            Grana.adicionar(BananeiraDoQuintal.gorjeta_bananeira()) # Fatia 841: a bananeira rende o cacho que repartia a vizinhança
            Grana.adicionar(JacaDoQuintal.gorjeta_jaca()) # Fatia 854: a jaca rende o fruto que caiu na laje e virou sobremesa da rua
            Grana.adicionar(LimoeiroDoQuintal.gorjeta_limoeiro()) # Fatia 867: o limoeiro rende o limao que virava limonada no calor do quintal
            Grana.adicionar(CajuinhaDoQuintal.gorjeta_cajuinha()) # Fatia 880: a cajuinha rende o fruto doce que ninguem colhia antes de cair
            Grana.adicionar(SururuDoQuintal.gorjeta_sururu()) # Fatia 893: o sururu rende o marisco que a terra do quintal guardava
            Grana.adicionar(JangadaDoQuintal.gorjeta_jangada()) # Fatia 906: a jangada rende o passeio que a maré solta no quintal
            Grana.adicionar(PeDeMangaDoQuintal.gorjeta_pe_de_manga()) # Fatia 919: a jangada rende o passeio que a maré solta no quintal
            Grana.adicionar(MacieiraDoQuintal.gorjeta_macieira()) # Fatia 932: a macieira rende a fruta que o quintal dava de graca toda virada de mes
            Grana.adicionar(ViveiroDoQuintal.gorjeta_viveiro()) # Fatia 945: o viveiro rende a estufa de ripas que criou muda por muda ate virar pomar
            Grana.adicionar(ValenteDoQuintal.gorjeta_valente()) # Fatia 958: o valente rende a coragem que embolsava o vaso sem derramar uma gota
            Grana.adicionar(RezendeDoQuintal.gorjeta_rezende()) # Fatia 971: o rezende rendia a prata lavada que brilhava no quintal antes da feira abrir
            Grana.adicionar(CuringaDoQuintal.gorjeta_curinga()) # Fatia 997: o curinga virava a carta da feira e cada rodada rendia prata
            Grana.adicionar(TaquaraDoQuintal.gorjeta_taquara()) # Fatia 1010: a taquara era a cerca viva que protegia a horta do quintal de todo olho alheio
            Grana.adicionar(MamoeiroDoQuintal.gorjeta_mamoeiro()) # Fatia 1023: o mamoeiro do quintal dava fruta doce pra visita provar e cada mamao colhido rendia prata
            Grana.adicionar(PessegueiroDoQuintal.gorjeta_pessegueiro()) # Fatia 1036: o pessegueiro do quintal dava a fruta macia que a visita levava de lembranca e cada cesta rendia prata
            Grana.adicionar(LaranjeiraDoQuintal.gorjeta_laranjeira()) # Fatia 1049: a laranjeira do quintal dava a fruta que cura resfriado e a visita de inverno nunca voltava de mao vazia e cada sacola rendia prata
            Grana.adicionar(JabuticabeiraDoQuintal.gorjeta_jabuticaba()) # Fatia 1062: a jabuticabeira do quintal carregava o cacho preto direto no tronco e a crianca subia colhendo de boca cheia e cada bocado rendia prata
            Grana.adicionar(GoiabeiraDoQuintal.gorjeta_goiabeira()) # Fatia 1074: a goiabeira do quintal dava a fruta doce que a vizinha trocava por doce de leite e a bala de goiaba secava na janela e cada saquinho rendia prata
            Grana.adicionar(JamboDoQuintal.gorjeta_jambo()) # Fatia 1086: o jambeiro do quintal florava vermelho e caia petala no varal da vizinha que juntava num pote e vendia pra coroa fazer cha e cada pote rendia prata
            Grana.adicionar(CajueiroDoQuintal.gorjeta_cajueiro()) # Fatia 1099: o cajueiro do quintal dava o caju amarelo que a moenda virava suco gelado e o copo vendido na porta da cerca saciava o calor e cada copo rendia prata
            Grana.adicionar(AbacaxiDoQuintal.gorjeta_abacaxi()) # Fatia 1112: a coroa do abacaxi do quintal plantada na cova rasa virava fruta coroada no ano seguinte e o abacaxi doce trocado por gelo na casa de frios rendia prata
            Grana.adicionar(MaracujazeiroDoQuintal.gorjeta_maracujazeiro()) # Fatia 1125: o maracujazeiro do quintal trepava na cerca de arame e o fruto caia maduro no mato e a polpa batida com gelo vendia no copo da janela e cada copo rendia prata
            Grana.adicionar(JaboticabeiraDoQuintal.gorjeta_jaboticabeira()) # Fatia 1135: a jaboticabeira do quintal carregava o fruto preto grudado no tronco e a molecada subia na escada de mao pra colher e o balde vendido na porta rendia prata
            Grana.adicionar(PinheiraDoQuintal.gorjeta_pinheira()) # Fatia 1145: a pinheira do quintal abria a flor branca de espinho macio e o fruto doce caia na lona estendida e a cuia vendida na porta rendia prata
            Grana.adicionar(CajuzeiroDoQuintal.gorjeta_cajuzeiro()) # Fatia 1158: o cajuzeiro do quintal dava o caju maduro de gamela cheia e o suco peneirado na hora vendia gelado na porta e cada gamela rendia prata
            Grana.adicionar(FigueiraDoQuintal.gorjeta_figueira()) # Fatia 1171: a figueira do quintal abria a copa de sombra no canto do muro e o figo maduro colhido de manha ia pro doce da panela e a latinha vendida na banca rendia prata
            Grana.adicionar(PimentaRosaDoQuintal.gorjeta_quintal()) # Fatia 1182: a pimenta rosa do quintal pendurava os cachos rosados no pe junto ao muro e a colheita seca ao sol no pano da janela ia pro vidro vendido na banca e cada cacho rendia prata
            Grana.adicionar(OuriqueDoQuintal.gorjeta_quintal()) # Fatia 1195: o ourique de palha trançada do quintal empilhado no canto do muro guardava o algodao colhido da manha e a fardo vendida no peso no final da tarde rendia prata a cada balanco da balanca
            Grana.adicionar(PalmatoriaDoQuintal.gorjeta_quintal()) # Fatia 1208: a palmatoria de madeira lisa encostada na parede da varanda do quintal servia de apoio pra quem esticava a perna depois da colheita e a conversa demorada na sombra puxava outro trabalho e cada palmatoria rendia prata
            Grana.adicionar(PanoDePratoDoQuintal.gorjeta_quintal()) # Fatia 1221: o pano de prato bordado no varal do quintal secava junto com a roupa de cama e a visita que chegava e via o bordado da flor puxava assunto sobre costura e pedia encomenda e cada pano rendia prata
            Grana.adicionar(CampoDeTrigoDaVila.gorjeta_campo()) # Fatia 1229: o campo de trigo atras da vila dourava no fim de tarde e a visita parava pra olhar e ficava mais tempo e a prata rendia
            Grana.adicionar(VentoNaPlantation.gorjeta_plantacao()) # Fatia 1230: o vento que passava na plantation fazia o trigo dancar em ondas e a visita parava pra ver as ondas verdes correndo o campo ate a cerca e cada onda rendia prata
            Grana.adicionar(DouradoDaVila.gorjeta_sol()) # Fatia 1231: o por do sol da vila pintava o ceu de dourado e a visita que chegava nessa hora ficava mais tempo na esquina e a prata rendia
            Grana.adicionar(PosFxTela.gorjeta_post()) # Fatia 1232: o brilho da vila a noite deixava a rua com cara de cinema e a visita ficava mais tempo e a prata rendia
            Grana.adicionar(ManilhaDoQuintal.gorjeta_manilha()) # Fatia 984: a manilha do quintal guardava a chave do portao e virava prata quando o quintal recebia visita
            Grana.adicionar(CercaDeMadeiraDoQuintal.gorjeta_cerca()) # Fatia 1233: a cerca de madeira clara em volta do quintal emendava com os campos de trigo da vila e a visita chegava e tirava foto da cerca com o dourado atras e cada visita rendia prata
            Grana.adicionar(RedeDeDescansoDoQuintal.gorjeta_rede()) # Fatia 1238: a rede de descanso no varal do quintal balancava no vento do campo e a visita deitava cinco minutos e nao queria mais levantar e cada visita rendia prata
            Grana.adicionar(VaralDeRoupaDoQuintal.gorjeta_varal()) # Fatia 1243: o varal de roupa no quintal estendia camiseta lavada no sol do campo e a visita chegava com cheiro de roupa limpa e ficava mais tempo e cada visita rendia prata
            Grana.adicionar(HortaDaVovoDoQuintal.gorjeta_horta()) # Fatia 1248: a horta da vovo no quintal dava tempero pro cheiro da vila e a visita provava o cha de hortalica e queria a receita e cada visita rendia prata
            Grana.adicionar(PiaDoQuintal.gorjeta_pia()) # Fatia 1261: a pia de cimento no quintal lavava a louça da vila sob a mangueira e a visita que ajudava a lavar virava da família e cada visita rendia prata e cada visita rendia prata
            Grana.adicionar(MesaDoQuintal.gorjeta_mesa()) # Fatia 1266: a mesa de madeira grossa debaixo da árvore do quintal recebia o café da tarde da vila e a visita que sentava nela não queria saber de ir embora e cada visita rendia prata e cada visita rendia prata
            Grana.adicionar(VassouraDoQuintal.gorjeta_vassoura()) # Fatia 1271: a vassoura de galho encostada no portão do quintal varria a calçada todo dia e a visita chegava com a entrada limpa e já entrava bem humorada e cada visita rendia prata
            Grana.adicionar(PortaoNovoDoQuintal.gorjeta_portao()) # Fatia 1276: o portão novo de ferro pintado de azul do quintal não rangia mais e a visita entrava sem anunciar e sem susto e cada visita rendia prata
            Grana.adicionar(ComedouroDoQuintal.gorjeta_comedouro()) # Fatia 1281: o comedouro de barro no quintal alimentava o cachorro da vila e a visita chegava e era recebida com rabo abanando e sorriso e cada visita rendia prata
            Grana.adicionar(CadeiraDeBalancoDoQuintal.gorjeta_balanco()) # Fatia 1286: a cadeira de balanço na varanda do quintal balançava devagar no vento da tarde e a visita que sentava nela cochilava feliz e cada visita rendia prata
            Grana.adicionar(RegadorDoQuintal.gorjeta_regador()) # Fatia 1291: o regador de latinha furada no quintal molhava as mudas na hora certa e a visita que chegava regava uma planta e se sentia dona de um canto e cada visita rendia prata
            Grana.adicionar(BancoDeTroncoDoQuintal.gorjeta_banco()) # Fatia 1296: o banco de tronco de aroeira em volta da árvore do quintal sentava a roda da tarde inteira e ninguém ficava de pé e cada visita rendia prata
            Grana.adicionar(CaminhoDePedraDoQuintal.gorjeta_caminho()) # Fatia 1301: o caminho de pedras do portao ate a porta do quintal nao virava lama na chuva e a visita chegava com o sapato limpo e o bom humor junto e cada visita rendia prata
            Grana.adicionar(LampiaoDeQueroseneDoQuintal.gorjeta_lampiao()) # Fatia 1306: o lampião de querosene no poste do quintal acendia ao anoitecer e a visita que chegava tarde achava a porta acesa e o café pronto e cada visita rendia prata
            Grana.adicionar(PedraDaSorteDoQuintal.gorjeta_pedra()) # Fatia 1311: a pedra redonda na entrada do quintal era a sorte da casa e a visita que pisava nela ao entrar entrava rindo e apostava a colheita do dia e cada visita rendia prata
            Grana.adicionar(PortaFerramentaDoQuintal.gorjeta_ferramenta()) # Fatia 1316: o porta-ferramenta de pregos na parede do quintal tinha cada ferramenta no seu lugar e a visita que pedia emprestado devolvia no lugar certo e virava de confiança e cada visita rendia prata
            Grana.adicionar(TanqueDeLavarDoQuintal.gorjeta_tanque()) # Fatia 1321: o tanque de cimento no canto do quintal lavava a roupa da semana com sabão de barra e a visita que chegava com a camisa suja saia emprestando uma limpa e cada visita rendia prata
            Grana.adicionar(ChiqueiroDoQuintal.gorjeta_chiqueiro()) # Fatia 1331: o chiqueiro de madeira no fundo do quintal criava o porquinho da festa junina e a visita que ajudava a dar trato ganhava a linguiça da primeira e cada visita rendia prata
            Grana.adicionar(EspantalhoDaHortaDoQuintal.gorjeta_espantalhohorta()) # Fatia 1341: o espantalho de camisa velha no meio da horta do quintal assustava o passarinho e a visita que conversava com ele virava piada da casa na hora do café e cada visita rendia prata
            Grana.adicionar(CaramanchaoDoQuintal.gorjeta_caramanhao()) # Fatia 1351: o caramanchão de ripa coberto de trepadeira no quintal era a sombra do almoço de domingo e a visita que sentava embaixo dele não queria mais ir embora e cada visita rendia prata
            Grana.adicionar(JardineiraDoQuintal.gorjeta_jardineira()) # Fatia 1361: a jardineira de barro na janela do quintal criava a flor da sogra com orgulho e a visita que elogiava a flor levava um galhinho pra mudar de vida e cada visita rendia prata
            Grana.adicionar(BancoDeCipóDoQuintal.gorjeta_bancocipo()) # Fatia 1371: o banco de cipó trançado na sombra do quintal era o trono do avô e a visita que sentava nele ouvia a história da fundação da vila do começo e cada visita rendia prata
            Grana.adicionar(GaiolaDoSabiaDoQuintal.gorjeta_gaiola()) # Fatia 1376: a gaiola de taquara no alpendre do quintal guardava o sabiá que cantava a manhã e a visita que acordava com o canto já levantava com o dia emprestado e cada visita rendia prata
            Grana.adicionar(MoinhoDeVentoSolarDoQuintal.gorjeta_moinho()) # Fatia 1381: o moinho de vento de garrafa no meio da horta do quintal espantava o pombo e regava a alface com a mangueira e a visita que via ele girar achava a vila o lugar mais esperto do mundo e cada visita rendia prata
            Grana.adicionar(ChuveirinhoDaHortaDoQuintal.gorjeta_chuveirinho()) # Fatia 1386: o chuveirinho de lata furada regava a horta do quintal com chuva de mão e a visita que ajudava a regar colhia o tempero do almoço na hora e cada visita rendia prata
            Grana.adicionar(SuporteDeMangueiraDoQuintal.gorjeta_mangueira()) # Fatia 1391: o suporte de pneu velho enrolava a mangueira do quintal sem nó e a visita que ajudava a regar nunca mais enrolou mangueira errada na vida e cada visita rendia prata
            Grana.adicionar(CanteiroDeFloresDoQuintal.gorjeta_canteiroflor()) # Fatia 1396: o canteiro de flores na entrada do quintal coloria a chegada da visita e quem chegava na flor da manhã entrava com a alma lavada e cada visita rendia prata
            Grana.adicionar(VaralDeErvasDoQuintal.gorjeta_varalervas()) # Fatia 1401: o varal de ervas no sol do quintal secava o boldo e o hortelã do chá e a visita que colhia as ervas secas levava o chá da noite de presente e cada visita rendia prata
            Grana.adicionar(ChaleiraDeFumacaDoQuintal.gorjeta_chaleira()) # Fatia 1406: a chaleira de fumaça no fogão a lenha do quintal cantava a hora do café e a visita que ouvia o assobio da chaleira já puxava a cadeira pra mesa e cada visita rendia prata
            Grana.adicionar(CordãoDeVaralDoQuintal.gorjeta_cordao()) # Fatia 1411: o cordão de varal esticado entre o morro do quintal virava bandeira da festa junina e a visita que chegava debaixo das bandeirinhas já entrava na quadrilha e cada visita rendia prata
            Grana.adicionar(FogãoALenhaDoQuintal.gorjeta_fogaolenha()) # Fatia 1416: o fogão a lenha no canto do quintal assava o pão da manhã de domingo e a visita que sentava no banquinho do lado do fogo nunca mais queria o inverno da cidade e cada visita rendia prata
            Grana.adicionar(RodaDePneuDoQuintal.gorjeta_rodapneu()) # Fatia 1421: a meia roda de pneu enterrada no quintal virava o vaso do tempero da casa e a visita que colhia a cebolinha no pneu elogiava a esperteza do avô e cada visita rendia prata
            Grana.adicionar(VaralDePanoDePratoDoQuintal.gorjeta_varalprato()) # Fatia 1426: o varal de pano de prato atrás da cozinha do quintal balançava o xadrez vermelho ao vento e a visita que jantava na mesa via o pano secando e se sentia em casa de vó e cada visita rendia prata
            Grana.adicionar(CasaDePassarinhoDoQuintal.gorjeta_casapassaro()) # Fatia 1431: a casa de passarinho no galho do quintal era de quem quisesse morar e a visita que via o sabiá entrando e saindo ficava olhando esquecendo da hora e cada visita rendia prata
            Grana.adicionar(TanqueDeRoupaDoQuintal.gorjeta_tanqueroupa()) # Fatia 1436: o tanque de cimento no quintal era a lavanderia da casa e a visita que ouvia o atrito da tabua sabia que a semana tava em dia e cada visita rendia prata
            Grana.adicionar(PoleiroDoQuintal.gorjeta_poleiro()) # Fatia 1441: o poleiro no canto do galinheiro do quintal era a cama das galinhas e a visita que via as galinhas subindo na fila do poleiro ficava olhando esquecendo da hora e cada visita rendia prata
            Grana.adicionar(CanteiroDeFlorDoQuintal.gorjeta_canteiroflor()) # Fatia 1446: o canteiro de flor na beira do quintal florava o ano todo e a visita que sentava no canteiro levava uma flor espetada no cabelo pra casa e cada visita rendia prata
            Grana.adicionar(HortaDoQuintal.gorjeta_horta()) # Fatia 1451: a horta no canteiro do quintal dava o tempero da semana e a visita que almoçava comia o cheiro-verde colhido na hora com a faca da cozinha e cada visita rendia prata
            Grana.adicionar(ChuchueiraDoQuintal.gorjeta_chuchueira()) # Fatia 1456: a chuchueira no varal do quintal dava o chuchu da semana e a visita que olhava a trepadeira cheia de chuchu pedia a sopa da dona da casa e cada visita rendia prata
            Grana.adicionar(FogueiraDoQuintal.gorjeta_fogueira()) # Fatia 1461: a fogueira de sábado no quintal juntava a molecada e a visita que esquentava a mão na fogueira ouvia a história do cabra da onça outra vez e cada visita rendia prata
            Grana.adicionar(CapoeiraDoQuintal.gorjeta_capoeira()) # Fatia 1466: a capoeira de ripa no quintal protegia a plantinha nova e a visita que curiava a capoeira ouvia o dono explicar o jeito certo de plantar e cada visita rendia prata
            Grana.adicionar(TerreiroDoQuintal.gorjeta_terreiro()) # Fatia 1471: o terreiro batido no quintal secava o arroz da roça e a visita que andava no terreiro pisava o chão liso e lembrava da colheita do avô e cada visita rendia prata
            Grana.adicionar(PomarDoQuintal.gorjeta_pomar()) # Fatia 1476: o pomar no fundo do quintal dava manga, jambo e caju e a visita que passeava no pomar saía com o camisa cheiro de fruta e sacola cheia e cada visita rendia prata
            Grana.adicionar(ChiqueirinhoDoQuintal.gorjeta_chiqueirinho()) # Fatia 1481: o chiqueirinho no canto do quintal era a casa do porquinho da criação e a visita que dava o resto do prato no chiqueirinho ouvia o porco esfregando no cercado e cada visita rendia prata
            Grana.adicionar(CurralDoQuintal.gorjeta_curral()) # Fatia 1486: o curral de estaca no fundo do quintal guardava a cabrita da casa e a visita que dava folha pro curral ouvia a cabrita berrando de contentamento e cada visita rendia prata
            Grana.adicionar(PéDeLaranjaDoQuintal.gorjeta_pedelaranja()) # Fatia 1491: o pé de laranja no meio do quintal dava a laranja do suco da manhã e a visita que colhia a laranja no pé levava o saco cheio pra casa da mãe e cada visita rendia prata
            Grana.adicionar(ChurrasqueiraDoQuintal.gorjeta_churrasqueira()) # Fatia 1496: a churrasqueira de tijolo no quintal sediava o churrasco de domingo e a visita que chegava com o carvão virava sócio do espeto e da conversa e cada visita rendia prata
            Grana.adicionar(CanteiroDeGirassolDoQuintal.gorjeta_canteirogiras()) # Fatia 1501: o canteiro de girassol no quintal virava pro lado do sol e a visita que olhava o girassol na hora do almoço saía com a foto do girassol no celular e cada visita rendia prata
            Grana.adicionar(CanteiroDeBabosaDoQuintal.gorjeta_canteirobabosa()) # Fatia 1506: o canteiro de babosa no quintal era o farmácia da casa e a visita que queimava o braço no sol levava o gel da babosa de graça e cada visita rendia prata
            Grana.adicionar(GalinheiroNovoDoQuintal.gorjeta_galinheironovo()) # Fatia 1511: o galinheiro novo de tela no quintal guardava as pintainha da temporada e a visita que via a pintainha piando entrava na criação pagando a parte e cada visita rendia prata
            Grana.adicionar(CanteiroDeOrquídeaDoQuintal.gorjeta_canteiroorqui()) # Fatia 1516: o canteiro de orquídea no sombra do quintal florescia de ano em ano e a visita que via a orquídea abrindo marcava pra voltar na floração e cada visita rendia prata
            Grana.adicionar(ColmeiaDoQuintal.gorjeta_colmeia()) # Fatia 1521: a colmeia de caixa no canto do quintal doava o mel das flores da vizinhança e a visita que provava o mel pedia o pote pra levar e cada visita rendia prata
            Grana.adicionar(BalaioDoQuintal.gorjeta_balaio()) # Fatia 1526: o balaio de palha do quintal guardava a colheita da roça e a visita que via o balaio cheio levava a receita da vovó e cada visita rendia prata
            Grana.adicionar(MarmeleiroDoQuintal.gorjeta_marmeleiro()) # Fatia 1531: o marmeleiro do quintal dava a fruta da goiabada cascão e a visita que colhia o marmelo levava o pote da geleia da vó e cada visita rendia prata
            Grana.adicionar(HortaDeTemperoDoQuintal.gorjeta_hortatempero()) # Fatia 1536: a horta de tempero do quintal cedia o coentro da moqueca e a visita que pedia o tempero saía com o maço amarrado de palha e cada visita rendia prata
            Grana.adicionar(BebedouroDePássaroDoQuintal.gorjeta_bebedouropassaro()) # Fatia 1541: o bebedouro de pássaro do quintal recebia o sabiá da manhã e a visita que ouvia o banho do pássaro começava o dia sorrindo e cada visita rendia prata
            Grana.adicionar(PéDePimentaDoQuintal.gorjeta_pimenta()) # Fatia 1546: o pé de pimenta do quintal temperava a pimenta da garrafinha da casa e a visita que provava a pimenta levava o molho pra casa e cada visita rendia prata
            Grana.adicionar(ViveiroDeMudasDoQuintal.gorjeta_viveiro()) # Fatia 1551: o viveiro de mudas do quintal criava a muda pra horta do vizinho e a visita que levava a muda voltava com a cesta da colheita e cada visita rendia prata
            Grana.adicionar(TanqueDePeixeDoQuintal.gorjeta_peixe()) # Fatia 1556: o tanque de peixe do quintal criava a tilápia da fritura de domingo e a visita que pescava o peixe levava o almoço da semana e cada visita rendia prata
            Grana.adicionar(BancadaDeVasosDoQuintal.gorjeta_vasos()) # Fatia 1561: a bancada de vasos do quintal arrumava os vasos das mudas do ano e a visita que levava o vaso da muda voltava com a flor nascida e cada visita rendia prata
            Grana.adicionar(CasinhaDeCachorroDoQuintal.gorjeta_cachorro()) # Fatia 1566: a casinha de cachorro do quintal abrigava o cão da porteira e a visita que fazia carinho no cão entrava no quintal sem medo e cada visita rendia prata
            Grana.adicionar(PéDeInhameDoQuintal.gorjeta_inhame()) # Fatia 1571: o pé de inhame do quintal dava o inhame do caldo de quarta-feira e a visita que colhia o inhame levava a receita do caldo da vó e cada visita rendia prata
            Grana.adicionar(GangorraDoQuintal.gorjeta_gangorra()) # Fatia 1576: a gangorra de tábuas do quintal equilibrava a brincadeira da molecada e a visita que subia na gangorra voltava com a risada da tarde e cada visita rendia prata
            Grana.adicionar(BalançoDePneuDoQuintal.gorjeta_pneu()) # Fatia 1581: o balanço de pneu do quintal pendurava a diversão da molecada no galho da árvore e a visita que empurrava o balanço ficava pra ver a risada e cada visita rendia prata
            Grana.adicionar(PupunheiraDoQuintal.gorjeta_pupunha()) # Fatia 1586: a pupunheira do quintal dava o cacho do cozido de segunda e a visita que descascava a pupunha levava o panelão pro almoço da rua e cada visita rendia prata
            Grana.adicionar(PéDeGraviolaDoQuintal.gorjeta_graviola()) # Fatia 1591: o pé de graviola do quintal pendurava o fruto pesado da sombra e a visita que colhia a graviola levava o suco da tarde gelado e cada visita rendia prata
            Grana.adicionar(PisoDeTijoloDoQuintal.gorjeta_tijolo()) # Fatia 1596: o piso de tijolo do quintal secava a roupa do varal no chão quente e a visita que andava descalço no tijolo sentia o calor da casa e cada visita rendia prata
            Grana.adicionar(CanteiroDeTemperoDoQuintal.gorjeta_canteiro()) # Fatia 1601: o canteiro de tempero do quintal cheirava a cebolinha do cozido da tarde e a visita que apanhava o tempero levava o cheiro pro almoço e cada visita rendia prata
            Grana.adicionar(VarandaDoQuintal.gorjeta_varanda()) # Fatia 1606: a varanda do quintal recebia a cadeira da conversa do fim de tarde e a visita que sentava na varanda via o bairro inteiro passar e cada visita rendia prata
            Grana.adicionar(CordaDeRoupaDoQuintal.gorjeta_corda()) # Fatia 1611: a corda de roupa do quintal estendia a camisa do domingo entre os postes e a visita que via a roupa na corda sabia que a casa estava viva e cada visita rendia prata
            Grana.adicionar(BalançoDoQuintal.gorjeta_balanco()) # Fatia 1616: o balanço do quintal embalava a criançada da tarde no galho da mangueira e a visita que empurrava o balanço lembrava da própria infância e cada visita rendia prata
            Grana.adicionar(FornoDeBarroDoQuintal.gorjeta_fornobarro()) # Fatia 1621: o forno de barro do quintal assava o pão da manhã no fogo da lenha e a visita que acordava com o cheiro do forno ficava pro café da casa e cada visita rendia prata
            Grana.adicionar(PoçoDoQuintal.gorjeta_poco()) # Fatia 1626: o poço do quintal dava a água gelada da rolda da tarde e a visita que puxava a corda do poço tomava o copo da água mais doce da rua e cada visita rendia prata
            Grana.adicionar(BicaDoQuintal.gorjeta_bica()) # Fatia 1631: a bica do quintal cantava a água da torneira na lata do cimento e a visita que lavava a mão na bica refrescava o dia quente da lavagem e cada visita rendia prata
            Grana.adicionar(EscorregadorDoQuintal.gorjeta_escorregador()) # Fatia 1636: o escorregador do quintal reunia a gargalhada da criançada no sábado e a visita que empurrava o escorregador ficava pro lanche da tarde e cada visita rendia prata
            Grana.adicionar(CapimDoQuintal.gorjeta_capim()) # Fatia 1641: o capim do quintal cobria o chão da beira do muro de verde e a visita que pisava o capim sentia o cheiro do campo no meio da rua e cada visita rendia prata
            Grana.adicionar(CerquinhaDoQuintal.gorjeta_cerquinha()) # Fatia 1646: a cerquinha do quintal cercava o canteiro da horta do fundo e a visita que olhava por cima da cerquinha pedia a mudinha da horta e cada visita rendia prata
            Grana.adicionar(PéDeJacaDoQuintal.gorjeta_jaca()) # Fatia 1651: o pé de jaca do quintal derrubava o fruto gigante da sombra do muro e a visita que ouvia a jaca cair corria pro doce da sobremesa e cada visita rendia prata
            Grana.adicionar(LampiãoDoQuintal.gorjeta_lampiao()) # Fatia 1656: o lampião do quintal iluminava a mesa da janta no fundo do terreno e a visita que sentava no brilho do lampião ficava até o querosente acabar e cada visita rendia prata
            Grana.adicionar(PenaDoQuintal.gorjeta_pena()) # Fatia 1661: a pena do quintal voava do galinheiro pro tapete da varanda e a visita que achava a pena do quintal guardava o amuleto da sorte da casa e cada visita rendia prata
            Grana.adicionar(CanaletaDoQuintal.gorjeta_canaleta()) # Fatia 1666: a canaleta do quintal colhia a água da chuva do telhado pro balde da horta e a visita que via a canleta pingando sabia que a casa aproveitava tudo e cada visita rendia prata
            Grana.adicionar(CachimboDoQuintal.gorjeta_cachimbo()) # Fatia 1671: o cachimbo do quintal descansava na mesinha da varanda depois do jantar e a visita que trazia o cachimbo do quintal ficava na prosa até tarde e cada visita rendia prata
            Grana.adicionar(PaleteDoQuintal.gorjeta_palete()) # Fatia 1676: o palete do quintal virava banco da horta no fim de tarde e a visita que sentava no palete do quintal levava a semente da troca e cada visita rendia prata
            Grana.adicionar(JabuticabaDoQuintal.gorjeta_jabuticaba()) # Fatia 1681: a jabuticaba do quintal amadurecia no pé junto ao muro e a visita que colhia a jabuticaba do quintal levava a fruta da casa no bolso e cada visita rendia prata
            Grana.adicionar(CachoDoQuintal.gorjeta_cacho()) # Fatia 1686: o cacho do quintal pendia da parreira sobre o banco da varanda e a visita que arrancava o cacho do quintal levava a uva da tarde e cada visita rendia prata
            Grana.adicionar(MoitaDoQuintal.gorjeta_moita()) # Fatia 1691: a moita do quintal escondia o ninho da sabiá perto do muro e a visita que achava a moita do quintal ganhava o segredo da casa e cada visita rendia prata
            Grana.adicionar(MangaDoQuintal.gorjeta_manga()) # Fatia 1696: a manga do quintal caía do pé alto no toldo de lona da varanda e a visita que apanhava a manga do quintal levava a sobremesa da tarde e cada visita rendia prata
            Grana.adicionar(CoqueiroDoQuintal.gorjeta_coqueiro()) # Fatia 1701: o coqueiro do quintal dava a sombra alta no canto do terreno e a visita que estendia a rede no coqueiro do quintal não acordava mais cedo e cada visita rendia prata
            Grana.adicionar(CercadoDoQuintal.gorjeta_cercado()) # Fatia 1706: o cercado do quintal protegia a horta do bicho da noite e a visita que olhava o cercado do quintal elogiava o alface da casa e cada visita rendia prata
            Grana.adicionar(AmoreiraDoQuintal.gorjeta_amoreira()) # Fatia 1711: a amoreira do quintal manchava a calçada de roxo no tempo da fruta e a visita que colhia a amoreira do quintal voltava pra casa lambendo os dedos e cada visita rendia prata
            Grana.adicionar(CafucaDoQuintal.gorjeta_cafuca()) # Fatia 1716: a cafuça do quintal abrigava as ferramentas do fim de semana e a visita que pedia emprestado da cafuça do quintal devolvia na segunda com café e cada visita rendia prata
            Grana.adicionar(JambeiroDoQuintal.gorjeta_jambeiro()) # Fatia 1721: o jambeiro do quintal ruborizava o canteiro da cerca viva no verão e a visita que provava do jambeiro do quintal pedia a muda da fruta e cada visita rendia prata
            Grana.adicionar(AbacateiroDoQuintal.gorjeta_abacateiro()) # Fatia 1726: o abacateiro do quintal dava a fruta do creme no tempo da colheita e a visita que ganhava do abacateiro do quintal voltava com a vasilha emprestada e cada visita rendia prata
            Grana.adicionar(BanquinhoDaVarandaDoQuintal.gorjeta_banquinhovaranda()) # Fatia 1731: o banquinho da varanda do quintal esperava o cafezinho das cinco e a visita que sentava no banquinho da varanda do quintal ficava até a serenata e cada visita rendia prata
            Grana.adicionar(LenhaDoQuintal.gorjeta_lenha()) # Fatia 1736: a lenha do quintal esquentava a água do banho no fogão a lenha do fundo e a visita que sentia a lenha do quintal arder ficava pra o jantar e cada visita rendia prata
            Grana.adicionar(GaiolaDoQuintal.gorjeta_gaiola()) # Fatia 1741: a gaiola do quintal abrigava o canário que acordava a rua e a visita que ouvia a gaiola do quintal cantar levava o dia mais leve e cada visita rendia prata
            Grana.adicionar(GalinhaDoQuintal.gorjeta_galinha()) # Fatia 1746: a galinha do quintal botava o ovo do café da manhã no cisco do fundo e a visita que recolhia da galinha do quintal levava o ovo morno da sorte e cada visita rendia prata
            Grana.adicionar(CacimbaDoQuintal.gorjeta_cacimba()) # Fatia 1751: a cacimba do quintal guardava a água fresca do fundo do terreiro e a visita que tirava da cacimba do quintal levava o copo gelado de brinde e cada visita rendia prata
            Grana.adicionar(RedeDoQuintal.gorjeta_rede()) # Fatia 1756: a rede do quintal descansava entre os pés da jabuticabeira no fundo e a visita que deitava na rede do quintal ficava a tarde toda na sombra e cada visita rendia prata
            Grana.adicionar(ComposteiraDoQuintal.gorjeta_composteira()) # Fatia 1761: a composteira do quintal transformava o resto da horta em adubo e a visita que cuidava da composteira do quintal levava mudas de presente e cada visita rendia prata
            Grana.adicionar(GatoDoQuintal.gorjeta_gato()) # Fatia 1766: o gato do quintal dormia esticado no muro do terreiro e a visita que fazia carinho no gato do quintal voltava só pra ver ele de novo e cada visita rendia prata
            Grana.adicionar(SamambaiaDoQuintal.gorjeta_samambaia()) # Fatia 1771: a samambaia do quintal enfeitava a parede verde do fundo e a visita que regava a samambaia do quintal tirava foto pra lembrar e cada visita rendia prata
            Grana.adicionar(VasoDoQuintal.gorjeta_vaso()) # Fatia 1776: o vaso do quintal criava o manjericão da cozinha na janela e a visita que colhia do vaso do quintal levava o cheiro verde pro almoço e cada visita rendia prata
            Grana.adicionar(BanquinhoDoQuintal.gorjeta_banquinho()) # Fatia 1781: o banquinho do quintal descansava à sombra do cajueiro e a visita que sentava no banquinho do quintal não via a hora de voltar e cada visita rendia prata
            Grana.adicionar(PinguelaDoQuintal.gorjeta_pinguela()) # Fatia 1786: a pinguela do quintal cruzava o canteiro no caminho do fundo e a visita que pisava na pinguela do quintal chegava na horta sem sujar o sapato e cada visita rendia prata
            Grana.adicionar(MelanciaDoQuintal.gorjeta_melancia()) # Fatia 1791: a melancia do quintal amadurecia no canteiro do fundo e a visita que colhia a melancia do quintal levava as fatias pra varanda e cada visita rendia prata
            Grana.adicionar(CanteiroDoQuintal.gorjeta_canteiro()) # Fatia 1796: o canteiro do quintal florescia na borda do muro do fundo e a visita que cortava do canteiro do quintal levava o buquê pra cozinha e cada visita rendia prata
            Grana.adicionar(PaineiraDoQuintal.gorjeta_paineira()) # Fatia 1801: a paineira do quintal soltava as flores rosadas no muro do fundo e a visita que olhava a paineira do quintal levava a flor pro vidro do carro e cada visita rendia prata
            Grana.adicionar(FornoDoQuintal.gorjeta_forno()) # Fatia 1806: o forno do quintal assava o pão de sábado na lenha do fundo e a visita que tirava do forno do quintal levava o pão quente pra mesa e cada visita rendia prata
            Grana.adicionar(MaracujaDoQuintal.gorjeta_maracuja()) # Fatia 1811: o maracujá do quintal trepava na grade do fundo cheio de flor e a visita que colhia o maracujá do quintal levava o suco azedo da tarde e cada visita rendia prata
            Grana.adicionar(JabutiDoQuintal.gorjeta_jabuti()) # Fatia 1816: o jabuti do quintal atravessava o terreiro no seu passo devagar e a visita que achava o jabuti do quintal fazia questão de batizar ele e cada visita rendia prata
            Grana.adicionar(BromeliaDoQuintal.gorjeta_bromelia()) # Fatia 1821: a bromélia do quintal florescia no tronco da árvore velha e a visita que olhava a bromélia do quintal descobria o colibri de manhã e cada visita rendia prata
            Grana.adicionar(ParreiraDoQuintal.gorjeta_parreira()) # Fatia 1826: a parreira do quintal cobria o alambrado de uvas verdes e a visita que colhia da parreira do quintal levava o cacho pra sobremesa e cada visita rendia prata
            Grana.adicionar(ChaleDoQuintal.gorjeta_chale()) # Fatia 1831: o chalé do quintal guardava as ferramentas da casa no canto do fundo e a visita que entrava no chalé do quintal saía com a cavadeira emprestada e cada visita rendia prata
            Grana.adicionar(PitangaDoQuintal.gorjeta_pitanga()) # Fatia 1836: a pitanga do quintal pintava a cerca de vermelho na virada do mês e a visita que colhia a pitanga do quintal levava o gosto azedo da infância e cada visita rendia prata
            Grana.adicionar(JasmimDoQuintal.gorjeta_jasmim()) # Fatia 1841: o jasmim do quintal perfumava a noite na trepadeira da parede e a visita que passava perto do jasmim do quintal ficava mais tempo na porta e cada visita rendia prata
            Grana.adicionar(SabiaDoQuintal.gorjeta_sabia()) # Fatia 1846: o sabiá do quintal cantava no poleiro da mangueira ao amanhecer e a visita que ouvia o sabiá do quintal acordava sem alarme e cada visita rendia prata
            Grana.adicionar(PitangueiraDoQuintal.gorjeta_pitangueira()) # Fatia 1851: a pitangueira do quintal nascia no canto da cerca cheia de frutinhas e a visita que apanhava da pitangueira do quintal comia direto do galho e cada visita rendia prata
            Grana.adicionar(CajuzinhoDoQuintal.gorjeta_cajuzinho()) # Fatia 1856: o cajuzinho do quintal amadurecia no cajueiro baixo do fundo e a molecada que caçava o cajuzinho do quintal voltava com os dedos roxos e cada visita rendia prata
            Grana.adicionar(VarandaDeFlorDoQuintal.gorjeta_varandaflor()) # Fatia 1861: a varanda de flor do quintal enchia o muro de cor na primavera e a visita que parava na varanda de flor do quintal ia embora com um mudinho e cada visita rendia prata
            Grana.adicionar(VassouraDeCipoDoQuintal.gorjeta_vassouracipo()) # Fatia 1866: a vassoura de cipó do quintal varria o terreiro antes do primeiro café e a visita que pegava a vassoura de cipó do quintal entrava sem pedir licença e cada visita rendia prata
            Grana.adicionar(HortelaDoQuintal.gorjeta_hortela()) # Fatia 1871: a hortelã do quintal tomava o canteiro da cozinha com cheiro de chá e a visita que apanhava a hortelã do quintal levava o molho pra segundafeira e cada visita rendia prata
            Grana.adicionar(LagoaDoQuintal.gorjeta_lagoa()) # Fatia 1876: a lagoa do quintal juntava água no fundo da baixada depois da chuva e a molecada que brincava perto da lagoa do quintal voltava com os chinelos enlameados e cada visita rendia prata
            Grana.adicionar(CascaDeLaranjaDoQuintal.gorjeta_cascalaranja()) # Fatia 1881: a casca de laranja do quintal secava no parapeito da janela pro chá da tarde e a visita que cheirava a casca de laranja do quintal pedia a receita da vó e cada visita rendia prata
            Grana.adicionar(BebedouroDeGalinhaDoQuintal.gorjeta_bebedouro()) # Fatia 1886: o bebedouro de galinha do quintal juntava a água limpa da torneira do fundo e a galinha que bebia no bebedouro de galinha do quintal acordava o terreiro de manhã e cada visita rendia prata
            Grana.adicionar(VaralDoQuintalDoLado.gorjeta_varallado()) # Fatia 1891: o varal do quintal do lado estendia a roupa do vizinho pela corda do muro e a visita que estendia no varal do quintal do lado aproveitava o sol da manhã pra conversar e cada visita rendia prata
            Grana.adicionar(PocoNovoDoQuintal.gorjeta_poconovo()) # Fatia 1896: o poço novo do quintal chegou com o caminhão da obra na manhã de terça e a família que estreiou o poço novo do quintal festejou com o caldo da panela e cada visita rendia prata
            Grana.adicionar(SolDaManhaDoQuintal.gorjeta_solmanha()) # Fatia 1901: o sol da manhã do quintal batia primeiro no tanque de lavar e a visita que sentava no sol da manhã do quintal aproveitava o calor pra secar a conversa e cada visita rendia prata
            Grana.adicionar(VaralDeToalhaDoQuintal.gorjeta_varaltoalha()) # Fatia 1911: o varal de toalha do quintal estendia o pano branco entre os dois postes e a visita que passava sob o varal de toalha do quintal sentia o cheiro do sol no tecido e cada visita rendia prata
            Grana.adicionar(MangueiraDoFundoDoQuintal.gorjeta_mangueirafundo()) # Fatia 1916: a mangueira do fundo do quintal dava a sombra pro banho de mangas da molecada e a visita que colhia da mangueira do fundo do quintal voltava com a camisa manchada de felicidade e cada visita rendia prata
            Grana.adicionar(BanquinhoDeEscadaDoQuintal.gorjeta_banquinhoescada()) # Fatia 1921: o banquinho de escada do quintal servia de degrau pro telhado da molecada e a visita que subia no banquinho de escada do quintal descia com a história nova da rua e cada visita rendia prata
            Grana.adicionar(TrelaDoCachorroDoQuintal.gorjeta_trelacachorro()) # Fatia 1931: a trela do cachorro do quintal roncava no poleiro da corrente da tarde e a molecada que passava pela trela do cachorro do quintal ganhava o abano do rabo já conhecido e cada visita rendia prata
            Grana.adicionar(TomadaDaLavaRoupaDoQuintal.gorjeta_tomadalavaroupa()) # Fatia 1936: a tomada da lava-roupa do quintal alimentava o tanquinho de domingo pela manhã e a visita que espremia na tomada da lava-roupa do quintal esperava a vez com o balde no pé e cada visita rendia prata
            Grana.adicionar(CaixaDeAreiaDoQuintal.gorjeta_caixaareia()) # Fatia 1941: a caixa de areia do quintal guardava o castelo da tarde sob o lençol da chuva e a molecada que cavava na caixa de areia do quintal achava o tesouro da moeda antiga e cada visita rendia prata
            Grana.adicionar(CamaDeVaralDoQuintal.gorjeta_camavaral()) # Fatia 1946: a cama de varal do quintal balançava o colchão de sol na rede do pano esticado e a visita que deitava na cama de varal do quintal acordava com o cheiro do almoço e cada visita rendia prata
            Grana.adicionar(GalinhaDosOvosDoQuintal.gorjeta_galinhaovos()) # Fatia 1951: a galinha dos ovos do quintal cacarejava o recado da manhã no poleiro da cerca e a molecada que achava o ovo da galinha dos ovos do quintal corria pro bolso da vó e cada visita rendia prata
            Grana.adicionar(RaloDoTanqueDoQuintal.gorjeta_ralotanque()) # Fatia 1956: o ralo do tanque do quintal engolia a água da roupa com o borbulhar da tarde e a visita que lavava no ralo do tanque do quintal espremia o sabão na pedra do sempre e cada visita rendia prata
            Grana.adicionar(VaralDePregadoresDoQuintal.gorjeta_varalpregadores()) # Fatia 1961: o varal de pregadores do quintal estendia a roupa lavada ao sol da manha e a visita que pendurava no varal de pregadores do quintal tirava a roupa seca sem espinho e cada visita rendia prata
            Grana.adicionar(CisternaDeBarroDoQuintal.gorjeta_cisternabarro()) # Fatia 1966: a cisterna de barro do quintal guardava a chuva da estacao pra rega da horta e a visita que buscava agua na cisterna de barro do quintal regava as mudas no fim da tarde e cada visita rendia prata
            Grana.adicionar(BaciaDeCeramicaDoQuintal.gorjeta_baciaceramica()) # Fatia 1971: a bacia de ceramica do quintal juntava a agua da chuva pro feijao de amanha e a visita que lavava na bacia de ceramica do quintal esfregava a meia na borda esmaltada e cada visita rendia prata
            Grana.adicionar(VarandaDoFundoDoQuintal.gorjeta_varandafundo()) # Fatia 1976: a varanda do fundo do quintal pegava a brisa do fim de tarde com a cadeira de palha de sempre e a visita que sentava na varanda do fundo do quintal via o sol cair sem pressa e cada visita rendia prata
            Grana.adicionar(EscadinhaDeMadeiraDoQuintal.gorjeta_escadinhamadeira()) # Fatia 1981: a escadinha de madeira do quintal alcançava a manga da copa com o range do degrau e a visita que subiu na escadinha de madeira do quintal colheu a fruta do ponto alto e cada visita rendia prata
            Grana.adicionar(JarraDeAguaDoQuintal.gorjeta_jarraagua()) # Fatia 1986: a jarra de agua do quintal esperava na mesa do alcapão com a frescura do pote de barro e a visita que bebeu da jarra de agua do quintal pediu a receita da limonada e cada visita rendia prata
            Grana.adicionar(FoiceDoPeDoQuintal.gorjeta_foicepe()) # Fatia 1991: a foice do pe do quintal roçava o mato da cerca com o fio amolado da pedra e a visita que ouviu a foice do pe do quintal sentiu o cheiro do mato cortado e cada visita rendia prata
            Grana.adicionar(CurralDasGalinhasDoQuintal.gorjeta_curralgalinhas()) # Fatia 1996: o curral das galinhas do quintal cacarejava no sol da manhã com a porta do poleiro aberta e a visita que alimentou no curral das galinhas do quintal achou o ovo quente do ninho e cada visita rendia prata
            Grana.adicionar(XiqueXiqueDoVasoDoQuintal.gorjeta_xiquexique()) # Fatia 2001: o xique xique do vaso do quintal aguentava o sol de janeiro com o espinho teimoso de sempre e a visita que regou o xique xique do vaso do quintal cuidou da planta da seca e cada visita rendia prata
            Grana.adicionar(GamelaDeFarinhaDoQuintal.gorjeta_gamelafarinha()) # Fatia 2006: a gamela de farinha do quintal recebeu a colheita da mandioca com o perfume da casa de farinha e a visita que mexeu na gamela de farinha do quintal sentiu a farinha fresca do dia e cada visita rendia prata
            Grana.adicionar(CipoDoVaralDoQuintal.gorjeta_cipovaral()) # Fatia 2011: o cipo do varal do quintal segurou a roupa da semana com a fibra trançada da mata e a visita que pendurou no cipo do varal do quintal estendeu o uniforme sem prego e cada visita rendia prata
            Grana.adicionar(CercaDeEstacaDoQuintal.gorjeta_cercaestaca()) # Fatia 2016: a cerca de estaca do quintal marcou o limite do pomar com a madeira encardida de sempre e a visita que apoiou na cerca de estaca do quintal olhou a horta do vizinho e cada visita rendia prata
            Grana.adicionar(GangorraDeTabelaDoQuintal.gorjeta_gangorratabela()) # Fatia 2021: a gangorra de tabela do quintal balancou na brincadeira das criancas com a tábua remendada de sempre e a visita que sentou na gangorra de tabela do quintal e cada visita rendia prata
            Grana.adicionar(ChiqueiroDeMadeiraDoQuintal.gorjeta_chiqueiromadeira()) # Fatia 2026: o chiqueiro de madeira do quintal abrigou a cria da vovo com as tábuas largas de sempre e a visita que alimentou o chiqueiro de madeira do quintal e cada visita rendia prata
            Grana.adicionar(CochoDosGalinheirosDoQuintal.gorjeta_cochogalinheiros()) # Fatia 2034: o cocho dos galinheiros do quintal encheu o milho da manhã com as beiradas bicadas de sempre e a visita que espalhou o milho no cocho dos galinheiros do quintal e cada visita rendia prata
            Grana.adicionar(CaixaDaguaDoQuintal.gorjeta_caxadagua()) # Fatia 2036: a caixa d agua do quintal segurou a reserva da casa com a tampa azul de sempre e a visita que subiu ver a caixa d agua do quintal e cada visita rendia prata
            Grana.adicionar(NinhoDaAndorinhaDoQuintal.gorjeta_ninhoandorinha()) # Fatia 2041: o ninho da andorinha do quintal acolheu a ninhada da primavera com o barro secado de sempre e a visita que olhou o ninho da andorinha do quintal e cada visita rendia prata
            Grana.adicionar(PoleiroDosPintassilgosDoQuintal.gorjeta_poleiropaintassilgos()) # Fatia 2046: o poleiro dos pintassilgos do quintal recebeu o bando da manhã com o graveto firme de sempre e a visita que espantou o bando do poleiro dos pintassilgos do quintal e cada visita rendia prata
            Grana.adicionar(MamadeiraDosPintinhosDoQuintal.gorjeta_mamadeirapintinhos()) # Fatia 2051: a mamadeira dos pintinhos do quintal alimentou a ninhada fraca com o bico recortado de sempre e a visita que aqueceu a mamadeira dos pintinhos do quintal e cada visita rendia prata
            Grana.adicionar(ViveiroDeSabiaDoQuintal.gorjeta_viveirosabia()) # Fatia 2056: o viveiro de sabia do quintal ensinou o canto da manhã com a tela remendada de sempre e a visita que silvou junto do viveiro de sabia do quintal e cada visita rendia prata
            Grana.adicionar(AbrigoDosFilhotesDoQuintal.gorjeta_brigofilhotes()) # Fatia 2061: o abrigo dos filhotes do quintal escondeu a ninhada da chuva com a lona amarrada de sempre e a visita que conferiu o abrigo dos filhotes do quintal e cada visita rendia prata
            Grana.adicionar(CercadoDasGalinhasDoQuintal.gorjeta_ercadogalinhas()) # Fatia 2066: o cercado das galinhas do quintal reteve a fuga da tarde com a tela esticada de sempre e a visita que soltou o milho no cercado das galinhas do quintal e cada visita rendia prata
            PipaAmarradaNoQuintal.gorjeta_pipaquintal()
            GangorraDeTabuaDoQuintal.gorjeta_gangorratabua()
            CisternaDaChuvaDoQuintal.gorjeta_cisternachuva()
            RegadorDeChuvaDoQuintal.gorjeta_regadorchuva()
            PedraDeSalDoQuintal.gorjeta_pedrasal()
            RodaDeCarrocaDoQuintal.gorjeta_rodacarr()
            ComedouroDePassarinhoDoQuintal.gorjeta_comepassa()
            CanteiroDeHortaDoQuintal.gorjeta_cantehorta()
            EstufaDeMudasDoQuintal.gorjeta_estufamudas()
            RodapeDeEntradaDoQuintal.gorjeta_rodaentrada()
            ForroDeTelhaDoQuintal.gorjeta_forrotelha()
            JanelaDaSalaDoQuintal.gorjeta_janelasala()
            PipaDoQuintal.gorjeta_pipa()
            CestoDeRoupaDoQuintal.gorjeta_cestorou()
            ChuvaDeVeraoDoQuintal.gorjeta_chuvaverao()
            RedinhaDePescarDoQuintal.gorjeta_redinha()
            GloboDoQuintal.gorjeta_globo()
            VasoDeFlorDoQuintal.gorjeta_vasoflor()
            BancoDeJardimDoQuintal.gorjeta_bancojard()
            FruteiraDoQuintal.gorjeta_fruteira()
            PenduraDePanelaDoQuintal.gorjeta_pendurapanela()
            PrateleiraDeTemperosDoQuintal.gorjeta_pratemp()
            PorteiraDoQuintal.gorjeta_porteira()
            EscadaDeMaoDoQuintal.gorjeta_escadamao()
            CercaDeAramadoDoQuintal.gorjeta_cercaarame()
            ChapeuDePalhaDoQuintal.gorjeta_chapeupalh()
            VaralDeRoupasDoQuintal.gorjeta_vararoup()
            ForroDoQuintal.gorjeta_forro()
            CordaDeVaralDoQuintal.gorjeta_cordavaral()
            RedeDePescarDoQuintal.gorjeta_redepesc()
            TanqueDeCimentoDoQuintal.gorjeta_tascimento()
            CarrocaDeLenhaDoQuintal.gorjeta_carlenha()
            CercadoDosBichosDoQuintal.gorjeta_cercadobic()
            CacimbaoDoQuintal.gorjeta_cacimbao()
            JogoDeBocaDoQuintal.gorjeta_jogoboca()
            PinicoDoQuintal.gorjeta_pinico()
            CandeeiroDoQuintal.gorjeta_candeeiro()
            RodoDoQuintal.gorjeta_rodo()
            PeneiraDoQuintal.gorjeta_peneira()
            ChaleDeBarroDoQuintal.gorjeta_chale()
            ViveiroDePassarinhoDoQuintal.gorjeta_viveiro()
            ChacaraKubitschekDoQuintal.gorjeta_chacara()
            BombaDaguaManualDoQuintal.gorjeta_bomba()
            CercadoDosPintinhosDoQuintal.gorjeta_cercadopint()
            EstufaDeBonsaiDoQuintal.gorjeta_estbonsai()
            ReservatorioDeAguaDoQuintal.gorjeta_reservatorio()
            GalpaoDeLenhaDoQuintal.gorjeta_galpao()
            PortaDeRedeDoQuintal.gorjeta_portarede()
            PombalDoQuintal.gorjeta_pombal()
            ChuveirinhoDoQuintal.gorjeta_chuveirinho()
            CapoeiraDasGalinhasDoQuintal.gorjeta_capgalinhas()
            GalinhaDangolaDoQuintal.gorjeta_galdangola()
            CiscoDeLenhaDoQuintal.gorjeta_cisclenha()
            RodeiroDeCarroDeBoiDoQuintal.gorjeta_rodeiro()
            GangorraDeMadeiraDoQuintal.gorjeta_gangorra()
            TapeteDeRetalhosDoQuintal.gorjeta_tapretalhos()
            BemTeViDoQuintal.gorjeta_bemtevi()
            CuiaDeAmendoimDoQuintal.gorjeta_cuiamendo()
            PoltronaDeVarandaDoQuintal.gorjeta_polvaranda()
            CalhaDeZincoDoQuintal.gorjeta_calzinco()
            ChaleDeFundoDoQuintal.gorjeta_chalefundo()
            VaralDeArameDoQuintal.gorjeta_vararame()
            GarrafaoDeAguaDoQuintal.gorjeta_garragua()
            MesaDeDomingoDoQuintal.gorjeta_mesdomingo()
            HortaDeCanteiroDoQuintal.gorjeta_hortcante()
            PeneiraDeCafeDoQuintal.gorjeta_pencafe()
            FioDePiacavaDoQuintal.gorjeta_fiopiacava()
            CriadeiraDeGalinhaDoQuintal.gorjeta_crigalin()
            MolhadorDeVasoDoQuintal.gorjeta_molhvaso()
            CaixaDeMudaDoQuintal.gorjeta_caixmuda()
            CascalhoDoQuintal.gorjeta_cascalho()
            CachepoDoQuintal.gorjeta_cachepo()
            CacimbaNovaDoQuintal.gorjeta_cacimbanova()
            ComedouroDePassaroDoQuintal.gorjeta_comedouro()
            CampainhaDoPortaoDoQuintal.gorjeta_campaportao()
            MesaDePiqueniqueDoQuintal.gorjeta_mesapique()
            VaralNovoDoQuintal.gorjeta_varalnovo()
            ToldoDoQuintal.gorjeta_toldo()
            SerroteDoQuintal.gorjeta_serrote()
            MachadoDoQuintal.gorjeta_machado()
            CumbucaDoQuintal.gorjeta_cumbuca()
            FormigueiroDoQuintal.gorjeta_formigueiro()
            VaraDePeixeDoQuintal.gorjeta_varapeixe()
            EstilingueDoQuintal.gorjeta_estilingue()
            CantilDoQuintal.gorjeta_cantil()
            PeneiraDePauDoQuintal.gorjeta_peneirapau()
            CarrinhoDeMaoDoQuintal.gorjeta_carrinhodemao()
            CovaDaGalinhaDoQuintal.gorjeta_covagalinha()
            CestoDeLaranjaDoQuintal.gorjeta_cestolaranja()
            CanteirinhoDoQuintal.gorjeta_canteirinho()
            CamaDaGalinhaDoQuintal.gorjeta_camadagalinha()
            EnxadaDeLadoDoQuintal.gorjeta_enxada()
            EnxadinhaDeMaoDoQuintal.gorjeta_enxadinha()
            RegadorDeLataDoQuintal.gorjeta_regador()
            CanteirinhoDeFlorDoQuintal.gorjeta_canteirinhoflor()
            BanquinhoDoJambeiroDoQuintal.gorjeta_banquinhojambeiro()
            BancoDoJambeiroDoQuintal.gorjeta_bancojambeiro()
            CarocoDoAbacateDoQuintal.gorjeta_caroco()
            CovaDaCebolaDoQuintal.gorjeta_covacebola()
            CovaDaCenouraDoQuintal.gorjeta_covacenoura()
            CovaDaBeterrabaDoQuintal.gorjeta_covabeterraba()
            CovaDoPimentaoDoQuintal.gorjeta_covapimentao()
            EstacaDoTomateDoQuintal.gorjeta_estacatomate()
            CovaDaCebolinhaDoQuintal.gorjeta_covacebolinha()
            CovaDaSalsinhaDoQuintal.gorjeta_covasalsinha()
            CovaDaCouveFlorDoQuintal.gorjeta_covacouveflor()
            CovaDaAlmeiraoDoQuintal.gorjeta_covaalmeirao()
            CovaDaRabaneteDoQuintal.gorjeta_covarabanete()
            CovaDaAboboraDoQuintal.gorjeta_covaabobora()
            CovaDaMostardaDoQuintal.gorjeta_covamostarda()
            CovaDaErvilhaDoQuintal.gorjeta_covaervilha()
            CovaDaPimentaDoQuintal.gorjeta_covapimenta()
            CovaDoChuchuDoQuintal.gorjeta_covachuchu()
            CovaDaFavaDoQuintal.gorjeta_covafava()
            CovaDaCanaDoQuintal.gorjeta_covacana()
            CovaDoTaiobaDoQuintal.gorjeta_covataioba()
            CovaDaBatataDoceDoQuintal.gorjeta_covabatatadoce()
            CovaDaChicoriaDoQuintal.gorjeta_covachicoria()
            CovaDaSalsaDoQuintal.gorjeta_covasalsa()
            CovaDoBertalhaDoQuintal.gorjeta_covabertalha()
            CovaDaHortelaDoQuintal.gorjeta_covahortela()
            CovaDaMandiocaDoQuintal.gorjeta_covamandioca()
            CovaDaCouveManteigaDoQuintal.gorjeta_covacouvementeiga()
            CovaDoMilhoVerdeDoQuintal.gorjeta_covamilhoverde()
            CovaDaBatataBaroaDoQuintal.gorjeta_covabatatabaroa()
            CovaDoFeijaoVerdeDoQuintal.gorjeta_covafeijaoverde()
            CovaDaAboboraCabacaDoQuintal.gorjeta_covaaboboracabaca()
            CovaDaBatataNovaDoQuintal.gorjeta_covabatatanova()
            CovaDaCebolaRoxaDoQuintal.gorjeta_covacebolaroxa()
            CovaDaRuculaRasteiraDoQuintal.gorjeta_covarucularasteira()
            CovaDaCenouraRoxaDoQuintal.gorjeta_covacenouraroxa()
            CovaDaSerralhaNovaDoQuintal.gorjeta_covaserralhanova()
            CovaDaErvilhaNovaDoQuintal.gorjeta_covaervilhanova()
            CovaDaAlfaceNovaDoQuintal.gorjeta_covaalfacenova()
            CovaDaBeterrabaNovaDoQuintal.gorjeta_covabeterrabanova()
            CovaDaCebolaNovaDoQuintal.gorjeta_covacebolanova()
            CovaDaCouveNovaDoQuintal.gorjeta_covacouvenova()
            CovaDoPepinoDoQuintal.gorjeta_covapepino()
            CovaDaAboboraNovaDoQuintal.gorjeta_covaaboboranova()
            CovaDaFavaNovaDoQuintal.gorjeta_covafavanova()
            CovaDaSerralhaDoQuintal.gorjeta_covaserralha()
            CovaDoCoentroNovoDoQuintal.gorjeta_covacoentronovo()
            CovaDaHortelaNovaDoQuintal.gorjeta_covahortelanova()
            CovaDoNaboDoQuintal.gorjeta_covanabo()
            CovaDaAcelgaNovaDoQuintal.gorjeta_covaacelganova()
            CovaDoPimentaoNovoDoQuintal.gorjeta_covapimentaonovo()
            CovaDaAlfaceRoxaDoQuintal.gorjeta_covaalfaceroxa()
            CovaDaSerralhaRoxaDoQuintal.gorjeta_covaserralharoxa()
            CovaDaBeldroegaDoQuintal.gorjeta_covabeldroega()
            CovaDaPupunhaDoQuintal.gorjeta_covapupunha()
            CovaDaJacaNovaDoQuintal.gorjeta_covajacanova()
            CovaDoCaquiDoQuintal.gorjeta_covacaqui()
            CovaDaPitangaDoQuintal.gorjeta_covapitanga()
            CovaDaFramboesaDoQuintal.gorjeta_covaframboesa()
            CovaDaCerejaDoQuintal.gorjeta_covacereja()
            CovaDaPinhaDoQuintal.gorjeta_covapinha()
            CovaDoTomateRoxoDoQuintal.gorjeta_covatomateroxo()
            CovaDaBananaNanoDoQuintal.gorjeta_covabananano()
            CovaDaPimentaVerdeDoQuintal.gorjeta_covapimentaverde()
            CovaDaJabuticabaDoQuintal.gorjeta_gorjeta_covajabuticaba()
            CovaDaAcerolaDoQuintal.gorjeta_covaacerola()
            CovaDaPitayaDoQuintal.gorjeta_covapitaya()
            CovaDaNesperaDoQuintal.gorjeta_covanespera()
            CovaDaGuabirobaDoQuintal.gorjeta_covaguabiroba()
            CovaDaBacabaDoQuintal.gorjeta_covabacaba()
            CovaDoPequiDoQuintal.gorjeta_covapequi()
            CovaDaGrumixamaDoQuintal.gorjeta_covagrumixama()
            CovaDaCagaitaDoQuintal.gorjeta_covacagaita()
            CovaDoUmbuDoQuintal.gorjeta_covaumbu()
            CovaDoCajuDoQuintal.gorjeta_covacaju()
            CovaDoSeriguelaDoQuintal.gorjeta_covaseriguela()
            CovaDoMamaoDoQuintal.gorjeta_covamamao()
            CovaDoButiaDoQuintal.gorjeta_covabutia()
            CovaDoMuriciDoQuintal.gorjeta_covamurici()
            CovaDaSapucaiaDoQuintal.gorjeta_covasapucaia()
            CovaDaJamelaoDoQuintal.gorjeta_covajamelao()
            CovaDoAbacaxiDoQuintal.gorjeta_covaabacaxi()
            CovaDaAracaDoQuintal.gorjeta_covaaraca()
            CovaDoLicuriDoQuintal.gorjeta_covalicuri()
            CovaDoDamascoDoQuintal.gorjeta_covadamasco()
            CovaDaCarambolaDoQuintal.gorjeta_covacarambola()
            CovaDoPessegoDoQuintal.gorjeta_covapessego()
            CovaDaMelaoDoQuintal.gorjeta_gorjeta_covamelao()
            CovaDaMelanciaDoQuintal.gorjeta_covamelancia()
            CovaDoCacauDoQuintal.gorjeta_covacacau()
            CovaDaMexericaDoQuintal.gorjeta_covamexerica()
            CovaDoLimaoDoQuintal.gorjeta_covalimao()
            CovaDaAmoraDoQuintal.gorjeta_covaamora()
            CovaDaGoiabaDoQuintal.gorjeta_covagoiaba()
            CovaDaAmeixaDoQuintal.gorjeta_covaameixa()
            CovaDaGraviolaDoQuintal.gorjeta_covagraviola()
            CovaDoTamarindoDoQuintal.gorjeta_covatamarindo()
            CovaDoMaxixeDoQuintal.gorjeta_covamaxixe()
            CovaDaTaiobaDoQuintal.gorjeta_covataioba()
            CovaDaErvilhaRoxaDoQuintal.gorjeta_covaervilharoxa()
            CovaDaMandiocaRoxaDoQuintal.gorjeta_covamandiocaroxa()
            CovaDoRabaneteRoxoDoQuintal.gorjeta_covarabaneteroxo()
            CovaDaAlmeiraoNovaDoQuintal.gorjeta_covaalmeiraonova()
            CovaDaBatataDoceNovaDoQuintal.gorjeta_covabatatadocenova()
            CovaDaMostardaNovaDoQuintal.gorjeta_covamostardanova()
            CovaDaMastrucaNovaDoQuintal.gorjeta_covamastrucanova()
            CovaDaRuculaNovaDoQuintal.gorjeta_covaruculanova()
            CovaDaPimentaNovaDoQuintal.gorjeta_covapimentanova()
            CovaDaMandiocaNovaDoQuintal.gorjeta_covamandiocanova()
            CovaDaSalsinhaNovaDoQuintal.gorjeta_covasalsinhanova()
            CovaDaCenouraNovaDoQuintal.gorjeta_covacenouranova()
            CovaDaRabaneteNovaDoQuintal.gorjeta_covarabanetenova()
            CovaDaAcelgaDoQuintal.gorjeta_covaacelga()
            CovaDaChicoriaNovaDoQuintal.gorjeta_covachicorianova()
            CovaDaMastrucaDoQuintal.gorjeta_covamastruca()
            CovaDaCouveDoQuintal.gorjeta_covacouve()
            CovaDoAlfaceDoQuintal.gorjeta_covaalface()
            CovaDoCoentroDoQuintal.gorjeta_covacoentro()
            CovaDaRuculaDoQuintal.gorjeta_covarucula()
            HortaDaSalsaDoQuintal.gorjeta_hortasalsa()
            MudaDaMangaDoQuintal.gorjeta_muda()
            SementeDaAboboraDoQuintal.gorjeta_semente()
            GalhinhoDoJambeiroDoQuintal.gorjeta_galhinho()
            BancoDoVaralDoQuintal.gorjeta_bancovaral()
            EstacaDoJambeiroDoQuintal.gorjeta_estaca()
            ColmeiazinhaDoQuintal.gorjeta_colmeiazinha()
            BrinquedoDeLataDoQuintal.gorjeta_brinquedo()
            GamelaoDeMilhoDoQuintal.gorjeta_gamelaomilho()
            CochoDasGalinhasDoQuintal.gorjeta_cocho()
            BaldeDaLavaDoQuintal.gorjeta_baldelava()
            GamelaoDoQuintal.gorjeta_gamelao()
            RasteloDoQuintal.gorjeta_rastelo()
            GamelaDoQuintal.gorjeta_gamela()
            BancoDeToraDoQuintal.gorjeta_bancotora()
            CaixaDeFerramentaDoQuintal.gorjeta_caixaferr()
            MouraoDoQuintal.gorjeta_mourao()
            PedraDeAmolarDoQuintal.gorjeta_pedraamolar()
            PegadorDeRoupaDoQuintal.gorjeta_pegador()
            VaralDeToalhinhaDoQuintal.gorjeta_varaltoalha()
            CinzaDaFogueiraDoQuintal.gorjeta_cinzfogueira()
            TamboreteDeCouroDoQuintal.gorjeta_tamborete()
            IsqueiroDoQuintal.gorjeta_isqueiro()
            FloreiraDePneuDoQuintal.gorjeta_florepneu()
            CarretelDeFioDoQuintal.gorjeta_carrefio()
            TesouraDePodarDoQuintal.gorjeta_tesoura()
            VarandaDeTijoloDoQuintal.gorjeta_varandatij()
            TanquinhoDoQuintal.gorjeta_tanquinho()
            PorteirinhaDoQuintal.gorjeta_porteira()
            PousoDePassaroDoQuintal.gorjeta_pousopassaro()
            PortaoDeFerroDoQuintal.gorjeta_portao()
            CaminhoDeTijoloDoQuintal.gorjeta_camtijolo()
            TelhaQuebradaDoQuintal.gorjeta_telha()
            RodaDeCarroDoQuintal.gorjeta_rodacarro()
            RedeDeDormirDoQuintal.gorjeta_rededom()
            CasinhaDoCachorroDoQuintal.gorjeta_casinha()
            EsteiraDoQuintal.gorjeta_esteira()
            TravesseiroDaRedeDoQuintal.gorjeta_travrede()
            BamboleDoQuintal.gorjeta_bambole()
            TelaDaJanelaDoQuintal.gorjeta_telajanela()
            GardemDoQuintal.gorjeta_gardem()
            BanquetaDoQuintal.gorjeta_banqueta()
            BrinquedoDeCordaDoQuintal.gorjeta_brinccorda()
            PortaoDoQuintal.gorjeta_portao()
            BancoDeBalancoDoQuintal.gorjeta_bancobalan()
            EspetoDeCarneDoQuintal.gorjeta_espetcarne()
            VasoDeErvaDoQuintal.gorjeta_vasoerva()
            MangueiraDeRegarDoQuintal.gorjeta_mangregar()
            BaldeDeLimaoDoQuintal.gorjeta_baldlimao()
            BanquinhoDePipaDoQuintal.gorjeta_banqupipa()
            VasoDeBarroDoQuintal.gorjeta_vasobarro()
            CanteiroDeErvasDoQuintal.gorjeta_canteervas()
            TanqueDePedraDoQuintal.gorjeta_tanquepedra()
            CercaDeBambuDoQuintal.gorjeta_cebambu()
            Grana.adicionar(ChuveirinhoDoBanhoDoQuintal.gorjeta_chuveirinhobanho()) # Fatia 1926: o chuveirinho do banho do quintal esquentava no sol da garrafa preta e a molecada que tomava o banho do chuveirinho do banho do quintal gritava no primeiro jato frio e cada visita rendia prata
            Grana.adicionar(SiriDoQuintal.gorjeta_siri()) # Fatia 1906: o siri do quintal apareceu na lama da chuva perto da lagoa do fundo e a molecada que achou o siri do quintal soltou na água antes do almoço e cada visita rendia prata
            Grana.adicionar(FogareiroDoQuintal.gorjeta_fogareiro()) # Fatia 1366: o fogareiro de barro no canto do quintal acendia o fogo do almoço de domingo e a visita que chegava cedo cedo ficava com o café na mão esquentando as mãos e cada visita rendia prata
            Grana.adicionar(CalcaDaVaraDoQuintal.gorjeta_calcavara()) # Fatia 1356: a calça de pano da vara pendurada no gancho do quintal esperava a pescaria do domingo e a visita que pedia emprestado voltava com o peixe do almoço e cada visita rendia prata
            Grana.adicionar(CercaDeArameDoQuintal.gorjeta_arame()) # Fatia 1346: a cerca de arame farpado em volta do quintal segurava o bode da casa e a visita que olhava o bode de longe ria antes mesmo de bater na porta e cada visita rendia prata
            Grana.adicionar(PocoDePedraDoQuintal.gorjeta_poco()) # Fatia 1336: o poço de pedra no meio do quintal guardava a água limpa da nascente e a visita que puxava o balde com a corda levava o café da manhã com a água da casa e cada visita rendia prata
            Grana.adicionar(GalinhaCaipiraDoQuintal.gorjeta_galinha()) # Fatia 1326: a galinha caipira ciscando no quintal era o despertador da casa e a visita que acordava com o cacarejo já tomava café com ovo caipira fresquinho e cada visita rendia prata
            Grana.adicionar(ColherDoAnguDoQuintal.gorjeta_colherangu()) # Fatia 3408: a colher de pau do angu que mexia o almoco da vila e servia de relogio de cozido
            Grana.adicionar(PeneiraDoFareloDoQuintal.gorjeta_peneirafarelo()) # Fatia 3411: a peneira de farelo no quintal peneirava a farinha do pão de cada manhã
            Grana.adicionar(CestoDoBoloDoQuintal.gorjeta_cestobolo()) # Fatia 3416: o cesto de bolo de milho no quintal esfriava no vento e chamava vizinho
            Grana.adicionar(PanelaDoAnguDoQuintal.gorjeta_panelaangu()) # Fatia 3418: a panela de angu no quintal cozinhava o almoco da vila e cheirava canela
            Grana.adicionar(EnxadaDoCanteiroDoQuintal.gorjeta_enxadacanteiro()) # Fatia 3421: a enxada no canteiro do quintal revolvia a terra e preparava a semeadura da semana
            Grana.adicionar(CaixaDeDocesDoQuintal.gorjeta_caixadodoces()) # Fatia 3426: a caixa de doces no quintal guardava o doce da vovo e chamava neto para o lanche
            Grana.adicionar(CestoDeOvoDoQuintal.gorjeta_cestadeovo()) # Fatia 3428: o cesto de ovo no quintal guardava os ovos da galinha e acordava o cafe da manha
            Grana.adicionar(TigelaDoMelDoQuintal.gorjeta_tigelamel()) # Fatia 3431: a tigela de mel no quintal docia o cha da tarde e chamava abelha de visita
            Grana.adicionar(FornoDoBoloDoQuintal.gorjeta_fornobolo()) # Fatia 3436: o forno de bolo no quintal assava o bolo de fuba e cheirava a festa de domingo
            Grana.adicionar(BaldeDeAguaDoQuintal.gorjeta_baldeagua()) # Fatia 3437: o balde de agua no quintal enchia a regadora e molhava a horta da manha
            Grana.adicionar(ChineloDoVaralDoQuintal.gorjeta_chinelo()) # Fatia 3442: o chinelo no varal do quintal secava ao sol e pareava o pe da visita
            Grana.adicionar(PeneiraDoAcucarDoQuintal.gorjeta_acucar()) # Fatia 3447: a peneira de acucar no quintal polvilhava o bolo da tarde e docia a conversa
            Grana.adicionar(CestoDoTrapoDoQuintal.gorjeta_trapo()) # Fatia 3453: o cesto de trapos no quintal guardava o pano de limpa e limpava a casa toda
            Grana.adicionar(TanqueDeEnsaboarDoQuintal.gorjeta_ensaboar()) # Fatia 3455: o tanque de ensaboar no quintal lavava a roupa da casa e molhava a varada
            Grana.adicionar(OvosDeGalinhaDoQuintal.gorjeta_ovos()) # Fatia 3458: os ovos da galinha no quintal enchiam o cesto e acordavam o cafe da manha
            Grana.adicionar(CestoDePaoIntegralDoQuintal.gorjeta_integral()) # Fatia 3462: o cesto de pao integral no quintal guardava o pao de grao e enchia a mesa da casa
            Grana.adicionar(CestoDeLixaDoQuintal.gorjeta_lixalquintal()) # Fatia 3467: o cesto de lixa no quintal lijava a madeira do celeiro e deixava o chaqu da casa limpo
            Grana.adicionar(PeneiraDoFareloDoForno.gorjeta_fareloforno()) # Fatia 3472: a peneira de farelo perto do forno polvilhava o pao e perfumava a cozinha
            Grana.adicionar(VaseDeFlorDoQuintal.gorjeta_vase()) # Fatia 3474: o vase de flor no quintal coloria a mesa da casa e cheirava jardim
            Grana.adicionar(CestoDePaoDeMilhoDoQuintal.gorjeta_milho()) # Fatia 3477: o cesto de pao de milho no quintal guardava o pao de fuba e cheirava festa de domingo
            Grana.adicionar(SaboneteDoChoaoDoQuintal.gorjeta_sabonete()) # Fatia 3481: o sabonete no choao do quintal lavava as mao da visita e cheirava casa limpa
            Grana.adicionar(RadioDaCozinhaDoQuintal.gorjeta_radiocozinha()) # Fatia 3485: o radio da cozinha no quintal tocava a musica do almoco e acordava a casa
            Grana.adicionar(BalancaDeCozinhaDoQuintal.gorjeta_balanca()) # Fatia 3487: a balanca de cozinha no quintal pesava os ingredientes do bolo e certificava a receita
            Grana.adicionar(CopoDeLeiteDoQuintal.gorjeta_leite()) # Fatia 3488: o copo de leite na cozinha do quintal completava o cafe da manha da casa
            Grana.adicionar(PanelaDeSopasDoQuintal.gorjeta_sopas()) # Fatia 3493: a panela de sopas no quintal fervia a sopa da tarde e aquecia a casa
            Grana.adicionar(CestoDePaoDeQueijoDoQuintal.gorjeta_queijo()) # Fatia 3497: o cesto de pao de queijo no quintal guardava o pao de queijo e cheirava lanche da tarde
            Grana.adicionar(SaboneteiraDoLavaboDoQuintal.gorjeta_lavabo()) # Fatia 3501: a saboneteira do lavabo no quintal guardava o sabonete seco e cheirava casa limpa
            Grana.adicionar(BaldeDeAguaDaCozinha.gorjeta_agua()) # Fatia 3503: o balde de agua da cozinha enchia a pia e lavava a louca da refeicao
            Grana.adicionar(RadioDoQuintal.gorjeta_radio()) # Fatia 3504: o radio do quintal tocava a musica do almoco e animava a visita
            Grana.adicionar(VaseDeErvasDoQuintal.gorjeta_vase()) # Fatia 3506: o vase de ervas no quintal coloría a janela e cheirava jardim
            Grana.adicionar(CestoDePaoDeMilhoDoForno.gorjeta_forno()) # Fatia 3507: o cesto de pao de milho do forno guardava o pao quentinho e cheirava padaria
            Grana.adicionar(FrascosDeErvasDoQuintal.gorjeta_ervas()) # Fatia 3513: os frascos de ervas no quintal guardavam as ervas do cha e perfumavam a varanda
            Grana.adicionar(CestariaDeDocesDoQuintal.gorjeta_doces()) # Fatia 3516: a cestaria de doces no quintal guardava o docinho da vovo e chamava neto para o lanche
            Grana.adicionar(BaldeDeLimpezaDaCozinha.gorjeta_limpeza()) # Fatia 3524: o balde de limpeza da cozinha lavava a pia e deixava a cozinha brilhando
            Grana.adicionar(FornoDePaoDoQuintal.gorjeta_forno()) # Fatia 3527: o forno de pao no quintal assava o pao da manha e cheirava padaria
            Grana.adicionar(GarrafaDeAguaDoQuintal.gorjeta_agua()) # Fatia 3538: a garrafa de agua no quintal guardava a agua fresca da casa e refrescava a visita
            Grana.adicionar(SaboneteDeChoaoDoQuintal.gorjeta_sabonete()) # Fatia 3541: o sabonete de choao no quintal lavava as mao da visita e cheirava casa limpa
            Grana.adicionar(CestoDeFrutasDoQuintal.gorjeta_frutas()) # Fatia 3548: o cesto de frutas no quintal guardava as frutas da horta e enchia a mesa de cor
            Grana.adicionar(FrascosDeErvasDaCozinha.gorjeta_ervas()) # Fatia 3554: os frascos de ervas da cozinha guardavam as ervas do cha e perfumavam a casa
            Grana.adicionar(BaldeDeLimpezaDoQuintal.gorjeta_limpeza()) # Fatia 3555: o balde de limpeza no quintal lavava a calcada e deixava o quintal limpo
            Grana.adicionar(PoteDeGeladoDoQuintal.gorjeta_gelado()) # Fatia 3557: o pote de gelado no quintal guardava o sorvete da casa e refrescava a visita
            Grana.adicionar(VentosaDoAvisoDoQuintal.gorjeta_aviso()) # Fatia 3561: a ventosa do aviso no quintal segurava o recado na parede e resistia a chuva
            Grana.adicionar(TabuletaDePrecosDoQuintal.gorjeta_precos()) # Fatia 3563: a tabuleta de precos no quintal anotava os precos da horta e evitava discussao na feira
            Grana.adicionar(MapaDoTesouroDoQuintal.gorjeta_tesouro()) # Fatia 3569: O mapa do tesouro do quintal marcava onde a visita enterrava as moedas do baile.
            Grana.adicionar(PoteDeErvasDoQuintal.gorjeta_ervas()) # Fatia 3574: O pote de ervas do quintal perfumava o cha da dona antes da roda de samba.
            Grana.adicionar(CanecaDeLeiteDoQuintal.gorjeta_leite()) # Fatia 3578: A caneca de leite do quintal acompanhava o cha da tarde da dona.
            Grana.adicionar(PeneiraDeFarinhaDoQuintal.gorjeta_farinha()) # Fatia 3582: A peneira de farinha do quintal polvilhava o pao da roda de sexta.
            Grana.adicionar(BuleDeChaDoQuintal.gorjeta_cha()) # Fatia 3587: O bule de cha do quintal fervia para a roda de conversa da visita.
            Grana.adicionar(CoadorDeCafeDoQuintal.gorjeta_cafe()) # Fatia 3593: O coador de cafe do quintal coava o cafe coado na hora para a visita.
            Grana.adicionar(CestoDeRoupasDoQuintal.gorjeta_roupas()) # Fatia 3595: O cesto de roupas do quintal guardava as pecas lavadas pela dona de casa.
            Grana.adicionar(RegadorDePlantasDoQuintal.gorjeta_regador()) # Fatia 3602: O regador de plantas do quintal molhava as mudas no fim da tarde.
            Grana.adicionar(TesouraDePodaDoQuintal.gorjeta_poda()) # Fatia 3603: A tesoura de poda do quintal deixava as arvores bonitas para o baile da vizinha.
            Grana.adicionar(FormaDeBoloDoQuintal.gorjeta_bolo()) # Fatia 3608: A forma de bolo do quintal assava o bolo de fuba da dona no forno a lenha.
            Grana.adicionar(EnxadaDeJardimDoQuintal.gorjeta_jardim()) # Fatia 3613: A enxada de jardim do quintal preparava o canteiro para as mudas da tarde.
            Grana.adicionar(FruteiraDeBarroDoQuintal.gorjeta_barro()) # Fatia 3618: A fruteira de barro do quintal guardava as frutas da horta da dona.
            Grana.adicionar(BalancaDePadariaDoQuintal.gorjeta_padaria()) # Fatia 3622: A balanca de padaria do quintal pesava a farinha para o pao de sexta.
            Grana.adicionar(GamelaDeLavarDoQuintal.gorjeta_lava()) # Fatia 3627: A gamela de lavar do quintal guardava a agua da lavagem da roupa da visita.
            Grana.adicionar(MoedorDeCafeDoQuintal.gorjeta_moedor()) # Fatia 3632: O moedor de cafe do quintal moia os graos na hora para o cha da tarde.
            Grana.adicionar(AssadeiraDePaoDoQuintal.gorjeta_assadeira()) # Fatia 3638: A assadeira de pao do quintal levava o pao quentinho para a mesa da visita.
            Grana.adicionar(PenelaDeCozinharDoQuintal.gorjeta_cozinha()) # Fatia 3642: A penela de cozinhar do quintal preparava o ensopado da roda de sabado.
            Grana.adicionar(PiresDeChaDoQuintal.gorjeta_pires()) # Fatia 3647: O pires de cha do quintal acompanhava a xicara da dona no fim da tarde.
            Grana.adicionar(FiltroDeAguaDoQuintal.gorjeta_filtro()) # Fatia 3652: O filtro de agua do quintal deixava a agua limpa para o cha da dona.
            Grana.adicionar(ChaleiraDoQuintal.gorjeta_cha()) # Fatia 3657: A chaleira do quintal fervia o cha da tarde para a visita da dona.
            Grana.adicionar(AmassadeiraDoQuintal.gorjeta_pao()) # Fatia 3662: A amassadeira do quintal preparava a massa do pao de sexta-feira.
            Grana.adicionar(LeiteiraDoQuintal.gorjeta_leite()) # Fatia 3668: A leiteira do quintal guardava o leite fresco para o cha da dona.
            Grana.adicionar(RodoDeLimpezaDoQuintal.gorjeta_limpeza()) # Fatia 3672: O rodo de limpeza do quintal retirava a agua do terreiro apos a lavagem.
            Grana.adicionar(CacarolaDoQuintal.gorjeta_cozinha()) # Fatia 3678: A cacarola do quintal cozinhava o ensopado da roda de domingo.
            Grana.adicionar(VassouraDePalmaDoQuintal.gorjeta_varrer()) # Fatia 3682: A vassoura de palma do quintal varria o terreiro apos a roda de samba.
            Grana.adicionar(TachoDeEnsopadoDoQuintal.gorjeta_ensopado()) # Fatia 3688: O tacho de ensopado do quintal cozinhava o prato da roda de sabado.
            Grana.adicionar(PaDoQuintal.gorjeta_cava()) # Fatia 3692: O pa do quintal cavava o canteiro para as mudas da tarde.
            Grana.adicionar(PanelaDeArrozDoQuintal.gorjeta_arroz()) # Fatia 3698: A panela de arroz do quintal cozinhava o arroz da visita no almoco de domingo.
            Grana.adicionar(ForquilhaDoQuintal.gorjeta_cava()) # Fatia 3702: A forquilha do quintal revolvia a terra do canteiro com cuidado.
            Grana.adicionar(PanelaDeFeijaoDoQuintal.gorjeta_feijao()) # Fatia 3708: A panela de feijao do quintal cozinhava o feijao da visita no almoco.
            Grana.adicionar(EnxadaDeCavaDoQuintal.gorjeta_cava()) # Fatia 3712: A enxada de cava do quintal abria os canteiros para o cultivo da tarde.
            Grana.adicionar(PanelaDeSopaDoQuintal.gorjeta_sopa()) # Fatia 3718: A panela de sopa do quintal fervia a sopa da visita no fim da tarde.
            Grana.adicionar(RasteloDeJardimDoQuintal.gorjeta_rasta()) # Fatia 3722: O rastelo de jardim do quintal nivelava as folhas secas do canteiro.
            Grana.adicionar(PanelaDeMilhoDoQuintal.gorjeta_milho()) # Fatia 3728: A panela de milho do quintal cozinhava a canjica da roda de sabado.
            Grana.adicionar(RasteloDeFolhasDoQuintal.gorjeta_folhas()) # Fatia 3732: O rastelo de folhas do quintal recolhia as folhas secas do terreiro.
            Grana.adicionar(PanelaDeErvilhaDoQuintal.gorjeta_ervilha()) # Fatia 3738: A panela de ervilha do quintal cozinhava a sopa da visita no almoco.
            Grana.adicionar(RasteloDeTerreiroDoQuintal.gorjeta_terreiro()) # Fatia 3742: O rastelo de terreiro do quintal nivelava o chao apos a roda de samba.
            Grana.adicionar(PanelaDeLentilhaDoQuintal.gorjeta_lentilha()) # Fatia 3748: A panela de lentilha do quintal cozinhava o ensopado da visita.
            Grana.adicionar(RasteloDeCanteiroDoQuintal.gorjeta_canteiro()) # Fatia 3752: O rastelo de canteiro do quintal nivelava a terra para o novo cultivo.
            Grana.adicionar(PanelaDeGraoDeBicoDoQuintal.gorjeta_grao()) # Fatia 3758: A panela de grao de bico do quintal cozinhava o ensopado da visita.
            Grana.adicionar(RasteloDeHortaDoQuintal.gorjeta_horta()) # Fatia 3762: O rastelo de horta do quintal nivelava a terra dos canteiros.
            Grana.adicionar(PanelaDeFeijaoBrancoDoQuintal.gorjeta_feijao()) # Fatia 3768: A panela de feijao branco do quintal cozinhava o prato da visita.
            Grana.adicionar(RasteloDeVasosDoQuintal.gorjeta_vasos()) # Fatia 3772: O rastelo de vasos do quintal nivelava a base dos vasos de planta.
            Grana.adicionar(PanelaDeFeijaoCariocaDoQuintal.gorjeta_feijao()) # Fatia 3778: A panela de feijao carioca do quintal cozinhava o prato da visita.
            Grana.adicionar(RasteloDeMudasDoQuintal.gorjeta_mudas()) # Fatia 3782: O rastelo de mudas do quintal nivelava a base das mudas de planta.
            Grana.adicionar(PanelaDeFeijaoFradinhoDoQuintal.gorjeta_feijao()) # Fatia 3788: A panela de feijao fradinho do quintal cozinhava o prato da visita.
            Grana.adicionar(RasteloDeSementeirasDoQuintal.gorjeta_sementeiras()) # Fatia 3792: O rastelo de sementeiras do quintal nivelava a base das sementeiras.
            Grana.adicionar(PanelaDeFeijaoCaupiDoQuintal.gorjeta_feijao()) # Fatia 3798: A panela de feijao caupi do quintal cozinhava o prato da visita.
            Grana.adicionar(RasteloDePlantioDoQuintal.gorjeta_plantio()) # Fatia 3802: O rastelo de plantio do quintal nivelava a terra para as novas mudas.
            Grana.adicionar(PanelaoDoQuintal.gorjeta_cozinha()) # Fatia 3808: O panelao do quintal cozinhava a comida da roda de sabado.
            Grana.adicionar(RegadorDeMudasDoQuintal.gorjeta_mudas()) # Fatia 3812: O regador de mudas do quintal molhava as mudas no fim da tarde.
            Grana.adicionar(PanelaDeVaporDoQuintal.gorjeta_vapor()) # Fatia 3818: A panela de vapor do quintal cozinhava os legumes da visita no vapor.
            Grana.adicionar(RegadorDeHortaDoQuintal.gorjeta_horta()) # Fatia 3822: O regador de horta do quintal molhava as plantas da horta da visita.
            Grana.adicionar(PanelaDeCozimentoDoQuintal.gorjeta_cozimento()) # Fatia 3828: A panela de cozimento do quintal preparava a comida da roda de sabado.
            Grana.adicionar(RegadorDeJardimDoQuintal.gorjeta_jardim()) # Fatia 3832: O regador de jardim do quintal molhava as plantas do canteiro.
            Grana.adicionar(PanelaDeFervuraDoQuintal.gorjeta_fervura()) # Fatia 3838: A panela de fervura do quintal fervia a agua para o cha da visita.
            Grana.adicionar(RegadorDeVasosDoQuintal.gorjeta_vasos()) # Fatia 3842: O regador de vasos do quintal molhava os vasos de planta da dona.
            Grana.adicionar(CadeadoDeFerramentasDoQuintal.gorjeta_ferramentas()) # Fatia 3848: O cadeado de ferramentas do quintal protegia os utensilios da dona.
            Grana.adicionar(CrivoDeFarinhaDoQuintal.gorjeta_farinha_peneira()) # Fatia 3853: O crivo de farinha do quintal preparava a massa com cuidado.
            Grana.adicionar(PrensaDeErvasDoQuintal.gorjeta_ervas_quintal()) # Fatia 3858: A prensa de ervas do quintal espremia as folhas da dona.
            Grana.adicionar(EnxadaDeCanteiroDoQuintal.gorjeta_canteiro_3863()) # Fatia 3863: A enxada de canteiro do quintal abria os canteiros da dona.
            Grana.adicionar(ReguaDeMedidaDoQuintal.gorjeta_medidas()) # Fatia 3868: A regua de medida do quintal media a distancia dos canteiros.
            Grana.adicionar(ForquilhaDeJardimDoQuintal.gorjeta_forquilha()) # Fatia 3873: A forquilha de jardim do quintal revolvia a terra dos canteiros.
            Grana.adicionar(PaDeJardinagemDoQuintal.gorjeta_jardinagem()) # Fatia 3878: A pa de jardinagem do quintal nivelava a terra dos canteiros.
            Grana.adicionar(RegadorDeMudasDoQuintalLote3883.gorjeta_mudas_3883()) # Fatia 3883: O regador de mudas do quintal umedecia as mudas da dona.
            Grana.adicionar(PeneiraDeFareloDoQuintal.gorjeta_farelo()) # Fatia 3888: A peneira de farelo do quintal preparava a razao das aves.
            Grana.adicionar(ForquilhaDeCanteiroDoQuintal.gorjeta_forquilha_canteiro()) # Fatia 3893: A forquilha de canteiro do quintal revolvia a terra da dona.
            Grana.adicionar(PeneiraDeSubstratoDoQuintal.gorjeta_substrato()) # Fatia 3898: A peneira de substrato do quintal preparava o solo das mudas.
            Grana.adicionar(ForquilhaDeVasosDoQuintal.gorjeta_forquilha_vasos()) # Fatia 3903: A forquilha de vasos do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeAreiaDoQuintal.gorjeta_areia()) # Fatia 3908: A peneira de areia do quintal preparava o solo das plantas.
            Grana.adicionar(ForquilhaDeCanteirosDoQuintal.gorjeta_canteiros_quintal()) # Fatia 3913: A forquilha de canteiros do quintal revolvia a terra da dona.
            Grana.adicionar(PeneiraDeTerraDoQuintal.gorjeta_terra()) # Fatia 3918: A peneira de terra do quintal preparava o solo das mudas.
            Grana.adicionar(ForquilhaDeMudasDoQuintal.gorjeta_forquilha_mudas()) # Fatia 3923: A forquilha de mudas do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeErvasDoQuintal.gorjeta_ervas_peneira()) # Fatia 3928: A peneira de ervas do quintal separava as folhas da dona.
            Grana.adicionar(ForquilhaDeErvasDoQuintal.gorjeta_forquilha_ervas()) # Fatia 3933: A forquilha de ervas do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeFolhasDoQuintal.gorjeta_folhas_3938()) # Fatia 3938: A peneira de folhas do quintal separava as folhas da dona.
            Grana.adicionar(ForquilhaDeFolhasDoQuintal.gorjeta_forquilha_folhas()) # Fatia 3943: A forquilha de folhas do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeRaizesDoQuintal.gorjeta_raizes()) # Fatia 3948: A peneira de raizes do quintal preparava o solo das mudas.
            Grana.adicionar(ForquilhaDeRaizesDoQuintal.gorjeta_forquilha_raizes()) # Fatia 3953: A forquilha de raizes do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeCascasDoQuintal.gorjeta_cascas()) # Fatia 3958: A peneira de cascas do quintal preparava o solo das mudas.
            Grana.adicionar(ForquilhaDeCascasDoQuintal.gorjeta_forquilha_cascas()) # Fatia 3963: A forquilha de cascas do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeSementesDoQuintal.gorjeta_sementes()) # Fatia 3968: A peneira de sementes do quintal preparava o solo das mudas.
            Grana.adicionar(ForquilhaDeSementesDoQuintal.gorjeta_forquilha_sementes()) # Fatia 3973: A forquilha de sementes do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeFibrasDoQuintal.gorjeta_fibras()) # Fatia 3978: A peneira de fibras do quintal preparava o solo das mudas.
            Grana.adicionar(ForquilhaDeFibrasDoQuintal.gorjeta_forquilha_fibras()) # Fatia 3983: A forquilha de fibras do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeResiduosDoQuintal.gorjeta_residuos()) # Fatia 3988: A peneira de residuos do quintal preparava o solo das mudas.
            Grana.adicionar(ForquilhaDeResiduosDoQuintal.gorjeta_forquilha_residuos()) # Fatia 3993: A forquilha de residuos do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeGraosDoQuintal.gorjeta_graos_peneira()) # Fatia 3998: A peneira de graos do quintal preparava o solo das mudas.
            Grana.adicionar(ForquilhaDeGraosDoQuintal.gorjeta_forquilha_graos()) # Fatia 4003: A forquilha de graos do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeMilhoDoQuintal.gorjeta_milho_peneira()) # Fatia 4008: A peneira de milho do quintal preparava o solo das mudas.
            Grana.adicionar(ForquilhaDeMilhoDoQuintal.gorjeta_forquilha_milho()) # Fatia 4013: A forquilha de milho do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeTrigoDoQuintal.gorjeta_trigo_peneira()) # Fatia 4018: A peneira de trigo do quintal preparava o solo das mudas.
            Grana.adicionar(ForquilhaDeTrigoDoQuintal.gorjeta_forquilha_trigo()) # Fatia 4023: A forquilha de trigo do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeFeijaoDoQuintal.gorjeta_feijao_peneira()) # Fatia 4028: A peneira de feijao do quintal preparava o solo das mudas.
            Grana.adicionar(ForquilhaDeFeijaoDoQuintal.gorjeta_forquilha_feijao()) # Fatia 4033: A forquilha de feijao do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeArrozDoQuintal.gorjeta_arroz_peneira()) # Fatia 4038: A peneira de arroz do quintal preparava o solo das mudas.
            Grana.adicionar(ForquilhaDeArrozDoQuintal.gorjeta_forquilha_arroz()) # Fatia 4043: A forquilha de arroz do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeCevadaDoQuintal.gorjeta_cevada_peneira()) # Fatia 4048: A peneira de cevada do quintal preparava o solo das mudas.
            Grana.adicionar(ForquilhaDeCevadaDoQuintal.gorjeta_forquilha_cevada()) # Fatia 4053: A forquilha de cevada do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeLinhoDoQuintal.gorjeta_linho_peneira()) # Fatia 4058: A peneira de linho do quintal preparava o solo das mudas.
            Grana.adicionar(ForquilhaDeLinhoDoQuintal.gorjeta_forquilha_linho()) # Fatia 4063: A forquilha de linho do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeQuinoaDoQuintal.gorjeta_quinoa_peneira()) # Fatia 4068: A peneira de quinoa do quintal preparava o solo das mudas.
            Grana.adicionar(ForquilhaDeQuinoaDoQuintal.gorjeta_forquilha_quinoa()) # Fatia 4073: A forquilha de quinoa do quintal revolvia a terra das plantas.
            Grana.adicionar(PeneiraDeFeijaoDoQuintalLote4078.gorjeta_peneira_de_feijao_do_quintal()) # Fatia 4078: O peneira de feijao do quintal foi adicionado ao jogo.
            Grana.adicionar(ForquilhaDeQuinoaDoQuintalLote4083.gorjeta_forquilha_de_quinoa_do_quintal()) # Fatia 4083: O forquilha de quinoa do quintal foi adicionado ao jogo.
            Grana.adicionar(PeneiraDeTrigoDoQuintalLote4088.gorjeta_peneira_de_trigo_do_quintal()) # Fatia 4088: O peneira de trigo do quintal foi adicionado ao jogo.
            Grana.adicionar(ForquilhaDeLinhoDoQuintalLote4093.gorjeta_forquilha_de_linho_do_quintal()) # Fatia 4093: O forquilha de linho do quintal foi adicionado ao jogo.
            Grana.adicionar(PeneiraDeMilhoDoQuintalLote4098.gorjeta_peneira_de_milho_do_quintal()) # Fatia 4098: O peneira de milho do quintal foi adicionado ao jogo.
            Grana.adicionar(ForquilhaDeChiaDoQuintal.gorjeta_forquilha_de_chia_do_quintal()) # Fatia 4103: O forquilha de chia do quintal foi adicionado ao jogo.
            Grana.adicionar(PeneiraDeAveiaDoQuintal.gorjeta_peneira_de_aveia_do_quintal()) # Fatia 4108: O peneira de aveia do quintal foi adicionado ao jogo.
            Grana.adicionar(ForquilhaDeMilhoDoQuintalLote4113.gorjeta_forquilha_de_milho_do_quintal()) # Fatia 4113: O forquilha de milho do quintal foi adicionado ao jogo.
            Grana.adicionar(PeneiraDeCevadaDoQuintalLote4118.gorjeta_peneira_de_cevada_do_quintal()) # Fatia 4118: O peneira de cevada do quintal foi adicionado ao jogo.
            Grana.adicionar(ForquilhaDeArrozDoQuintalLote4123.gorjeta_forquilha_de_arroz_do_quintal()) # Fatia 4123: O forquilha de arroz do quintal foi adicionado ao jogo.
            Grana.adicionar(PeneiraDeQuinoaDoQuintalLote4128.gorjeta_peneira_de_quinoa_do_quintal()) # Fatia 4128: O peneira de quinoa do quintal foi adicionado ao jogo.
            Grana.adicionar(ForquilhaDeFeijaoDoQuintalLote4133.gorjeta_forquilha_de_feijao_do_quintal()) # Fatia 4133: O forquilha de feijao do quintal foi adicionado ao jogo.
            Grana.adicionar(PeneiraDeLinhoDoQuintalLote4138.gorjeta_peneira_de_linho_do_quintal()) # Fatia 4138: O peneira de linho do quintal foi adicionado ao jogo.
            Grana.adicionar(ForquilhaDeTrigoDoQuintalLote4143.gorjeta_forquilha_de_trigo_do_quintal()) # Fatia 4143: O forquilha de trigo do quintal foi adicionado ao jogo.
            Grana.adicionar(PeneiraDeAlgodaoDoQuintalLote4148.gorjeta_peneira_de_algodao_do_quintal()) # Fatia 4148: O peneira de algodao do quintal foi adicionado ao jogo.
            Grana.adicionar(ForquilhaDeMilhoDoQuintalLote4153.gorjeta_forquilha_de_milho_do_quintal()) # Fatia 4153: O forquilha de milho do quintal foi adicionado ao jogo.
            Grana.adicionar(PeneiraDeSedaDoQuintalLote4158.gorjeta_peneira_de_seda_do_quintal()) # Fatia 4158: O peneira de seda do quintal foi adicionado ao jogo.
            Grana.adicionar(ForquilhaDeCevadaDoQuintalLote4163.gorjeta_forquilha_de_cevada_do_quintal()) # Fatia 4163: O forquilha de cevada do quintal foi adicionado ao jogo.
            Grana.adicionar(PeneiraDeJutaDoQuintalLote4168.gorjeta_peneira_de_juta_do_quintal()) # Fatia 4168: O peneira de juta do quintal foi adicionado ao jogo.
            Grana.adicionar(ForquilhaDeAveiaDoQuintalLote4173.gorjeta_forquilha_de_aveia_do_quintal()) # Fatia 4173: O forquilha de aveia do quintal foi adicionado ao jogo.
            Grana.brisa += (2 if LarDoNino.tem("estufa") else 1) + AduboDoPeixeiro.brisa_extra() + VentiladorDoQuintal.brisa_extra() + VasoDeManjericao.brisa_extra() + CanteiroDaFrente.brisa_extra() + RefilDoVentilador.brisa_extra()
            Grana.sementes += 1
            Grana.sementes += BandejaDeMudas.sementes_extra()
            VizinhoDedoDuro.colheita_vista()
            estado = Estado.PRECISA_CAVAR
            _plant.scale = Vector3.ONE * 0.001
    _atualizar_prompt()

func _prologo() -> void:
    _prompt.visible = false
    _botao.visible = false
    var capa := ColorRect.new()
    capa.color = Color(0.03, 0.02, 0.05, 0.92)
    capa.set_anchors_preset(Control.PRESET_FULL_RECT)
    _hud.add_child(capa)
    var texto := Label.new()
    texto.text = "3 anos, 2 meses, 11 dias no Depósito Boa Carga Logística.\nHoje o Seu Waldo esqueceu meu nome de novo.\nE ainda descontou uma quebra de palete que nem existiu.\n\nEntao e isso: eu vou viver do gosto que eu gosto.\n\n- Nino D Scott"
    texto.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    texto.add_theme_font_size_override("font_size", 26)
    texto.set_anchors_preset(Control.PRESET_FULL_RECT)
    texto.offset_left = 60.0
    texto.offset_right = -60.0
    texto.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
    capa.add_child(texto)
    var b := Button.new()
    b.text = "LARGA O CRACHA"
    b.add_theme_font_size_override("font_size", 28)
    b.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    b.offset_top = -120.0
    b.offset_bottom = -50.0
    b.offset_left = -130.0
    b.offset_right = 130.0
    capa.add_child(b)
    await b.pressed
    capa.queue_free()
    _atualizar_prompt()
