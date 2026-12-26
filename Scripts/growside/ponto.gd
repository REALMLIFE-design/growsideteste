extends Node3D
class_name PontoFumeway

## O ponto fixo do Nino D Scott. Depois de 5 vendas na esquina e R$300,
## ele funda o proprio ponto e batiza com o nome que quiser — o padrao
## canonico e SMOKE WAY. Fundado, o ponto vende sozinho pros fregueses,
## mais caro que a esquina — e chamando mais atencao (o Calor vem depois).

const CUSTO_FUNDACAO := 300
const VENDAS_NA_RUA_MINIMO := 5
const PRECO_PONTO := 85
const INTERVALO_VENDA := 15.0
const NOME_PADRAO := "Smoke Way"

static var fundou_algum := false

var fundado := false
var nome_do_ponto := ""
var _player_perto := false
var _tick := 0.0
var _placa: Label3D
var _hud: CanvasLayer
var _prompt: Label
var _botao: Button

func _ready() -> void:
	var tenda := MeshInstance3D.new()
	var volume := BoxMesh.new()
	volume.size = Vector3(2.4, 2.2, 2.4)
	tenda.mesh = volume
	tenda.position.y = 1.1
	add_child(tenda)

	_placa = Label3D.new()
	_placa.font_size = 64
	_placa.pixel_size = 0.01
	_placa.position.y = 2.8
	_placa.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	_placa.text = ""
	add_child(_placa)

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
	_prompt.offset_top = -160.0
	_prompt.offset_bottom = -120.0
	_prompt.visible = false
	_hud.add_child(_prompt)
	_botao = Button.new()
	_botao.add_theme_font_size_override("font_size", 26)
	_botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao.offset_top = -110.0
	_botao.offset_bottom = -40.0
	_botao.offset_left = -160.0
	_botao.offset_right = 160.0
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
	if fundado:
		_prompt.text = "%s TA VENDENDO SOZINHO (R$%d a brisa)\nbolso: %s  |  brisa: %d\nEquipe: %s" % [
			nome_do_ponto.to_upper(), PRECO_PONTO, Grana.formatar(), Grana.brisa,
			Gangue.equipe_texto()]
		var proximo := Gangue.proxima_ficha()
		if proximo != "":
			var ficha: Dictionary = Gangue.FICHAS[proximo]
			_botao.text = "CONTRATAR %s (%s) - R$%d" % [
				proximo.to_upper(), ficha["papel"], ficha["custo"]]
			_botao.disabled = Grana.grana < int(ficha["custo"])
			_botao.visible = true
		else:
			_botao.visible = false
		return
	if Clientela.total_vendas < VENDAS_NA_RUA_MINIMO:
		_prompt.text = "A CIDADE AINDA NEM CONHECE TEU NOME.\nvende na esquina primeiro (%d/%d)" % [
			Clientela.total_vendas, VENDAS_NA_RUA_MINIMO]
		_botao.visible = false
		return
	if Grana.grana < CUSTO_FUNDACAO:
		_prompt.text = "FUNDAR O PONTO custa R$ %d (no bolso: %s)" % [
			CUSTO_FUNDACAO, Grana.formatar()]
		_botao.visible = false
		return
	_prompt.text = "Terreno livre. Da pra fundar teu ponto aqui."
	_botao.text = "FUNDAR O PONTO (R$ %d)" % CUSTO_FUNDACAO
	_botao.visible = true

func _interagir() -> void:
	if not _player_perto:
		return
	if fundado:
		var ficha := Gangue.proxima_ficha()
		if Gangue.contratar(ficha):
			Vinculos.subir(ficha)
		_atualizar_prompt()
		return
	if Clientela.total_vendas < VENDAS_NA_RUA_MINIMO or Grana.grana < CUSTO_FUNDACAO:
		return
	Grana.gastar(CUSTO_FUNDACAO)
	await _batizar()

func _batizar() -> void:
	_prompt.visible = false
	_botao.visible = false
	var capa := ColorRect.new()
	capa.color = Color(0.03, 0.02, 0.05, 0.92)
	capa.set_anchors_preset(Control.PRESET_FULL_RECT)
	_hud.add_child(capa)

	var texto := Label.new()
	texto.text = "O terreno e teu. Que nome o ponto vai carregar?"
	texto.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	texto.add_theme_font_size_override("font_size", 26)
	texto.set_anchors_preset(Control.PRESET_CENTER_TOP)
	texto.offset_top = 160.0
	texto.offset_bottom = 220.0
	texto.offset_left = -400.0
	texto.offset_right = 400.0
	capa.add_child(texto)

	var campo := LineEdit.new()
	campo.text = NOME_PADRAO
	campo.add_theme_font_size_override("font_size", 32)
	campo.alignment = HORIZONTAL_ALIGNMENT_CENTER
	campo.set_anchors_preset(Control.PRESET_CENTER)
	campo.offset_left = -220.0
	campo.offset_right = 220.0
	campo.offset_top = -60.0
	campo.offset_bottom = 10.0
	capa.add_child(campo)

	var b := Button.new()
	b.text = "BATIZA"
	b.add_theme_font_size_override("font_size", 28)
	b.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	b.offset_top = -140.0
	b.offset_bottom = -70.0
	b.offset_left = -120.0
	b.offset_right = 120.0
	capa.add_child(b)

	var nome := await _esperar_nome(campo, b)
	capa.queue_free()
	nome_do_ponto = nome.strip_edges()
	if nome_do_ponto.is_empty():
		nome_do_ponto = NOME_PADRAO
	fundado = true
	fundou_algum = true
	_placa.text = nome_do_ponto.to_upper()
	_atualizar_prompt()

func rebatizar_placa(nome: String) -> void:
	nome_do_ponto = nome
	if nome_do_ponto.is_empty():
		nome_do_ponto = NOME_PADRAO
	_placa.text = nome_do_ponto.to_upper()

func _esperar_nome(campo: LineEdit, botao: Button) -> String:
	var resultado := [campo.text]
	var ao_confirmar := func(): resultado[0] = campo.text
	botao.pressed.connect(ao_confirmar)
	await botao.pressed
	return resultado[0]

func _process(delta: float) -> void:
	if not fundado:
		return
	if QuedaDoPonto.assalto_ativo:
		return
	_tick += delta
	if _tick < Gangue.intervalo_venda_ponto(INTERVALO_VENDA) * LampadaDoPonto.fator_fila() * CrachaDoVendedor.fator_cracha(): # Fatia 272: o crachá acelera a fila
		return
	_tick = 0.0
	if Grana.brisa <= 0:
		return
	# Fatia 101 (Caixa de Som do Set): com a radio tocando no ponto,
	# o fregues fica mais tempo na brisa e paga 8% a mais.
	var preco := int(PRECO_PONTO * CaixaDeSomDoSet.fator())
	Grana.brisa -= 1
	Grana.adicionar(preco)
	Grana.adicionar(PlacaDoPonto.preco_extra()) # Fatia 214: a placa de neon valoriza a venda
	Grana.adicionar(CofreQueRende.juros_extra()) # Fatia 232: o cofre guardado rende juros da quebrada
	Grana.adicionar(FardamentoDoTroco.caixinha()) # Fatia 254: a farda combinada rende a caixinha de troco
	Grana.adicionar(CaixinhaDoPonto.gorjeta()) # Fatia 265: a caixinha de bombom rende gorjeta do fregues
	Grana.adicionar(GuardaChuvaDaQuebrada.bonus_chuva()) # Fatia 285: vendendo na chuva com o guarda-chuva paga a chuvinha
	Grana.adicionar(GavetaDaBanca.troco_venda()) # Fatia 304: a gaveta da banca guarda o troco de +R$11
	Grana.adicionar(CacimbaDoPonto.gorjeta_sede()) # Fatia 317: a cacimba de agua gelada paga a sede do fregues
	Grana.adicionar(LuminariaDoPonto.gorjeta_luz()) # Fatia 328: a luminaria da banca acende o precinho e rende gorjeta
	Grana.adicionar(AbrigoDoPonto.gorjeta_sombra()) # Fatia 342: o abrigo de lona rende a gorjeta da sombra
	Grana.adicionar(BancoDaCalcada.assento_fregues()) # Fatia 361: o banco da calçada rende a gorjeta do assento
	Grana.adicionar(IsqueiroDaBanca.gorjeta_chama()) # Fatia 381: o isqueiro da banca rende a gorjeta da chama firme
	Grana.adicionar(CadeiraDoPonto.gorjeta_cadeira()) # Fatia 407: a cadeira de praia rende a gorjeta do fregues confortável
	Grana.adicionar(VentiladorDaBanca.gorjeta_ventinho()) # Fatia 416: o ventilador da banca rende a gorjeta do ventinho
	Grana.adicionar(SombrinhaDaBanca.gorjeta_sombrinha()) # Fatia 423: a sombrinha da vó rende a gorjeta da sombra fresca
	Grana.adicionar(TermicaDaBanca.gorjeta_termica()) # Fatia 448: a garrafa térmica rende a gorjeta da prosa quentinha
	Grana.adicionar(AbaDaBanca.gorjeta_aba()) # Fatia 481: a aba de palha rende a gorjeta do fregues descansado
	Grana.adicionar(ToalhinhaDaBanca.gorjeta_toalhinha()) # Fatia 516: a toalhinha rende a gorjeta do freguês que senta pra conversar
	Grana.adicionar(CaixaSomDaBanca.gorjeta_caixa_som()) # Fatia 563: a caixa de som rende a gorjeta da prosa animada
	Grana.adicionar(BandeirolaDoPonto.gorjeta_bandeirola()) # Fatia 579: a bandeirola rende a alegria das bandeirinhas ao vento
	Grana.adicionar(LuminosoDoPonto.gorjeta_luminoso()) # Fatia 592: o luminoso rende o fregues que viu a luz da esquina
	Grana.adicionar(AmpolaDoPonto.gorjeta_ampola()) # Fatia 605: a ampola rende o brilho que nao deixa ninguem passar reto
	Grana.adicionar(LetreiroDoPonto.gorjeta_letreiro()) # Fatia 618: o letreiro rende o nome que brilha longe
	Grana.adicionar(NeonDoPonto.gorjeta_neon()) # Fatia 631: o neon rende a esquina que ninguem esquece
	Grana.adicionar(ToldoDoPonto.gorjeta_toldo()) # Fatia 644: o toldo rende a sombra que juntava gente
	Grana.adicionar(BancaDoPonto.gorjeta_banca()) # Fatia 657: a banca rende o horario que ninguem perdia
	Grana.adicionar(CordaDoPonto.gorjeta_corda()) # Fatia 670: a corda rende a rua que virou salao de festa
	Grana.adicionar(GavetaDoPonto.gorjeta_gaveta()) # Fatia 683: a gaveta rende o troco que nunca faltou
	Grana.adicionar(CronometroDoPonto.gorjeta_cronometro()) # Fatia 696: o cronometro rende o segundo que a banca nao perdeu
	Grana.adicionar(GuardaSolDoPonto.gorjeta_guardasol()) # Fatia 709: o guarda-sol rende a tarde que o sol não venceu
	Grana.adicionar(LequeDoPonto.gorjeta_leque()) # Fatia 722: o leque rende a fila que refrescava no sol do meio-dia
	Grana.adicionar(BanquetaDoPonto.gorjeta_banqueta()) # Fatia 735: a banqueta rende a perna descansada do fregues fiel
	Grana.adicionar(QuiosqueDoPonto.gorjeta_quiosque()) # Fatia 748: o quiosque rende a sombra que juntava clientela
	Grana.adicionar(PalhinhaDoPonto.gorjeta_palhinha()) # Fatia 761: a palhinha rende o banco que aguentava o expediente inteiro
	Grana.adicionar(VassourinhaDoPonto.gorjeta_vassourinha()) # Fatia 774: a vassourinha rende o ponto limpo que chamava clientela
	Grana.adicionar(PlantinhaDoPonto.gorjeta_plantinha()) # Fatia 787: a plantinha rende a janela verde que fazia o ponto virar casa
	Grana.adicionar(PalmeiraDoPonto.gorjeta_palmeira()) # Fatia 800: a palmeira rende o jeito de litoral na entrada
	Grana.adicionar(TapetinhoDoPonto.gorjeta_tapetinho()) # Fatia 814: o tapetinho rende o capim que recebia na entrada
	Grana.adicionar(CadeirinhaDoPonto.gorjeta_cadeirinha()) # Fatia 827: a cadeirinha rende o descanso de quem esperava a vez
	Grana.adicionar(PastelzinhoDoPonto.gorjeta_pastelzinho()) # Fatia 840: o pastelzinho rende o lanche que adiantava a fila
	Grana.adicionar(GoiabinhaDoPonto.gorjeta_goiabinha()) # Fatia 853: a goiabinha rende o mimo que o dono do ponto oferecia no muro
	Grana.adicionar(PracinhaDoPonto.gorjeta_pracinha()) # Fatia 866: a pracinha rende o lugar onde a fila do ponto sentava esperando a vez
	Grana.adicionar(CajaaDoPonto.gorjeta_cajaa()) # Fatia 879: o cajaa rende o suco amarelo que matava a sede de quem esperava a vez
	Grana.adicionar(EspinhaDoPonto.gorjeta_espinha()) # Fatia 892: a espinha rende o risco que marcava a vez de quem esperava no ponto
	Grana.adicionar(CamboaDoPonto.gorjeta_camboa()) # Fatia 905: o camboa rende a espera que guardava o peixe ate a vez chegar no ponto
	Grana.adicionar(ColmeiaDoPonto.gorjeta_colmeia()) # Fatia 918: o camboa rende a espera que guardava o peixe ate a vez chegar no ponto
	Grana.adicionar(ZangaoDoPonto.gorjeta_zangao()) # Fatia 931: o zangao rende o rodizio que furava a fila do ponto sem levantar suspeita
	Grana.adicionar(TarrafaDoPonto.gorjeta_tarrafa()) # Fatia 944: a tarrafa rende a rede que abriu leque na agua e voltou cheia de prata
	Grana.adicionar(ArgolaDoPonto.gorjeta_argola()) # Fatia 957: a argola brilhava na banca e o fregues acertava o cravo de primeira
	Grana.adicionar(BombachaDoPonto.gorjeta_bombacha()) # Fatia 970: a bombacha do guasca guardava a moeda do troco que nunca faltava no ponto
	Grana.adicionar(CangalhaDoPonto.gorjeta_cangalha()) # Fatia 983: a cangalha do burro levava o mate e a merenda do caixa e ninguem parava o ponto pro almoco
	Grana.adicionar(CurroDoPonto.gorjeta_curro()) # Fatia 996: o curro fechava o gado na hora do ponto e cada volta rendia prata
	Grana.adicionar(SorongoDoPonto.gorjeta_sorongo()) # Fatia 1009: o sorongo guardava o almoco do peao pendurado na sela e nunca faltava um bocado na comitiva
	Grana.adicionar(MataBurroDoPonto.gorjeta_mata_burro()) # Fatia 1022: o mata burro na entrada do ponto derrubava a pressa do fregues e ele ficava comprando mais um pouquinho
	Grana.adicionar(MarfimDoPonto.gorjeta_marfim()) # Fatia 1035: o bicho de marfim no balcao do ponto era brinquedo de po de rir e a crianca ficava e o pai comprava e cada visita rendia prata
	Grana.adicionar(BuleDeFerroDoPonto.gorjeta_bule_de_ferro()) # Fatia 1048: o bule de ferro do ponto nunca esfriava no fogo brando e o cafe quente prendia o fregues na porta e cada xicara rendia prata
	Grana.adicionar(CafezeiroDoPonto.gorjeta_cafezeiro()) # Fatia 1061: o cafezeiro de chapa do ponto tirava a seiva pura do po e o aroma cruzava a rua inteira e o fregues entrava sozinho e cada passada rendia prata
	Grana.adicionar(FarturaDoPonto.gorjeta_fartura()) # Fatia 1085: o cheiro de fartura do ponto subia pela ladeira e anunciava o almoco antes do sino e quem passava sentia a barriga pedir e cada cheirada rendia prata
	Grana.adicionar(RaladorDoPonto.gorjeta_ralador()) # Fatia 1098: o ralador de lata do ponto ralava o queijo por cima do prato ate a ultima farofa e o fregues pedia mais e cada ralada rendia prata
	Grana.adicionar(GarfoDoPonto.gorjeta_garfo()) # Fatia 1111: o garfo grande do ponto fincava na pipoca do almoco e erguia o pedaco inteiro de uma vez e o fregues repetia a dose e cada garfada rendia prata
	Grana.adicionar(SaleiroDoPonto.gorjeta_saleiro()) # Fatia 1124: o saleiro de vidro do ponto rodava na mesa de mao em mao e o tempero certo era conversa puxa e o prato ficava do jeito da casa e cada rodada rendia prata
	Grana.adicionar(GarrofaDoPonto.gorjeta_garrofa()) # Fatia 1134: a garrofa de azeite do ponto pingava o fio dourado sobre o feijao do prato e o toque final fazia o fregues fechar os olhos e cada pingada rendia prata
	Grana.adicionar(SolarDoPonto.gorjeta_solar()) # Fatia 1144: o solar pendurado na entrada do ponto batia no vento da tarde e o rangido do varao anunciava casa aberta e quem passava sentia o cheiro e entrava e cada ventada rendia prata
	Grana.adicionar(IsqueiroDeOuroDoPonto.gorjeta_isqueiro_de_ouro()) # Fatia 1157: o isqueiro de ouro do ponto acendia o palito de dente na beira do prato e o frego fino puxava o cheiro do cafe coado e cada fogo rendia prata
	Grana.adicionar(EspetinhoDoPonto.gorjeta_ponto()) # Fatia 1181: o espetinho de carne na brasa da frente do ponto soltava a fumaca que atravessava a rua e quem passava de barriga vazia parava o passo e pedia um com farofa e cada espeto rendia prata
	Grana.adicionar(SamburaDoPonto.gorjeta_ponto()) # Fatia 1194: a sambura de palha pendurada no gancho da parede do ponto guardava o lanche do fregues enquanto ele bebia o cafe na mesa e a marmita esperando inteira puxava outro pedido e cada sambura rendia prata
	Grana.adicionar(BroinhaDoPonto.gorjeta_ponto()) # Fatia 1207: a broinha de polvilho assada na chapa do ponto chegava quente no papel pardo e o fregues mordia o miolo fofo e ja pedia outra com o cafe e cada broinha rendia prata
	Grana.adicionar(PalhaDePalmeiraDoPonto.gorjeta_ponto()) # Fatia 1220: a palha de palmeira trançada no assento do banquinho da calçada do ponto deixava o fregues sentado fresco no sol da tarde e quem sentava confortavel puxava papo e pedia outro cafe e cada trança rendia prata
	Grana.adicionar(CinzeiroDoPonto.gorjeta_ponto()) # Fatia 1226: o cinzeiro de barro no centro da mesa do ponto recolhia as pontas do cigarrinho de palha e a mesa limpa puxava conversa comprida e outro cafe e cada ponta apagada rendia prata
	Grana.adicionar(SaleteDoPonto.gorjeta_salete()) # Fatia 1170: a salete do ponto dava a faca afiada pro churrasqueiro fatiar a costela na tábua e o retalho fino caindo no prato chamava fila na calçada e cada fatia rendia prata
	Grana.adicionar(BroaDoPonto.gorjeta_broa()) # Fatia 1073: a broa de fuba assada no forno do ponto chegava quente junto do cafe e o par nunca se separava na mesa e cada mordida rendia prata
	Clientela.vendas_na_rua += 1
	Clientela.total_vendas += 1
	if SinoDaPorta.venda_dupla() and Grana.brisa > 0:
		Grana.brisa -= 1
		Grana.adicionar(preco)
		Grana.adicionar(PlacaDoPonto.preco_extra())
		Grana.adicionar(BalcaoDeFumewayDoPonto.gorjeta_balcao()) # Fatia 1237: o balcao de madeira clara do ponto ficava de frente pro campo e a visita encostava ali pra bater papo vendo o trigo la fora e cada visita rendia prata
		Grana.adicionar(PlacaSmokeWayDoPonto.gorjeta_placa_sw()) # Fatia 1242: a placa SMOKE WAY cravejada na fachada do ponto brilhava sob o sol do campo e a visita via de longe e ja vinha sabendo o que queria e cada visita rendia prata
		Grana.adicionar(BancoDePracaDoPonto.gorjeta_banco()) # Fatia 1247: o banco de praca em frente ao ponto dava vista pro campo de trigo e a visita sentava pra esperar a vez conversando e cada visita rendia prata
		Grana.adicionar(OrelhaoDoPonto.gorjeta_orelhao()) # Fatia 1252: o orelhao na esquina do ponto tocava na hora do pao e a visita parava pra ligar pra familia e contava do cheiro da vila e cada visita rendia prata
		Grana.adicionar(BarrilDeGeloDoPonto.gorjeta_barril()) # Fatia 1257: o barril de gelo na porta do ponto esfriava as geladas a beira da calçada e a visita pegava a sua ja gelada e nao ia procurar em outro lugar e cada visita rendia prata
		Grana.adicionar(RadioDoPonto.gorjeta_radio()) # Fatia 1262: o rádio velho no balcão do ponto tocava o jogo do time no volume certo e a visita que chegava pra ouvir ficava até o apito final e cada visita rendia prata e cada visita rendia prata
		Grana.adicionar(PrateleiraDoPonto.gorjeta_prateleira()) # Fatia 1267: a prateleira de madeira na parede do ponto expunha as latinhas de requeijao e o mel da vila e a visita comprava um pote por impulso e cada visita rendia prata
		Grana.adicionar(MuralDeAvisosDoPonto.gorjeta_mural()) # Fatia 1272: o mural de cortiça na parede do ponto pregava o aviso da partida de futebol da vila e a visita liu o mural e ficava pro jogo e cada visita rendia prata
		Grana.adicionar(VentiladorDeTetoDoPonto.gorjeta_ventilador()) # Fatia 1277: o ventilador de teto com a hélice torta girava sobre as mesas do ponto e a visita sentava embaixo dele na tarde quente e ficava o dobro do tempo e cada visita rendia prata
		Grana.adicionar(QuadroDoTimeDoPonto.gorjeta_quadro()) # Fatia 1282: o quadro com a foto do time da vila de 1985 na parede do ponto puxava história antiga e a visita contava o gol que viu e não saia mais e cada visita rendia prata
		Grana.adicionar(EspiralDoPonto.gorjeta_espiral()) # Fatia 1287: o espiral verde pendurado no alpendre do ponto espantava o mosquito da tarde e a visita ficava na mesa de fora sem se coçar e cada visita rendia prata
		Grana.adicionar(LivroDeContasDoPonto.gorjeta_livro()) # Fatia 1292: o livro de contas de capa dura no balcão do ponto anotava o fiado da vila com nome e data e a visita que pagava o fiado saia de cabeça erguida e cada visita rendia prata
		Grana.adicionar(PortaBilheteDoPonto.gorjeta_bilhete()) # Fatia 1297: a portinhola de bilhetes na parede do ponto trocava recado entre a moçada da vila e a visita que lia o bilhete engraçado ficava rindo na mesa e cada visita rendia prata
		Grana.adicionar(PadeiraDoPonto.gorjeta_padeira()) # Fatia 1302: a padeira da vila deixava o pão da manhã na janela do ponto e o cheiro de pão quente puxava fila antes do sol nascer e cada visita rendia prata
		Grana.adicionar(BandeijaDoPonto.gorjeta_bandeija()) # Fatia 1307: a bandeija de alumínio no balcão do ponto servia o café com o pão juntos e a visita que recebia na bandeija se sentia cliente de casa e cada visita rendia prata
		Grana.adicionar(FerroDePassarDoPonto.gorjeta_ferro()) # Fatia 1312: o ferro de carvão no canto do ponto passava a camisa do fregues apressado e quem saia arrumado pra entrevista voltava com a boa notícia e cada visita rendia prata
		Grana.adicionar(CoadorDePanoDoPonto.gorjeta_coador()) # Fatia 1317: o coador de pano pendurado no gancho do ponto coava o café na hora e a visita que tomava o primeiro gole pedia a receita pra fazer em casa e cada visita rendia prata
		Grana.adicionar(GarrafaTermicaDoPonto.gorjeta_termica()) # Fatia 1327: a garrafa térmica listrada no balcão do ponto mantinha o café quente a tarde toda e a visita que chegava atrasada ainda bebia o café quentinho e cada visita rendia prata
		Grana.adicionar(FerroDeBarrarDoPonto.gorjeta_barrar()) # Fatia 1337: a prancha de barrar na cozinha do ponto alisava a massa do bolo da tarde e a visita que provava a massa crua pedia o pedaço assado antes e cada visita rendia prata
		Grana.adicionar(CuscuzeiraDoPonto.gorjeta_cuscuzeira()) # Fatia 1347: a cuscuzeira de alumínio no fogão do ponto soltava o vapor do cuscuz da manhã e a visita que chegava com o vapor no rosto já sentava na mesa e cada visita rendia prata
		Grana.adicionar(FormaDeBoloDoPonto.gorjeta_forma()) # Fatia 1357: a forma de bolo furada na prateleira do ponto era a mãe de todo bolo da casa e a visita que provava o pedaço da forma já pedia a receita antes de engolir e cada visita rendia prata
		Grana.adicionar(PeneiraDeCafeDoPonto.gorjeta_peneira()) # Fatia 1367: a peneira de pano na borda da caneca do ponto peneirava o pó do café da casa e a visita que tomava o café peneirado nunca mais aceitou café de máquina e cada visita rendia prata
		Grana.adicionar(ManteigueiraDoPonto.gorjeta_manteigueira()) # Fatia 1372: a manteigueira de louça na geladeira do ponto guardava a manteiga da fazenda e a visita que passava na bisnaga do pão quente fechava o café com chave de ouro e cada visita rendia prata
		Grana.adicionar(CadeiraDeBalancoDoPonto.gorjeta_balanco()) # Fatia 1377: a cadeira de balanço na varanda do ponto embalava a sesta do dono e a visita que sentava na cadeira de balanço ficava a tarde toda sem ver o tempo passar e cada visita rendia prata
		Grana.adicionar(BandejaDeQuitutesDoPonto.gorjeta_quitutes()) # Fatia 1382: a bandeja de quitutes no balcão do ponto girava com o bolo de rolo da tarde e a visita que provava cada quitute jurava que era herança de avó e cada visita rendia prata
		Grana.adicionar(CortaPapelDoPonto.gorjeta_cortapapel()) # Fatia 1387: o corta-papel de madeira na gaveta do ponto preparava o embrulho do bolo da tarde e a visita que saia com o embrulho amarrado com barbante levava a vila inteira dentro do papel e cada visita rendia prata
		Grana.adicionar(CachepoDeCrocheDoPonto.gorjeta_cachepo()) # Fatia 1392: o cachepô de crochê pendurado na janela do ponto segurava a samambaia da sogra e a visita que elogiava o crochê ouvia a história de cada ponto da linha e cada visita rendia prata
		Grana.adicionar(BorrifadorDePlantaDoPonto.gorjeta_borrifador()) # Fatia 1397: o borrifador de plástico no balcão do ponto refrescava a folha da planta da entrada e a visita que borrifava a planta já entrava na conversa com o dedo molhado e cada visita rendia prata
		Grana.adicionar(PortaGuardanapoDePanoDoPonto.gorjeta_guardapano()) # Fatia 1402: o porta-guardanapo de pano de retina no balcão do ponto embrulhava o pão na hora e a visita que levava o pão embrulhado saia com o cheiro de forno no abraço e cada visita rendia prata
		Grana.adicionar(FerrinhoDeUnhaDoPonto.gorjeta_ferrinho()) # Fatia 1407: o ferrinho de unha na caixinha do balcão do ponto arranjava o dedo do fregues apressado e a visita que saia com a unha arrumada sentia que a casa cuidava dele e cada visita rendia prata
		Grana.adicionar(TorneirinhaDaPiaDoPonto.gorjeta_torneirinha()) # Fatia 1412: a torneirinha da pia do ponto pingava a água da bica e a visita que lavava as mãos na torneirinha saia com o cheiro de sabão de coco da casa e cada visita rendia prata
		Grana.adicionar(AbreGarrafaDeBalcãoDoPonto.gorjeta_abregarrafa()) # Fatia 1417: o abre-garrafa parafusado na quina do balcão do ponto abria o refresco da tarde num único gesto e a visita que ouvia o click da tampa já puxava a cadeira e cada visita rendia prata
		Grana.adicionar(MolduraDoBalcaoDoPonto.gorjeta_moldura()) # Fatia 1422: a moldura de foto na parede do ponto guardava a retrato da fundação da casa e a visita que olhava a moldura ouvia a história do primeiro café servido e cada visita rendia prata
		Grana.adicionar(FiltroDeCaféDoBalcãoDoPonto.gorjeta_filtrocafe()) # Fatia 1427: o filtro de pano pendurado na borda do balcão do ponto passava o café do dia inteiro e a visita que cheirava o pano molhado já puxava a cadeira e cada visita rendia prata
		Grana.adicionar(CaixaRegistradoraDoPonto.gorjeta_caixareg()) # Fatia 1432: a caixa registradora antiga do ponto cantava a gaveta com um ding e a visita que ouvia o ding lembrava da padaria da infância e cada visita rendia prata
		Grana.adicionar(PortaGuardanapoDoPonto.gorjeta_guardanapo()) # Fatia 1437: o porta-guardanapo de lata no balcão do ponto nunca ficava vazio e a visita que pegava o guardanapo dobrava em barquinho e deixava na mesa e cada visita rendia prata
		Grana.adicionar(VitrineDeBoloDoPonto.gorjeta_vitrinebolo()) # Fatia 1442: a vitrine de bolo na entrada do ponto mostrava a fatia do dia e a visita que olhava a vitrine já apontava com o dedo antes de pedir e cada visita rendia prata
		Grana.adicionar(LivrinhoDeReceitaDoPonto.gorjeta_livrereceita()) # Fatia 1447: o livrinho de receita encardido no balcão do ponto guardava o segredo do bolo e a visita que folheava o livrinho saía com uma receita anotada no guardanapo e cada visita rendia prata
		Grana.adicionar(PrateleiraDePoteDoPonto.gorjeta_pratelepote()) # Fatia 1452: a prateleira de pote de vidro na parede do ponto mostrava o doce da semana e a visita que apontava o pote levava o doce enrolado em papel manteiga e cada visita rendia prata
		Grana.adicionar(CaixaDeBiscoitoDoPonto.gorjeta_caixabiscoito()) # Fatia 1457: a caixa de biscoito amassada no balcão do ponto guardava o sequilho da tarde e a visita que abria a caixa comia dois biscoitos e pedia o café sem açúcar e cada visita rendia prata
		Grana.adicionar(MoedorDeCaféDoPonto.gorjeta_moedorcafe()) # Fatia 1462: o moedor de café manivela na parede do ponto moía o grão da semana e a visita que girava a manivela saía com o pó quente e o cheiro preso na roupa e cada visita rendia prata
		Grana.adicionar(FiltroDeÁguaDoPonto.gorjeta_filtroagua()) # Fatia 1467: o filtro de barro na quina do balcão do ponto deixava a água gelada da vila e a visita que bebia a água do filtro pedia outra dose de bolo junto e cada visita rendia prata
		Grana.adicionar(CaixaDeFeijãoDoPonto.gorjeta_caixafeijao()) # Fatia 1472: a caixa de feijão no fundo do ponto media a feijão do dia da feira e a visita que comprava o quilo da caixa levava o feijão em saquinho de papel amarrado com cipó e cada visita rendia prata
		Grana.adicionar(CampainhaDoPonto.gorjeta_campainha()) # Fatia 1477: a campainha de sino na porta do ponto avisava a chegada e a visita que puxava a campainha entrava com o sino tocando e o dono já preparava o café e cada visita rendia prata
		Grana.adicionar(BalcãoDeMadeiraDoPonto.gorjeta_balcaomadeira()) # Fatia 1482: o balcão de madeira lisa do ponto levava décadas de cotovelo e a visita que apoiava o cotovelo no balcão sentia a madeira gasta de tanto freguês e cada visita rendia prata
		Grana.adicionar(CadernetaDoFreguêsDoPonto.gorjeta_caderneta()) # Fatia 1487: a caderneta de capa dura do ponto anotava o fiado do mês e a visita que pedia pra anotar na caderneta já voltava no fim do mês pagar com juro de café e cada visita rendia prata
		Grana.adicionar(GarrafeiraDoPonto.gorjeta_garrafeira()) # Fatia 1492: a garrafeira atrás do balcão do ponto guardava o litro do freguês de sempre e a visita que enchia o litro na garrafeira pagava o refresco do mês e cada visita rendia prata
		Grana.adicionar(NinhoDePássaroDoPonto.gorjeta_ninho()) # Fatia 1497: o ninho no beiral do ponto virou endereço do bem-te-vi e a visita que ouvia o bem-te-vi cantando no ninho dizia que era sinal de dia bom e cada visita rendia prata
		Grana.adicionar(CaixaDeFósforoDoPonto.gorjeta_caixafosforo()) # Fatia 1502: a caixa de fósforo gigante no balcão do ponto vendia o palito da semana e a visita que comprava a caixa acendia o fogão do almoço com o fósforo do ponto e cada visita rendia prata
		Grana.adicionar(PortaVassouraDoPonto.gorjeta_portavassoura()) # Fatia 1507: o porta-vassoura atrás da porta do ponto guardava a vassoura do fim de tarde e a visita que via a vassoura de pé sabia que a casa tava sempre varrida e cada visita rendia prata
		Grana.adicionar(PesaDeBalançaDoPonto.gorjeta_pesabalanca()) # Fatia 1512: o peso de ferro da balança do ponto media a confiança do troco e a visita que via o peso na balança já sabia que o quilo do ponto não enganava ninguém e cada visita rendia prata
		Grana.adicionar(CalendárioDeParedeDoPonto.gorjeta_calendarioponto()) # Fatia 1517: o calendário de parede do ponto virava o tempo da freguesia e a visita que olhava o calendário já marcava a próxima feira e cada visita rendia prata
		Grana.adicionar(LampiãoDoPonto.gorjeta_lampiaoponto()) # Fatia 1522: o lampião de vidro na porta do ponto clareava a chegada do fim de tarde e a visita que chegava na luz do lampião já entrava pra conversar e cada visita rendia prata
		Grana.adicionar(BandejaDeBalcãoDoPonto.gorjeta_bandejabalcao()) # Fatia 1527: a bandeja de balcão do ponto circulava o troco da tarde e a visita que pagava na bandeja elogiava a atenção do caixa e cada visita rendia prata
		Grana.adicionar(PrateleiraDeVidroDoPonto.gorjeta_prateleiravidro()) # Fatia 1532: a prateleira de vidro do ponto expunha as novidades da semana e a visita que olhava a prateleira pedia pra ver de perto e cada visita rendia prata
		Grana.adicionar(AbajurDeBalcãoDoPonto.gorjeta_abajurbalcao()) # Fatia 1537: o abajur de balcão do ponto amarelava a luz da hora do fecho e a visita que fechava a compra no abajur demorava mais na conversa e cada visita rendia prata
		Grana.adicionar(MáquinaDeCartãoDoPonto.gorjeta_maquinacartao()) # Fatia 1542: a máquina de cartão do ponto aproximava o freguês que andava sem trocado e a visita que passava o cartão voltava na próxima semana e cada visita rendia prata
		Grana.adicionar(MáquinaDeCosturaDoPonto.gorjeta_maquinacostura()) # Fatia 1547: a máquina de costura do ponto remendava a barra do freguês apressado e a visita que levava o remendo voltava pra contar do casamento da filha e cada visita rendia prata
		Grana.adicionar(CabideDeCasacosDoPonto.gorjeta_cabide()) # Fatia 1552: o cabide de casacos do ponto recebia o agasalho do frio da manhã e a visita que pendurava o casaco ficava mais tempo na loja e cada visita rendia prata
		Grana.adicionar(CaixaDePapelDePresenteDoPonto.gorjeta_papelpresente()) # Fatia 1557: a caixa de papel de presente do ponto embrulhava a lembrança do aniversário e a visita que saía com o pacote voltava no próximo aniversário e cada visita rendia prata
		Grana.adicionar(LivroDeCaixaDoPonto.gorjeta_livrocaixa()) # Fatia 1562: o livro de caixa do ponto anotava o movimento da semana e a visita que via a caneta anotando confiava no preço da casa e cada visita rendia prata
		Grana.adicionar(EspelhoDeProvadorDoPonto.gorjeta_provador()) # Fatia 1567: o espelho de provador do ponto recebia a prova da roupa do sábado e a visita que se olhava no espelho saía da loja com o vestido da festa e cada visita rendia prata
		Grana.adicionar(MáquinaDeDatilografiaDoPonto.gorjeta_datilografia()) # Fatia 1572: a máquina de datilografia do ponto digitava a nota do pedido da semana e a visita que ouvia o toque das teclas confiava no pedido anotado e cada visita rendia prata
		Grana.adicionar(EstanteDeSapatoDoPonto.gorjeta_sapato()) # Fatia 1577: a estante de sapato do ponto expunha a novidade da semana em pé de vitrine e a visita que provava o sapato da estante saía com a caixa na mão e cada visita rendia prata
		Grana.adicionar(TabelaDePreçosDoPonto.gorjeta_precos()) # Fatia 1582: a tabela de preços do ponto esclarecia o valor de cada mercadoria da casa e a visita que lia a tabela fechava a compra sem tatear o troco e cada visita rendia prata
		Grana.adicionar(GavetaDeTrocoDoPonto.gorjeta_gaveta()) # Fatia 1587: a gaveta de troco do ponto guardava a moeda do dia de feira e a visita que ouvia a gaveta abrir fechava a compra na hora e cada visita rendia prata
		Grana.adicionar(CestaDeComprasDoPonto.gorjeta_cesta()) # Fatia 1592: a cesta de compras do ponto circulava de mão em mão na correria do sábado e a visita que enchia a cesta conferia a lista da dona de casa e cada visita rendia prata
		Grana.adicionar(BalançaDeFeiraDoPonto.gorjeta_balanca()) # Fatia 1597: a balança de feira do ponto pesava o quilo do quiabo da manhã e a visita que via o ponteiro parado confiava na pesagem da casa e cada visita rendia prata
		Grana.adicionar(GeladeiraDeBebidaDoPonto.gorjeta_geladeira()) # Fatia 1602: a geladeira de bebida do ponto cantava o motor da tarde cheia de refresco e a visita que abria a geladeira escolhia o refresco mais frio e cada visita rendia prata
		Grana.adicionar(CadernetaDoPonto.gorjeta_caderneta()) # Fatia 1607: a caderneta do ponto anotava a fiado da vizinha da rua de cima e a visita que pagava a caderneta entrava de cabeça erguida no sábado e cada visita rendia prata
		Grana.adicionar(CaixaDeIsoporDoPonto.gorjeta_isopor()) # Fatia 1612: a caixa de isopor do ponto guardava o gelo do peixe da madrugada e a visita que comprava da caixa garantia o almoço de domingo e cada visita rendia prata
		Grana.adicionar(VassouraDoPonto.gorjeta_vassoura()) # Fatia 1617: a vassoura do ponto varria a poeira da calçada antes da abertura e a visita que chegava cedo via a vassoura trabalhando e já entrava confiando e cada visita rendia prata
		Grana.adicionar(SacaDeArrozDoPonto.gorjeta_arroz()) # Fatia 1622: a saca de arroz do ponto esperava a semana de vendas empilhada no depósito e a visita que levava a saca inteira ganhava o desconto do mês e cada visita rendia prata
		Grana.adicionar(EsteiraDoPonto.gorjeta_esteira()) # Fatia 1627: a esteira do ponto estendia o tecido da barraca na porta da loja e a visita que via a esteira estendida já sabia que a novidade chegou e cada visita rendia prata
		Grana.adicionar(BalcãoDeFriosDoPonto.gorjeta_frios()) # Fatia 1632: o balcão de frios do ponto guardava o queijo e a presunto da vidraça gelada e a visita que pedia a fatia do balcão levava o lanche da merenda e cada visita rendia prata
		Grana.adicionar(EtiquetaDoPonto.gorjeta_etiqueta()) # Fatia 1637: a etiqueta do ponto marcava o preço do lápis na prateleira e a visita que lia a etiqueta conferia o troco na hora da compra e cada visita rendia prata
		Grana.adicionar(FardoDoPonto.gorjeta_fardo()) # Fatia 1642: o fardo do ponto chegava do caminhão da distribuidora no fundo da loja e a visita que via o fardo abrir sabia que a mercadoria nova chegou e cada visita rendia prata
		Grana.adicionar(EspelhoDoPonto.gorjeta_espelho()) # Fatia 1647: o espelho do ponto devolvia o chapéu do freguês da porta da loja e a visita que se olhava no espelho do ponto saia arrumado pra rua e cada visita rendia prata
		Grana.adicionar(VidroDeDoceDoPonto.gorjeta_vidrodoce()) # Fatia 1652: o vidro de doce do ponto guardava a bala e a pirulito do balcão e a visita que apontava o vidro de doce comprava a guloseima da saída da escola e cada visita rendia prata
		Grana.adicionar(SacolaDoPonto.gorjeta_sacola()) # Fatia 1657: a sacola do ponto embrulhava a compra da semana no papel do anúncio e a visita que levava a sacola do ponto saia com o pedido inteiro na mão e cada visita rendia prata
		Grana.adicionar(RevistaDoPonto.gorjeta_revista()) # Fatia 1662: a revista do ponto circulava a semana na banca da porta da loja e a visita que folheava a revista do ponto atrasava a compra no fofoca da capa e cada visita rendia prata
		Grana.adicionar(ToldoListradoDoPonto.gorjeta_toldolistrado()) # Fatia 1667: o toldo listrado do ponto sombreava a vitrine no sol da hora do almoço e a visita que parava no toldo listrado do ponto olhava a vitrine com calma e cada visita rendia prata
		Grana.adicionar(SacolinhaDoPonto.gorjeta_sacolinha()) # Fatia 1672: a sacolinha do ponto carregava o troco do dia até o cofre do caixa e a visita que esperava a sacolinha do ponto conferia o recado na nota e cada visita rendia prata
		Grana.adicionar(PanoDoPonto.gorjeta_pano()) # Fatia 1677: o pano do ponto limpava o vidro da vitrine na virada do dia e a visita que via o pano do ponto passar sabia que a loja abria impecável e cada visita rendia prata
		Grana.adicionar(RoloDoPonto.gorjeta_rolo()) # Fatia 1682: o rolo do ponto imprimia a nota da compra atrás do balcão e a visita que esperava o rolo do ponto conferia o pedido na hora e cada visita rendia prata
		Grana.adicionar(MoedaDoPonto.gorjeta_moeda()) # Fatia 1687: a moeda do ponto girava na lata do troco atrás do balcão e a visita que ouvia a moeda do ponto cantar saía com o troco certo e cada visita rendia prata
		Grana.adicionar(VitrolaDoPonto.gorjeta_vitrola()) # Fatia 1692: a vitrola do ponto tocava o disco da tarde na vitrine da loja e a visita que parava pra ouvir a vitrola do ponto ficava mais tempo na compra e cada visita rendia prata
		Grana.adicionar(ToldoDobradoDoPonto.gorjeta_toldodobrado()) # Fatia 1697: o toldo dobrado do ponto guardava o fim de tarde fechado junto à porta e a visita que chegava com o toldo dobrado do ponto já sabia que a loja fechava e cada visita rendia prata
		Grana.adicionar(BilheteDoPonto.gorjeta_bilhete()) # Fatia 1702: o bilhete do ponto sorteava o brinde da semana na gaveta do caixa e a visita que tirava o bilhete do ponto saía com o prêmio da loja e cada visita rendia prata
		Grana.adicionar(VitrineDoPonto.gorjeta_vitrine()) # Fatia 1707: a vitrine do ponto mostrava a novidade da semana na vidraça da frente e a visita que parava na vitrine do ponto entrava pra conferir de perto e cada visita rendia prata
		Grana.adicionar(PeseiroDoPonto.gorjeta_peseiro()) # Fatia 1712: o peseiro do ponto pesava o quilo justo da banca de frutas e a visita que confiava no peseiro do ponto voltava toda semana e cada visita rendia prata
		Grana.adicionar(ToldoBrancoDoPonto.gorjeta_toldobranco()) # Fatia 1717: o toldo branco do ponto enxergava de longe na curva da avenida e a visita que achava o toldo branco do ponto nunca mais esquecia o endereço e cada visita rendia prata
		Grana.adicionar(VitrolaDeMoedaDoPonto.gorjeta_vitrolamoeda()) # Fatia 1722: a vitrola de moeda do ponto tocava a música do fregues no canto da loja e a visita que ponia a moeda na vitrola de moeda do ponto esperava a fila cantando e cada visita rendia prata
		Grana.adicionar(ToldoDeLonaDoPonto.gorjeta_toldolona()) # Fatia 1727: o toldo de lona do ponto estalava no vento da tarde da calçada e a visita que parava sob o toldo de lona do ponto descansava o saco da compra e cada visita rendia prata
		Grana.adicionar(JornalDoPonto.gorjeta_jornal()) # Fatia 1732: o jornal do ponto abria a conversa da fila na banca da entrada e a visita que folheava o jornal do ponto chegava sabendo o preço do café e cada visita rendia prata
		Grana.adicionar(CalendarioDoPonto.gorjeta_calendario()) # Fatia 1737: o calendário do ponto riscava os dias bons de venda atrás do balcão e a visita que via o calendário do ponto cheio de risquinho sabia que a loja ia bem e cada visita rendia prata
		Grana.adicionar(EstanteDoPonto.gorjeta_estante()) # Fatia 1742: a estante do ponto organizava o estoque da semana no fundo da loja e a visita que pedia da estante do ponto recebia o pacote do fundo novo e cada visita rendia prata
		Grana.adicionar(RelogioDoPonto.gorjeta_relogio()) # Fatia 1747: o relógio do ponto marcava a hora do almoço na parede da loja e a visita que conferia o relógio do ponto voltava no mesmo horário no dia seguinte e cada visita rendia prata
		Grana.adicionar(VentiladorDoPonto.gorjeta_ventilador()) # Fatia 1752: o ventilador do ponto espalhava o ar na fila do caixa e a visita que esperava sob o ventilador do ponto ficava mais tempo olhando a vitrine e cada visita rendia prata
		Grana.adicionar(CortinaDoPonto.gorjeta_cortina()) # Fatia 1757: a cortina do ponto abria a vitrine logo cedo e a visita que via a cortina do ponto aberta entrava pra olhar as novidades e cada visita rendia prata
		Grana.adicionar(CapachoDoPonto.gorjeta_capacho()) # Fatia 1762: o capacho do ponto recebia o cliente com o bom dia bordado na porta e a visita que pisava o capacho do ponto saía com o dia mais leve e cada visita rendia prata
		Grana.adicionar(BrindeDoPonto.gorjeta_brinde()) # Fatia 1767: o brinde do ponto saía de graça na compra da semana e a visita que ganhava o brinde do ponto voltava com a vizinha no outro dia e cada visita rendia prata
		Grana.adicionar(FitaDoPonto.gorjeta_fita()) # Fatia 1772: a fita do ponto embrulhava o presente do fregues na esteira do balcão e a visita que levava a fita do ponto voltava no aniversário do filho e cada visita rendia prata
		Grana.adicionar(EmbalagemDoPonto.gorjeta_embalagem()) # Fatia 1777: a embalagem do ponto caprichava o papel de seda na caixa e a visita que saía com a embalagem do ponto já voltava com o presente do outro e cada visita rendia prata
		Grana.adicionar(PortinhaDoPonto.gorjeta_portinha()) # Fatia 1782: a portinha do ponto tocava a campainha antiga na entrada e a visita que abria a portinha do ponto era recebida pelo nome e cada visita rendia prata
		Grana.adicionar(MapaDoPonto.gorjeta_mapa()) # Fatia 1787: o mapa do ponto pendurava atrás do balcão com os borrões dos endereços e a visita que conferia o mapa do ponto saía com o endereço certo na mão e cada visita rendia prata
		Grana.adicionar(CabideDoPonto.gorjeta_cabide()) # Fatia 1792: o cabide do ponto guardava o guarda-chuva do fregues na entrada e a visita que pendurava no cabide do ponto ficava à vontade pra olhar e cada visita rendia prata
		Grana.adicionar(MostruarioDoPonto.gorjeta_mostruario()) # Fatia 1797: o mostruário do ponto renovava a vitrine na primeira segunda do mês e a visita que olhava o mostruário do ponto voltava pro lançamento e cada visita rendia prata
		Grana.adicionar(BalcaoDoPonto.gorjeta_balcao()) # Fatia 1802: o balcão do ponto recebia a conversa do dia na fila do caixa e a visita que esperava no balcão do ponto saía com a fofoca da semana e cada visita rendia prata
		Grana.adicionar(CaixaDoPonto.gorjeta_caixa()) # Fatia 1807: a caixa do ponto cantava o troco certo na gaveta antiga e a visita que pagava na caixa do ponto saía com o troco contado em voz alta e cada visita rendia prata
		Grana.adicionar(ManequimDoPonto.gorjeta_manequim()) # Fatia 1812: o manequim do ponto vestia a roupa nova na janela da loja e a visita que parava no manequim do ponto entrava pra provar a peça e cada visita rendia prata
		Grana.adicionar(AdesivoDoPonto.gorjeta_adesivo()) # Fatia 1817: o adesivo do ponto colava o selo da casa no saco da compra e a visita que ganhava o adesivo do ponto espalhava a marca na porta do carro e cada visita rendia prata
		Grana.adicionar(AraraDoPonto.gorjeta_arara()) # Fatia 1822: a arara do ponto girava a promoção da semana no meio da loja e a visita que garimpava na arara do ponto saía com a peça do fim da pilha e cada visita rendia prata
		Grana.adicionar(MontraDoPonto.gorjeta_montra()) # Fatia 1827: a montra do ponto empilhava as novidades na janela de vidro e a visita que espiava a montra do ponto já entrava com o pacote na mão e cada visita rendia prata
		Grana.adicionar(SacoleDoPonto.gorjeta_sacole()) # Fatia 1837: o sacolé do ponto congelava no freezer da porta pro calor da tarde e a molecada que comprava o sacolé do ponto mordia o saquinho na calçada e cada visita rendia prata
		Grana.adicionar(FileteDoPonto.gorjeta_filete()) # Fatia 1847: o filete do ponto emoldurava a foto da família atrás do balcão e a visita que elogiava o filete do ponto ouvia a história inteira da foto e cada visita rendia prata
		Grana.adicionar(CorrenteDaPortaDoPonto.gorjeta_corrente()) # Fatia 1857: a corrente da porta do ponto rangia antes mesmo de o cliente entrar e a visita que ouvia a corrente da porta do ponto já pedia o de sempre e cada visita rendia prata
		Grana.adicionar(VelaDoPonto.gorjeta_vela()) # Fatia 1867: a vela do ponto acendia no balcão quando a luz caía na rua e a visita que chegava no escuro da vela do ponto encontrava o caixa aberto na lanterna e cada visita rendia prata
		Grana.adicionar(EspelhoRedondoDoPonto.gorjeta_espelhorredondo()) # Fatia 1877: o espelho redondo do ponto ficava atrás do caixa mostrando a rua inteira e a visita que se olhava no espelho redondo do ponto conferia o penteado antes de pagar e cada visita rendia prata
		Grana.adicionar(GavetaDoMovelDoPonto.gorjeta_gavetamovel()) # Fatia 1882: a gaveta do móvel do ponto guardava as fichas do freguês antigo no fundo do balcão e a visita que ouvia a gaveta do móvel do ponto já sabia que era dia de fiado e cada visita rendia prata
		Grana.adicionar(RelogioDeParedeDoPonto.gorjeta_relogioparede()) # Fatia 1887: o relógio de parede do ponto atrasava cinco minutos todo mês na parede do caixa e a visita que conferia o relógio de parede do ponto chegava sempre no horário certo da régua e cada visita rendia prata
		Grana.adicionar(QuintalDaFrenteDoPonto.gorjeta_quintalfrente()) # Fatia 1892: o quintal da frente do ponto guardava a bicicleta do entregador sob o toldo da entrada e a visita que passava pelo quintal da frente do ponto já ouvia o rádio da loja e cada visita rendia prata
		Grana.adicionar(RedeDeDescansoDoFundoDoPonto.gorjeta_redefundo()) # Fatia 1897: a rede de descanso do fundo do ponto estendia atrás da porta dos fundos pro cochilo do almoço e a visita que testava a rede de descanso do fundo do ponto só acordava depois da tarde e cada visita rendia prata
		Grana.adicionar(BicicletaDoEntregadorDoPonto.gorjeta_bicicletaentregador()) # Fatia 1907: a bicicleta do entregador do ponto esperava encostada no toldo com a cestinha cheia de encomendas e a visita que via a bicicleta do entregador do ponto já sabia que a rua rendia corrida e cada visita rendia prata
		Grana.adicionar(BalaDeMentaDoPonto.gorjeta_balamenta()) # Fatia 1912: a bala de menta do ponto ficava no vidrinho do caixa pra esperar a fila andar e a visita que recebia a bala de menta do ponto saía com a conversa fresca na boca e cada visita rendia prata
		Grana.adicionar(LampiaoDaPortaDoPonto.gorjeta_lampiaoporta()) # Fatia 1917: o lampião da porta do ponto acendia antes da primeira encomenda da manhã e a visita que chegava sob o lampião da porta do ponto já entrava com o recado do bairro e cada visita rendia prata
		Grana.adicionar(CaixaDeFricasseDoPonto.gorjeta_fricasse()) # Fatia 1927: a caixa de fricasse do ponto viajava do galinheiro pro balcão da marmita da quinta e a visita que comprava da caixa de fricasse do ponto levava o pão pra molhar em casa e cada visita rendia prata
		Grana.adicionar(FichaDoCaixaDoPonto.gorjeta_fichacaixa()) # Fatia 1932: a ficha do caixa do ponto circulava de mão em mão fiado dentro do bairro e a visita que entregava a ficha do caixa do ponto liquidava a dívida com aperto de mão e cada visita rendia prata
		Grana.adicionar(VendedorDeGeloDoPonto.gorjeta_vendogelo()) # Fatia 1937: o vendedor de gelo do ponto chegava de caminhão antes do sol fechar a caixa e a visita que comprava do vendedor de gelo do ponto levava o saco no ombro contando o caminho e cada visita rendia prata
		Grana.adicionar(SacolaDeComprasDoPonto.gorjeta_sacolacompras()) # Fatia 1942: a sacola de compras do ponto carregava o enxoval da semana no cabo trançado e a visita que levava a sacola de compras do ponto voltava com o pão pra fora do braço e cada visita rendia prata
		Grana.adicionar(JornalDaManhaDoPonto.gorjeta_jornalmanha()) # Fatia 1947: o jornal da manhã do ponto chegava dobrado com o pão na sacola da banca e a visita que lia o jornal da manhã do ponto comentava a manchete antes do café e cada visita rendia prata
		Grana.adicionar(CalculadoraDoCaixaDoPonto.gorjeta_calculadoracaixa()) # Fatia 1952: a calculadora do caixa do ponto estalava os números do fechar da noite no balcão do caixa e a visita que ouvia a calculadora do caixa do ponto esperava o troco sem correria e cada visita rendia prata
		Grana.adicionar(BandejaDeMoedasDoPonto.gorjeta_bandejamoedas()) # Fatia 1957: a bandeja de moedas do ponto guardava o troco do dia com o tilintar do fim da tarde e o fregues que recebia o troco na bandeja de moedas do ponto contava a prata duas vezes com confianca e cada visita rendia prata
		Grana.adicionar(ClipeDeBilheteDoPonto.gorjeta_clipebilhete()) # Fatia 1962: o clipe de bilhete do ponto prendia os recados do dia na borda do balcao e a visita que lia o clipe de bilhete do ponto nao esquecia o compromisso da semana e cada visita rendia prata
		Grana.adicionar(BalcaoDeMarmoreDoPonto.gorjeta_balcaomarmore()) # Fatia 1967: o balcao de marmore do ponto refrescava o copo da tarde com a pedra fria de sempre e o fregues que encostava o cotovelo no balcao de marmore do ponto ficava no papo ate o giradisco pedir pausa e cada visita rendia prata
		Grana.adicionar(LuminariaDoCaixaDoPonto.gorjeta_luminariacaixa()) # Fatia 1972: a luminaria do caixa do ponto iluminava o caderno das contas com a luz quente do abajure e a visita que pagava na luminaria do caixa do ponto via o troco cair direito e cada visita rendia prata
		Grana.adicionar(TorneiraDaBancadaDoPonto.gorjeta_torneirabancada()) # Fatia 1977: a torneira da bancada do ponto vertia a agua limpa no ralo da cozinha com o gotejar de sempre e a visita que lavou a mao na torneira da bancada do ponto voltou pra mesa cheiro de sabao e cada visita rendia prata
		Grana.adicionar(CadeiraDePalhaDoPonto.gorjeta_cadeirapalha()) # Fatia 1982: a cadeira de palha do ponto cedia o peso do fregues com o estalo trançado de sempre e a visita que sentou na cadeira de palha do ponto ficou pro cafe da sobremesa e cada visita rendia prata
		Grana.adicionar(LixeiraDoCorredorDoPonto.gorjeta_lixeiracorredor()) # Fatia 1987: a lixeira do corredor do ponto recebia o guardanapo do balcão com a tampa que fazia o claque e o fregues que acertou a lixeira do corredor do ponto ganhou o elogio do caixa e cada visita rendia prata
		Grana.adicionar(PortaChavesDoPonto.gorjeta_portachaves()) # Fatia 1992: o porta chaves do ponto pendurava o molho do fundo com o gancho de cortiça e a visita que devolveu o molde no porta chaves do ponto ganhou a confiança do dono e cada visita rendia prata
		Grana.adicionar(CampainhaDaPortaDoPonto.gorjeta_campainhaporta()) # Fatia 1997: a campainha da porta do ponto tocava o timbre do vidro quando a sineta girava e a visita que entrou pela campainha da porta do ponto foi recebida com o bom dia do dono e cada visita rendia prata
		Grana.adicionar(CalendarioDaParedeDoPonto.gorjeta_calendarioparede()) # Fatia 2002: o calendario da parede do ponto marcava a data das contas com o risco da caneta esferográfica e a visita que olhou o calendario da parede do ponto lembrou o vencimento do mês e cada visita rendia prata
		Grana.adicionar(CabideDoFundoDoPonto.gorjeta_cabidefundo()) # Fatia 2007: o cabide do fundo do ponto guardou o paletó do fregues apressado com o gancho de cortiça e a visita que pendurou no cabide do fundo do ponto comeu tranquilo sem segurar o casaco e cada visita rendia prata
		Grana.adicionar(ArmarioDeFundoDoPonto.gorjeta_armariofundo()) # Fatia 2012: o armario de fundo do ponto guardou a louça da festa com o trinco que range de sempre e a visita que abriu o armario de fundo do ponto achou a xícara pintada da vovó e cada visita rendia prata
		Grana.adicionar(PrateleiraDeEspeciasDoPonto.gorjeta_prateleiraespecias()) # Fatia 2017: a prateleira de especiarias do ponto guardou o cheiro da cozinha com os potinhos etiquetados de sempre e a visita que farejou a prateleira de especiarias do ponto e cada visita rendia prata
		Grana.adicionar(SinetaDoBalcaoDoPonto.gorjeta_sinetabalcao()) # Fatia 2022: a sineta do balcao do ponto tocou na entrada do fregues com o badalo limpo de sempre e a visita que chamou a sineta do balcao do ponto e cada visita rendia prata
		Grana.adicionar(QuadroDeAniversarioDoPonto.gorjeta_quadroaniversario()) # Fatia 2027: o quadro de aniversario do ponto lembrou a data dos fregueses fiéis com as canetinhas de sempre e a visita que se achou no quadro de aniversario do ponto e cada visita rendia prata
		Grana.adicionar(CumbucaDaBancadaDoPonto.gorjeta_cumbucabancada()) # Fatia 2032: a cumbuca da bancada do ponto guardou o troco do dia com o barro cozido de sempre e a visita que tirou o doce da cumbuca da bancada do ponto e cada visita rendia prata
		Grana.adicionar(GanchoDeDuasDoPonto.gorjeta_ganchoduas()) # Fatia 2037: o gancho de duas do ponto segurou o casaco do fregues apressado com o ferro retocado de sempre e a visita que pendurou o casaco no gancho de duas do ponto e cada visita rendia prata
		Grana.adicionar(LampiaoDaVarandaDoPonto.gorjeta_lampiaovaranda()) # Fatia 2042: o lampiao da varanda do ponto vigiou a porta até o fechamento com o vidro empoeirado de sempre e a visita que esperou o ponto sob o lampiao da varanda do ponto e cada visita rendia prata
		Grana.adicionar(TotemDoCabideDoPonto.gorjeta_totemcabide()) # Fatia 2047: o totem do cabide do ponto anunciou o prato do dia com as letras pintadas de sempre e a visita que leu o totem do cabide do ponto na porta e cada visita rendia prata
		Grana.adicionar(ChaleiraDaVarandaDoPonto.gorjeta_chaleiravaranda()) # Fatia 2052: a chaleira da varanda do ponto assobiou no fogo manso da manhã com o fundo fuliginoso de sempre e a visita que esperou o café na chaleira da varanda do ponto e cada visita rendia prata
		Grana.adicionar(EstatuaDoTrovadorDoPonto.gorjeta_estatuatrovador()) # Fatia 2057: a estatua do trovador do ponto vigiou a calçada da porta com o gesso rachado de sempre e a visita que tirou foto com a estatua do trovador do ponto e cada visita rendia prata
		Grana.adicionar(GrampeadorDoCadernoDoPonto.gorjeta_grampeadorcaderno()) # Fatia 2062: o grampeador do caderno do ponto prendeu as notas do mês com o estalo surrado de sempre e a visita que pediu a nota presa pelo grampeador do caderno do ponto e cada visita rendia prata
		QuadroDeAvisosDoPonto.gorjeta_quadavisos()
		LataDeLeiteDoPonto.gorjeta_lataleite()
		BilheteDeEncomendaDoPonto.gorjeta_bilencomenda()
		EtiquetaDePrecoDoPonto.gorjeta_etiqpreco()
		SacolaDePanoDoPonto.gorjeta_sacolapano()
		PacotinhoDeBalaDoPonto.gorjeta_pacbala()
		FitaMetricaDoPonto.gorjeta_fitametrica()
		TocaDiscoDoPonto.gorjeta_tocadiusco()
		PenteDeCabeloDoPonto.gorjeta_pentecab()
		ApitoDoPonto.gorjeta_apitoponto()
		SacolaDeCompraDoPonto.gorjeta_sacolacomp()
		PortaDosFundosDoPonto.gorjeta_portafundos()
		RegistroDeClientesDoPonto.gorjeta_regcli()
		ToalhaDaPortaDoPonto.gorjeta_toalhaporta()
		CadernoDeContaDoPonto.gorjeta_cadernoconta()
		GeladeiraDeCervejaDoPonto.gorjeta_geloerveja()
		OfertaDoDiaDoPonto.gorjeta_ofertadia()
		PesoDePortaDoPonto.gorjeta_pesoporta()
		MastroDaBandeiraDoPonto.gorjeta_mastro()
		AvisoDeFeriadoDoPonto.gorjeta_avisoferi()
		EspelhoDaPortaDoPonto.gorjeta_espporta()
		CaixaDeLatasDoPonto.gorjeta_calatas()
		CaixaDeDocesDoPonto.gorjeta_cadoce()
		EspelhoDeBarbeariaDoPonto.gorjeta_espbarbearia()
		BanquetaAltaDoPonto.gorjeta_banqalta()
		CasacoNoGanchoDoPonto.gorjeta_casacogan()
		LanternaDeMesaDoPonto.gorjeta_lanterna()
		ExtensaoEletricaDoPonto.gorjeta_exteletr()
		EnfeiteDeNatalDoPonto.gorjeta_enfnatal()
		AbajurDeMesaDoPonto.gorjeta_abajurmesa()
		PufeDoPonto.gorjeta_pufe()
		GuardaChuvaDoPonto.gorjeta_guachuva()
		ChaveiroDoPonto.gorjeta_chaveiro()
		GreloDoPonto.gorjeta_grelo()
		IsqueiroDeMesaDoPonto.gorjeta_isqmesa()
		QuadroDeFamiliaDoPonto.gorjeta_quadfam()
		EspelhoDeMaoDoPonto.gorjeta_espmao()
		GrampeadorDoPonto.gorjeta_grampeador()
		FitaCasseteDoPonto.gorjeta_fitacas()
		TelevisaoDeTuboDoPonto.gorjeta_tv()
		BerimbauDoPonto.gorjeta_berimbau()
		CopoTermicoDoPonto.gorjeta_copotermico()
		CumbucaDoPonto.gorjeta_cumbuca()
		TostadeiraDoPonto.gorjeta_tostadeira()
		CaixaDeFerradoDoPonto.gorjeta_caixferr()
		PortaAbridorDoPonto.gorjeta_portaabridor()
		MesaDeSinucaDoPonto.gorjeta_mesasinuca()
		CaixaDeCigarroDoPonto.gorjeta_caixcig()
		QuadroDeSantosDoPonto.gorjeta_quadsantos()
		CaixaDoFumoDoPonto.gorjeta_caixfumo()
		GamelaDeMadeiraDoPonto.gorjeta_gamemadeira()
		LampiaoDeQueroseneDoPonto.gorjeta_lampqer()
		MoringaDeBarroDoPonto.gorjeta_moribarro()
		TabuleiroDeDamasDoPonto.gorjeta_tabdamas()
		BandejaDeMoedaDoPonto.gorjeta_bandmoeda()
		BolaDeGudeDoPonto.gorjeta_bolgude()
		TermometroDeParedeDoPonto.gorjeta_termparede()
		CestaDeFrutaDoPonto.gorjeta_cestfruta()
		BilheteDeLotariaDoPonto.gorjeta_bilhlote()
		AlmanaqueDoPonto.gorjeta_almanaque()
		ChineloDeDedoDoPonto.gorjeta_chindedo()
		VaraDePescarDoPonto.gorjeta_varpesca()
		ColchaDeRetalhoDoPonto.gorjeta_colretalho()
		PoteDeManteigaDoPonto.gorjeta_potemant()
		VentiladorDeMesaDoPonto.gorjeta_ventmesa()
		CaixinhaDeMusicaDoPonto.gorjeta_caixmusic()
		CaixaDeSabaoDoPonto.gorjeta_caixsabao()
		VitrineDeBiscoitoDoPonto.gorjeta_vitbiscoito()
		CabideDePortaDoPonto.gorjeta_cabporta()
		PortaRetratoDoPonto.gorjeta_portretr()
		CalendarioDeMercadoDoPonto.gorjeta_calmercado()
		MoedeiroDoPonto.gorjeta_moedeiro()
		PeneiraDeMacarraoDoPonto.gorjeta_peneiramac()
		CachepoDeJanelaDoPonto.gorjeta_cachepojanela()
		GavetaDeFundoDoPonto.gorjeta_gavetafundo()
		LupaDeContaDoPonto.gorjeta_lupaconta()
		VasoDePlantaDoPonto.gorjeta_vasoplanta()
		MolduraDeFotoDoPonto.gorjeta_moldfoto()
		QuadroDeHorarioDoPonto.gorjeta_quadhorario()
		VeladorDoPonto.gorjeta_velador()
		MesaDeCabeceiraDoPonto.gorjeta_mesacab()
		BilhetePremiadoDoPonto.gorjeta_bilhete()
		MoedaDaSortDoPonto.gorjeta_moedasort()
		TamboreteDoPonto.gorjeta_tamborete()
		TorradaDoPonto.gorjeta_torrada()
		BonecaDoPonto.gorjeta_boneca()
		BandejaDoPonto.gorjeta_bandeja()
		CaixaDeLivrosDoPonto.gorjeta_caixalivros()
		BaldeDoPonto.gorjeta_balde()
		JornaleiroDoPonto.gorjeta_jornaleiro()
		TapeteDaEntradaDoPonto.gorjeta_tapete()
		ChapeuzinhoDoPonto.gorjeta_chapeuzinho()
		CordaoDePapelDoPonto.gorjeta_cordaopapel()
		CaixinhaDeCorreioDoPonto.gorjeta_caixinhacorreio()
		BandejinhaDeTrocoDoPonto.gorjeta_bandejinha()
		TulipaDoOnibusDoPonto.gorjeta_tulipa()
		RabichoDoOnibusDoPonto.gorjeta_rabicho()
		HorarioDaLousaDoPonto.gorjeta_horariolousa()
		TrocoDaGuichetaDoPonto.gorjeta_troco()
		LousaDoAvisoDoPonto.gorjeta_lousaaviso()
		CaixaDoLivroDoPonto.gorjeta_caixalivro()
		GavetaDaGuichetaDoPonto.gorjeta_gavetaguicheta()
		BanquinhoDaGuichetaDoPonto.gorjeta_banquinhoguicheta()
		PlaquinhaDaLinhaDoPonto.gorjeta_plaquinhalinha()
		CestinhaDaGuichetaDoPonto.gorjeta_cestinhaguicheta()
		GavetaDaPortaDoPonto.gorjeta_gavetaporta()
		LousinhaDoAvisoDoBar.gorjeta_lousinhaviso()
		BilheteDaLinhaDoPonto.gorjeta_bilhetelinha()
		MochilaDaEsperaDoPonto.gorjeta_mochilaespera()
		MoedaDaPassagemDoPonto.gorjeta_moedapassagem()
		MoedaDaDespedidaDoPonto.gorjeta_moedadespedida()
		EstanteDaRevistaDoPonto.gorjeta_estanterevista()
		FolhetoDaLinhaDoPonto.gorjeta_folhetolinha()
		BancoDaEsperaDoPonto.gorjeta_bancoespera()
		HorarioDaPortaDoPonto.gorjeta_horarioporta()
		TapeteDaLinhaDoPonto.gorjeta_tapetelinha()
		TrocoDaVanDoPonto.gorjeta_trocovan()
		MapaDaLinhaDoPonto.gorjeta_mapalinha()
		LonaDaJanelaDoPonto.gorjeta_lonajanela()
		CadeiraDaMarcaDoPonto.gorjeta_cadeiramarca()
		EsteiraDoAssentoDoPonto.gorjeta_esteiraassento()
		TamboreteDaMarcaDoPonto.gorjeta_tamboretemarca()
		LencolDoAssentoDoPonto.gorjeta_lencolassento()
		ApitoDaLinhaDoPonto.gorjeta_apitolinha()
		ListaDoRecadoDoPonto.gorjeta_listarecado()
		SacolinhaDoMarmitexDoPonto.gorjeta_sacolinhamarmitex()
		LancheDaMetadeDoPonto.gorjeta_lanchemetade()
		BilheteDaSorteDoPonto.gorjeta_bilhetesorte()
		GarrafinhaDoColegaDoPonto.gorjeta_garrafinhacolega()
		GarrafaDaAguaDoPonto.gorjeta_garrafagua()
		ChaveDaVanDoPonto.gorjeta_chavevan()
		BoneDoCobradorDoPonto.gorjeta_bonecobrador()
		CintoDaTrocaDoPonto.gorjeta_cintotroca()
		MochilaDoLancheDoPonto.gorjeta_mochilalanche()
		LancheDaMaeDoPonto.gorjeta_lanchemae()
		CartazDaLinhaDoPonto.gorjeta_cartazlinha()
		TrocoDaPassagemDoPonto.gorjeta_trocopassagem()
		BotaoDaPassagemDoPonto.gorjeta_botaopassagem()
		ApitoDoMotoristaDoPonto.gorjeta_apitomotorista()
		HorarioDaGuichetaDoPonto.gorjeta_horarioguicheta()
		LousaDaGuichetaDoPonto.gorjeta_lousaguicheta()
		AssentoDaLinhaDoPonto.gorjeta_assentolinha()
		MoedaDoCobradorDoPonto.gorjeta_moedacobrador()
		ChaveDoOnibusDoPonto.gorjeta_chaveonibus()
		PedacinhoDoBancoDoPonto.gorjeta_pedacinhobanco()
		CarrinhoDeLancheDoPonto.gorjeta_carrinholanche()
		BanquinhoDaJanelaDoPonto.gorjeta_banquinhojanela()
		MoedaDaGuichetaDoPonto.gorjeta_moedaguicheta()
		BanquetaDaGuichetaDoPonto.gorjeta_banquetaguicheta()
		TravaDaGavetaDoPonto.gorjeta_travagaveta()
		CopoDaGuichetaDoPonto.gorjeta_copoguicheta()
		EscaninhoDaGuichetaDoPonto.gorjeta_escaninhoguicheta()
		AbridorDaGuichetaDoPonto.gorjeta_abridorguicheta()
		MolduraDaGuichetaDoPonto.gorjeta_molduraguicheta()
		VentiladorDaGuichetaDoPonto.gorjeta_ventiladorguicheta()
		QuadradinhoDaGuichetaDoPonto.gorjeta_quadradinhoguicheta()
		PaletaDaGuichetaDoPonto.gorjeta_paletaguicheta()
		BrincoDaGuichetaDoPonto.gorjeta_brincoguicheta()
		ChineloDaGuichetaDoPonto.gorjeta_chineloguicheta()
		RedeDaGuichetaDoPonto.gorjeta_redeguicheta()
		AlavancaDaGuichetaDoPonto.gorjeta_gorjeta_alavancaguicheta()
		MolaDaGuichetaDoPonto.gorjeta_molaguicheta()
		TrilhoDaGuichetaDoPonto.gorjeta_trilhoguicheta()
		AbaDaGuichetaDoPonto.gorjeta_abaguicheta()
		AroDaGuichetaDoPonto.gorjeta_aroguicheta()
		RebiteDaGuichetaDoPonto.gorjeta_rebiteguicheta()
		FreioDaGuichetaDoPonto.gorjeta_freioguicheta()
		EtiquetaDaGuichetaDoPonto.gorjeta_etiquetaguicheta()
		PeitorilDaGuichetaDoPonto.gorjeta_peitorilguicheta()
		TampaDaGuichetaDoPonto.gorjeta_tampaguicheta()
		CorreiaDaGuichetaDoPonto.gorjeta_correiaguicheta()
		CorrenteDaGuichetaDoPonto.gorjeta_correnteguicheta()
		CadeadoDaGuichetaDoPonto.gorjeta_cadeadoguicheta()
		BotaoDaGuichetaDoPonto.gorjeta_botaoguicheta()
		BisagraDaGuichetaDoPonto.gorjeta_bisagraguicheta()
		ManoplaDaGuichetaDoPonto.gorjeta_manoplaguicheta()
		PinoDaGuichetaDoPonto.gorjeta_pinoguicheta()
		ArruelaDaGuichetaDoPonto.gorjeta_arruelaguicheta()
		PorcaDaGuichetaDoPonto.gorjeta_porcaguicheta()
		ViseiraDaGuichetaDoPonto.gorjeta_viseiraguicheta()
		FechoDaGuichetaDoPonto.gorjeta_fechoguicheta()
		TrincoDaGuichetaDoPonto.gorjeta_trincoguicheta()
		DobradicaDaGuichetaDoPonto.gorjeta_dobradicaguicheta()
		ParafusoDaGuichetaDoPonto.gorjeta_gorjeta_parafusoguicheta()
		FosforoDaGuichetaDoPonto.gorjeta_fosforoguicheta()
		RetratoDaGuichetaDoPonto.gorjeta_retratoguicheta()
		TravessaDaGuichetaDoPonto.gorjeta_travessaguicheta()
		SuporteDaGuichetaDoPonto.gorjeta_suporteguicheta()
		RefletorDaGuichetaDoPonto.gorjeta_refletorguicheta()
		JarraDaGuichetaDoPonto.gorjeta_jarraguicheta()
		VaraDaGuichetaDoPonto.gorjeta_varaguicheta()
		CoberturaDaGuichetaDoPonto.gorjeta_coberturaguicheta()
		AntenaDaGuichetaDoPonto.gorjeta_antenaguicheta()
		PortaDaGuichetaDoPonto.gorjeta_portaguicheta()
		LixeiraDaGuichetaDoPonto.gorjeta_lixeiraguicheta()
		GavetaDoBilheteDoPonto.gorjeta_gavetabilhete()
		CaixinhaDoBilheteDoPonto.gorjeta_caixinhabilhete()
		ApitoDaGuichetaDoPonto.gorjeta_apitoguicheta()
		GarrafinhaDaSedeDoPonto.gorjeta_garrafinhasede()
		ClipeDoDinheiroDoPonto.gorjeta_clipedinheiro()
		TapetinhoDoBancoDoPonto.gorjeta_tapetinhobanco()
		BanquetaDaEsperaDoPonto.gorjeta_banquetaespera()
		PocheteDoCobradorDoPonto.gorjeta_pochetecobrador()
		ChaveiroDaLinhaDoPonto.gorjeta_chaveirolinha()
		CintoDoPassageiroDoPonto.gorjeta_cintopassageiro()
		LuvaDoCobradorDoPonto.gorjeta_luvacobrador()
		ChapeuDaFilaDoPonto.gorjeta_chapeufila()
		CarteiraDoPassageiroDoPonto.gorjeta_carteirapassageiro()
		SacolaDaCompraDoPonto.gorjeta_sacolacompra()
		GarrafaDoSucoDoPonto.gorjeta_garrafasuco()
		CadernoDaViagemDoPonto.gorjeta_cadernoviagem()
		ToalhaDaMesaDoPonto.gorjeta_toalha()
		CadernoDaPassagemDoPonto.gorjeta_caderno()
		SinoDaGuichetaDoPonto.gorjeta_sino()
		GavetaDoTrocoDoPonto.gorjeta_gaveta()
		BancoDeRuaDoPonto.gorjeta_bancorua()
		BilheteDoOnibusDoPonto.gorjeta_bilheteonibus()
		PlaquinhaDoOnibusDoPonto.gorjeta_plaquinha()
		CampainhaDeCordaDoPonto.gorjeta_campainha()
		LampiaoDaBancadaDoPonto.gorjeta_lampiao()
		PortinholaDoPonto.gorjeta_portinhola()
		BancoDeJanelaDoPonto.gorjeta_banco()
		PregoDaEsteiraDoPonto.gorjeta_prego()
		CinzeiroDeParedeDoPonto.gorjeta_cinzeiro()
		BanquinhoDoPonto.gorjeta_banquinho()
		EscadinhaDoPonto.gorjeta_escadinha()
		PandeiroDoPonto.gorjeta_pandeiro()
		RadinhoDoPonto.gorjeta_radinho()
		MaquinaDeCafeDoPonto.gorjeta_maqcafe()
		CadeiraDeEsperaDoPonto.gorjeta_cadeiraesp()
		AbajurDoPonto.gorjeta_abajur()
		PortaGuardachuvaDoPonto.gorjeta_portaguardachuva()
		PrateleiraDeRemadioDoPonto.gorjeta_pratremadio()
		TamborDeAguaDoPonto.gorjeta_tamboragua()
		VasoDeBreuDoPonto.gorjeta_breu()
		PaliteiroDoPonto.gorjeta_paliteiro()
		BolsaDeCrocheDoPonto.gorjeta_bolsacroche()
		CaixaDeChicleteDoPonto.gorjeta_caixchicle()
		CigarreiraDeLataDoPonto.gorjeta_ciglata()
		EstanteDeDiscosDoPonto.gorjeta_estdiscos()
		CarteiraDeCouroDoPonto.gorjeta_carteira()
		CaixaDeCosturaDoPonto.gorjeta_caixcostura()
		MoedaDaSorteDoPonto.gorjeta_moedasorte()
		PrensaDeFrutaDoPonto.gorjeta_prensafruta()
		EmpenadeiraDoPonto.gorjeta_empenadeira()
		PlaquinhaDeHorarioDoPonto.gorjeta_plaho()
		SuporteDeGuardaChuvaDoPonto.gorjeta_supguarda()
		VitrineDeDoceDoPonto.gorjeta_vitrinedoce()
		CadeiraDaEsperaDoPonto.gorjeta_cadeiraesp()
		SinoDaPortaDoPonto.gorjeta_sinoporta()
		RadioDePilhaDoPonto.gorjeta_radiopilha()
		CanudoDeRefriDoPonto.gorjeta_canudorefri()
		CopoDeRequeijaoDoPonto.gorjeta_coporequei()
		CadeadoDaGavetaDoPonto.gorjeta_cadeado()
		PranchetaDoPonto.gorjeta_prancheta()
		SinetaDoPonto.gorjeta_sineta()
		CofreDeMadeiraDoPonto.gorjeta_cofremadeira()
		MochilaDoPonto.gorjeta_mochila()
		LupaDoPonto.gorjeta_lupaponto()
		PalitoDeDenteDoPonto.gorjeta_paldente()
		RolinhoDePapelDoPonto.gorjeta_rolipapel()
		PapelDeSedaDoPonto.gorjeta_papseda()
		TesouraDeFitaDoPonto.gorjeta_tesfit()
		FitaDeEmbrulhoDoPonto.gorjeta_fitaembrulho()
		EnvelopeDeRecadoDoPonto.gorjeta_envrecado()
		ColcheteDeDossieDoPonto.gorjeta_coldossie()
		CartazDeFestaDoPonto.gorjeta_cartfesta()
		PortaTrelicaDoPonto.gorjeta_trelicaponto()
		Grana.adicionar(VitaminaDeAbacateDoPonto.gorjeta_vitaminaabacate()) # Fatia 1922: a vitamina de abacate do ponto batia no liquidificador da tarde com açúcar e limão e a visita que provava a vitamina de abacate do ponto pedia a segunda antes da conta e cada visita rendia prata
		Grana.adicionar(PrateleiraDeEspeciariasDoPonto.gorjeta_especiarias()) # Fatia 1902: a prateleira de especiarias do ponto cheirava a canela e cominho no fundo do balcão e a visita que comprava da prateleira de especiarias do ponto saía com o saquinho selado no dedo e cada visita rendia prata
		Grana.adicionar(BalcaoDeMadeiraPintadoDoPonto.gorjeta_balcaopintado()) # Fatia 1872: o balcão de madeira pintado do ponto ganhava demão nova de tinta a cada ano e a visita que apoiava o cotovelo no balcão de madeira pintado do ponto já vinha com a conversa pronta e cada visita rendia prata
		Grana.adicionar(TampeDoBarroDoPonto.gorjeta_tampe()) # Fatia 1862: o tampe de barro do ponto guardava o doce da semana na prateleira do balcão e a visita que destampava o tampe de barro do ponto levava dois na saudade e cada visita rendia prata
		Grana.adicionar(EtiquetaPrecoDoPonto.gorjeta_etiquetapreco()) # Fatia 1852: a etiqueta de preço do ponto era escrita à mão no papel crepom e a visita que reclamava da etiqueta de preço do ponto fechava o negócio no dedo e cada visita rendia prata
		Grana.adicionar(CartazDoPonto.gorjeta_cartaz()) # Fatia 1842: o cartaz do ponto anunciava a liquidação com letra de pincel no papel pardo e a visita que lia o cartaz do ponto chegava antes da fila e cada visita rendia prata
		Grana.adicionar(AventalDoPonto.gorjeta_avental()) # Fatia 1832: o avental do ponto amarrava o dono no balcão desde o primeiro dia e a visita que via o avental do ponto manchado sabia que a loja era antiga e cada visita rendia prata
		Grana.adicionar(CaxixiDoPonto.gorjeta_caxixi()) # Fatia 1362: o caxixi pendurado no prego do ponto marcava o ritmo da cozinha e a visita que pedia uma música saia cantando com a panela no ritmo e cada visita rendia prata
		Grana.adicionar(BuleDeChaleiraDoPonto.gorjeta_bule()) # Fatia 1352: o bule de chaleira preta no canto do ponto servia o chá de erva doce da tarde e a visita que tomava o chá contava a vida inteira na mesa e cada visita rendia prata
		Grana.adicionar(EscorredorDeLoucaDoPonto.gorjeta_escorredor()) # Fatia 1342: o escorredor de lata ao lado da pia do ponto secava a xícara do café coado e a visita que tomava na xícara de louça antiga se sentia na casa da avó e cada visita rendia prata
		Grana.adicionar(PoteDeCanelaDoPonto.gorjeta_canela()) # Fatia 1332: o pote de canela junto ao açúcar do ponto polvilhava o cappuccino da casa e a visita que sentia o cheiro já sabia que o bolo tava no forno e cada visita rendia prata
		Grana.adicionar(CadernoDeEncomendaDoPonto.gorjeta_caderno()) # Fatia 1322: o caderno de encomenda gasto no balcão do ponto guardava o pedido de bolo da festa e a visita que encomendava já virava cliente da próxima e cada visita rendia prata
		Grana.adicionar(GuardanapoDoChurrascoDoPonto.gorjeta_guardanapo()) # Fatia 3410: o guardanapo de pano do churrasco do ponto secava as mão e esquentava a conversa
		Grana.adicionar(PanoDoBalcaoDoPonto.gorjeta_panobalcao()) # Fatia 3415: o pano úmido do balcão do ponto limpava o balcão e guardava o cheiro de café
		Grana.adicionar(CapaDeChuvaDoPonto.gorjeta_capachuva()) # Fatia 3420: a capa de chuva no ponto protegia o balcao da chuva e guardava o cafe seco
		Grana.adicionar(QuadroDeRecadosDoPonto.gorjeta_quadrorecados()) # Fatia 3425: o quadro de recados no ponto guardava recado em recado e trazia vizinho de volta
		Grana.adicionar(TrouxaDeRemedioDoPonto.gorjeta_trouxaremedio()) # Fatia 3430: a trouxa de remedio no ponto guardava o remedio da vovo e lembara de tomar no horario
		Grana.adicionar(CadernoDeReceitasDoPonto.gorjeta_cadernoreceitas()) # Fatia 3435: o caderno de receitas no ponto anotava o bolo da festa e trazia cliente de volta
		Grana.adicionar(CadernetaDeDividaDoPonto.gorjeta_divida()) # Fatia 3439: a caderneta de divida no ponto anotava o fiado da vila e lembara de cobrar no fim do mes
		Grana.adicionar(CestaDePaoDoForno.gorjeta_fornopao()) # Fatia 3441: a cesta de pao do forno guardava o pao quente e chamava fila na padaria
		Grana.adicionar(PanelaDePressaoDoPonto.gorjeta_pressao()) # Fatia 3445: a panela de pressao no ponto cozinhava o feijao rapido e cheirava almoco de domingo
		Grana.adicionar(AmpulhetaDoPonto.gorjeta_ampulheta()) # Fatia 3448: a ampulheta no ponto marcava o tempo da conversa e o horario da visita
		Grana.adicionar(TabuaDoMuralDoPonto.gorjeta_mural()) # Fatia 3451: a tabua do mural no ponto fixava recados e trazia vizinho de volta
		Grana.adicionar(RetratoDaFamiliaDoPonto.gorjeta_retrato()) # Fatia 3456: o retrato da familia no ponto exponha a foto da casa e guarda a memoria
		Grana.adicionar(AgendaDoCompromissoDoPonto.gorjeta_agenda()) # Fatia 3460: a agenda de compromissos no ponto anotava o horario da roda e lembava a visita
		Grana.adicionar(GanchoDoChapeuDoPonto.gorjeta_chapeu()) # Fatia 3463: o gancho do chapeu no ponto guardava o chapeu da visita e seca o pingar da chuva
		Grana.adicionar(DiarioDeBordoDoPonto.gorjeta_bordo()) # Fatia 3470: o diario de bordo no ponto anotava amovimento da vila e guardava a memoria do ponto
		Grana.adicionar(SacolaDeFeiraDoPonto.gorjeta_feira()) # Fatia 3473: a sacola de feira no ponto carregava a compra da vila e voltava cheia de recado
		Grana.adicionar(CadeadoDoCanoDoPonto.gorjeta_cano()) # Fatia 3479: o cadeado do cano no ponto trancava o encanamento e evitava vazamento na casa
		Grana.adicionar(TabuletaDeRecadosDoPonto.gorjeta_recados()) # Fatia 3482: a tabuleta de recados no ponto anotava recado em recado e trazia vizinho de volta
		Grana.adicionar(PonchoDeChuvaDoPonto.gorjeta_poncho()) # Fatia 3489: o poncho de chuva no ponto protegia a visita da chuva e secava no varal
		Grana.adicionar(QuadroDeHorariosDoPonto.gorjeta_horarios()) # Fatia 3492: o quadro de horarios no ponto anotava os horarios da roda e lembrou a visita
		Grana.adicionar(CestoDeRoupaDoPonto.gorjeta_ropa()) # Fatia 3495: o cesto de roupa no ponto guardava a roupa suja da visita e lavava na maquina
		Grana.adicionar(CadernoDeHorariosDoPonto.gorjeta_horarios()) # Fatia 3500: o caderno de horarios no ponto anotava os horarios da roda e lembrou a visita
		Grana.adicionar(CadeadoDoPortaoDoPonto.gorjeta_portao()) # Fatia 3509: o cadeado do portao no ponto trancava a entrada e protegia a casa
		Grana.adicionar(TabuletaDePrecosDoPonto.gorjeta_precos()) # Fatia 3512: a tabuleta de precos no ponto anotava os precos da vila e evitava discussao na conta
		Grana.adicionar(CestoDePaoDeMilhoDoPonto.gorjeta_milho()) # Fatia 3517: o cesto de pao de milho no ponto guardava o pao de fuba e vendia na praca
		Grana.adicionar(VentosaDoCartazDoPonto.gorjeta_cartaz()) # Fatia 3520: a ventosa do cartaz no ponto segurava o aviso na parede e resistia a chuva
		Grana.adicionar(FrascosDeErvasDoPonto.gorjeta_ervas()) # Fatia 3523: os frascos de ervas no ponto guardavam as ervas do cha e perfumavam o balcao
		Grana.adicionar(VentosaDoAvisoDoPonto.gorjeta_aviso()) # Fatia 3530: a ventosa do aviso no ponto segurava o recado na parede e resistia a chuva
		Grana.adicionar(FornoDePaoDoPonto.gorjeta_forno()) # Fatia 3537: o forno de pao no ponto assava o pao da manha e cheirava padaria
		Grana.adicionar(CadeadoDoMuretaDoPonto.gorjeta_mureta()) # Fatia 3539: o cadeado da mureta no ponto trancava a caixa de ferramentas e protegia a casa
		Grana.adicionar(BaldeDeLimpezaDoPonto.gorjeta_limpeza()) # Fatia 3544: o balde de limpeza no ponto lavava o balcao e deixava o piso brilhando
		Grana.adicionar(RadioDaCozinhaDoPonto.gorjeta_radio()) # Fatia 3545: o radio da cozinha do ponto tocava a musica do almoco e animava a visita
		Grana.adicionar(CestariaDeDocesDoPonto.gorjeta_doces()) # Fatia 3546: a cestaria de doces no ponto guardava o docinho da roda e chamava a crianca
		Grana.adicionar(MapaDoTesouroDoPonto.gorjeta_tesouro()) # Fatia 3549: o mapa do tesouro no ponto guardava o tesouro da vila e chamava pirata de visita
		Grana.adicionar(CadeadoDoBaileDoPonto.gorjeta_baile()) # Fatia 3550: o cadeado do baile no ponto trancava a porta do salao e guardava a festa
		Grana.adicionar(SaboneteDeChoaoDoPonto.gorjeta_sabonete()) # Fatia 3552: o sabonete de choao no ponto lavava as mao da visita e cheirava casa limpa
		Grana.adicionar(PoteDeGeladoDoPonto.gorjeta_gelado()) # Fatia 3567: O pote de gelado do ponto de venda servia gelado ate o ultimo cliente da noite.
		Grana.adicionar(RadioVelhoDoPonto.gorjeta_radio()) # Fatia 3576: O radio velho do ponto de venda tocava o samba de roda mais pedido da visita.
		Grana.adicionar(LancheiraDoPonto.gorjeta_lanche()) # Fatia 3579: A lancheira do ponto de venda guardava o lanche da visita para o caminho de volta.
		Grana.adicionar(BanquetaDeCouroDoPonto.gorjeta_assento()) # Fatia 3584: A banqueta de couro do ponto de venda esperava o passageiro com o lugar sempre quentinho.
		Grana.adicionar(BancoDeTremDoPonto.gorjeta_trem()) # Fatia 3591: O banco de trem do ponto de venda balanceava com a espera do onibus.
		Grana.adicionar(SinaleiraDoPonto.gorjeta_sinaleira()) # Fatia 3596: A sinaleira do ponto de venda organizava o fluxo de carros na rua.
		Grana.adicionar(TorniqueteDoPonto.gorjeta_acesso()) # Fatia 3601: O torniquete do ponto de venda controlava a entrada dos passageiros na plataforma.
		Grana.adicionar(CaixoteDeLeiteDoPonto.gorjeta_leite()) # Fatia 3609: O caixote de leite do ponto de venda mantinha as garrafas geladas para o passageiro.
		Grana.adicionar(CarimboDoPonto.gorjeta_carimbo()) # Fatia 3612: O carimbo do ponto de venda carimbava o bilhete do passageiro na hora.
		Grana.adicionar(BinoculoDoPonto.gorjeta_olhar()) # Fatia 3619: O binoculo do ponto de venda observava o movimento da estrada.
		Grana.adicionar(CanecaTermicaDoPonto.gorjeta_termo()) # Fatia 3626: A caneca termica do ponto de venda mantinha o cha quente ate o fim do trajeto.
		Grana.adicionar(PranchaDoPonto.gorjeta_plataforma()) # Fatia 3629: A prancha do ponto de venda guiava o passageiro ate a plataforma.
		Grana.adicionar(ExtintorDoPonto.gorjeta_seguranca()) # Fatia 3636: O extintor do ponto de venda ficava pronto para qualquer emergencia na plataforma.
		Grana.adicionar(BilheteiraDoPonto.gorjeta_bilhete()) # Fatia 3639: A bilheteira do ponto de venda emitia o bilhete do passageiro na hora.
		Grana.adicionar(CatracaDoPonto.gorjeta_acesso()) # Fatia 3646: A catraca do ponto de venda controlava a entrada na plataforma.
		Grana.adicionar(PassadeiraDoPonto.gorjeta_faixa()) # Fatia 3649: A passadeira do ponto de venda guideava o passageiro no piso da plataforma.
		Grana.adicionar(PlateiaDoPonto.gorjeta_assento()) # Fatia 3656: A plateia do ponto de venda oferecia lugar confortavel para a espera.
		Grana.adicionar(BalizaDoPonto.gorjeta_sinalizacao()) # Fatia 3659: A baliza do ponto de venda sinalizava a saida da plataforma com seguranca.
		Grana.adicionar(GuardaVolumeDoPonto.gorjeta_bagagem()) # Fatia 3666: O guarda volume do ponto de venda guardava a bagagem do passageiro com seguranca.
		Grana.adicionar(CarrinhoDeMalaDoPonto.gorjeta_mala()) # Fatia 3669: O carrinho de mala do ponto de venda transportava a bagagem do passageiro.
		Grana.adicionar(ConsignaDoPonto.gorjeta_bagagem()) # Fatia 3676: A consigna do ponto de venda guardava as malas do passageiro ate a volta.
		Grana.adicionar(BalancimDoPonto.gorjeta_sinal()) # Fatia 3679: O balancim do ponto de venda sinalizava a hora da saida do onibus.
		Grana.adicionar(ArmazemDoPonto.gorjeta_armazenagem()) # Fatia 3686: O armazem do ponto de venda guardava os suprimentos da plataforma.
		Grana.adicionar(FarolDoPonto.gorjeta_luz()) # Fatia 3689: O farol do ponto de venda iluminava a plataforma a noite.
		Grana.adicionar(DepositoDoPonto.gorjeta_estocagem()) # Fatia 3696: O deposito do ponto de venda estocava os materiais de limpeza da plataforma.
		Grana.adicionar(HolofoteDoPonto.gorjeta_luz()) # Fatia 3699: O holofote do ponto de venda iluminava a plataforma durante a noite.
		Grana.adicionar(EstoqueDoPonto.gorjeta_estoque()) # Fatia 3706: O estoque do ponto de venda guardava os suprimentos da plataforma.
		Grana.adicionar(RefletorDoPonto.gorjeta_luz()) # Fatia 3709: O refletor do ponto de venda direcionava a luz para a plataforma.
		Grana.adicionar(InventarioDoPonto.gorjeta_inventario()) # Fatia 3716: O inventario do ponto de venda listava todos os materiais da plataforma.
		Grana.adicionar(SpotDoPonto.gorjeta_luz()) # Fatia 3719: O spot do ponto de venda destacava a placa da empresa na noite.
		Grana.adicionar(ControleDeEstoqueDoPonto.gorjeta_controle()) # Fatia 3726: O controle de estoque do ponto de venda organizava os suprimentos da plataforma.
		Grana.adicionar(RefletorDeTetoDoPonto.gorjeta_luz()) # Fatia 3729: O refletor de teto do ponto de venda iluminava toda a plataforma.
		Grana.adicionar(ControleDeAcessoDoPonto.gorjeta_acesso()) # Fatia 3736: O controle de acesso do ponto de venda organizava a entrada na plataforma.
		Grana.adicionar(RefletorDeParedeDoPonto.gorjeta_luz()) # Fatia 3739: O refletor de parede do ponto de venda iluminava a area de espera.
		Grana.adicionar(ControleDePortariaDoPonto.gorjeta_portaria()) # Fatia 3746: O controle de portaria do ponto de venda registrava a entrada dos passageiros.
		Grana.adicionar(RefletorDeChaoDoPonto.gorjeta_luz()) # Fatia 3749: O refletor de chao do ponto de venda iluminava a area de embarque.
		Grana.adicionar(ControleDeHorariosDoPonto.gorjeta_horarios()) # Fatia 3756: O controle de horarios do ponto de venda organizava a saida dos onibus.
		Grana.adicionar(RefletorDeBancadaDoPonto.gorjeta_luz()) # Fatia 3759: O refletor de bancada do ponto de venda iluminava o atendimento.
		Grana.adicionar(ControleDeFluxoDoPonto.gorjeta_fluxo()) # Fatia 3766: O controle de fluxo do ponto de venda organizava a passagem dos passageiros.
		Grana.adicionar(RefletorDeBalcaoDoPonto.gorjeta_luz()) # Fatia 3769: O refletor de balcao do ponto de venda iluminava o atendimento.
		Grana.adicionar(ControleDeFilaDoPonto.gorjeta_fila()) # Fatia 3776: O controle de fila do ponto de venda organizava a espera dos passageiros.
		Grana.adicionar(RefletorDeGuicheDoPonto.gorjeta_luz()) # Fatia 3779: O refletor de guiche do ponto de venda iluminava o atendimento.
		Grana.adicionar(ControleDeEmbarqueDoPonto.gorjeta_embarque()) # Fatia 3786: O controle de embarque do ponto de venda organizava a saida dos passageiros.
		Grana.adicionar(RefletorDeMesaDoPonto.gorjeta_luz()) # Fatia 3789: O refletor de mesa do ponto de venda iluminava a area de atendimento.
		Grana.adicionar(ControleDeDesembarqueDoPonto.gorjeta_desembarque()) # Fatia 3796: O controle de desembarque do ponto de venda organizava a entrada dos passageiros.
		Grana.adicionar(RefletorDeFarolDoPonto.gorjeta_luz()) # Fatia 3799: O refletor de farol do ponto de venda iluminava a saida da plataforma.
		Grana.adicionar(ControleDeTransitoDoPonto.gorjeta_transito()) # Fatia 3806: O controle de transito do ponto de venda organizava o fluxo de passageiros.
		Grana.adicionar(LamparaDoPonto.gorjeta_luz()) # Fatia 3809: A lampara do ponto de venda iluminava a plataforma a noite.
		Grana.adicionar(FluxometroDoPonto.gorjeta_fluxo()) # Fatia 3816: O fluxometro do ponto de venda media o fluxo de passageiros na plataforma.
		Grana.adicionar(LampadaDeTetoDoPonto.gorjeta_luz()) # Fatia 3819: A lampada de teto do ponto de venda iluminava toda a plataforma.
		Grana.adicionar(FluxometroDePortariaDoPonto.gorjeta_fluxo()) # Fatia 3826: O fluxometro de portaria do ponto de venda media o fluxo de passageiros.
		Grana.adicionar(LampadaDeParedeDoPonto.gorjeta_luz()) # Fatia 3829: A lampada de parede do ponto de venda iluminava a area de espera.
		Grana.adicionar(FluxometroDeAcessoDoPonto.gorjeta_fluxo()) # Fatia 3836: O fluxometro de acesso do ponto de venda media o fluxo de passageiros.
		Grana.adicionar(LampadaDeChaoDoPonto.gorjeta_luz()) # Fatia 3839: A lampada de chao do ponto de venda iluminava a area de embarque.
		Grana.adicionar(FluxometroDeSaidaDoPonto.gorjeta_fluxo()) # Fatia 3846: O fluxometro de saida do ponto de venda media o fluxo de passageiros.
		Grana.adicionar(EscadaDeManutencaoDoPonto.gorjeta_manutencao()) # Fatia 3849: A escada de manutencao do ponto de venda atingia os paineis altos.
		Grana.adicionar(SinaleiraDeEmbarqueDoPonto.gorjeta_sinaleira_embarque()) # Fatia 3854: A sinaleira de embarque do ponto de venda organizava as saidas.
		Grana.adicionar(GuicheDePassagensDoPonto.gorjeta_passagens()) # Fatia 3859: O guiche de passagens do ponto vendia as saidas da linha.
		Grana.adicionar(TorniqueteDeEmbarqueDoPonto.gorjeta_torniquete()) # Fatia 3864: O torniquete de embarque do ponto controlava a entrada dos passageiros.
		Grana.adicionar(CatracaDePortaoDoPonto.gorjeta_catraca()) # Fatia 3869: A catraca de portao do ponto controlava a passagem dos passageiros.
		Grana.adicionar(CancelasDeAcessoDoPonto.gorjeta_acesso_3874()) # Fatia 3874: As cancelas de acesso do ponto guiavam a fila de embarque.
		Grana.adicionar(GuicheDeInfoDoPonto.gorjeta_informacoes()) # Fatia 3879: O guiche de info do ponto exibia os horarios da linha.
		Grana.adicionar(GuardaVolumeDoPontoLote3884.gorjeta_volumes()) # Fatia 3884: O guarda volume do ponto organizava os volumes de embarque.
		Grana.adicionar(GuicheDeBagagemDoPonto.gorjeta_bagagem_3889()) # Fatia 3889: O guiche de bagagem do ponto registrava as malas da linha.
		Grana.adicionar(GuicheDeEmbarqueDoPonto.gorjeta_embarque_guiche()) # Fatia 3894: O guiche de embarque do ponto organizava a fila da linha.
		Grana.adicionar(GuicheDePassagemDoPonto.gorjeta_passagem_guiche()) # Fatia 3899: O guiche de passagem do ponto vendia os bilhetes da linha.
		Grana.adicionar(GuicheDeHorariosDoPonto.gorjeta_horarios_3904()) # Fatia 3904: O guiche de horarios do ponto exibia os horarios dos onibus.
		Grana.adicionar(GuicheDeAtendimentoDoPonto.gorjeta_atendimento_ponto()) # Fatia 3909: O guiche de atendimento do ponto orientava os passageiros da linha.
		Grana.adicionar(GuicheDeEmbarquesDoPonto.gorjeta_embarques_guiche()) # Fatia 3914: O guiche de embarques do ponto organizava a fila da linha.
		Grana.adicionar(GuicheDePassageirosDoPonto.gorjeta_passageiros()) # Fatia 3919: O guiche de passageiros do ponto orientava a fila da linha.
		Grana.adicionar(GuicheDeVoltasDoPonto.gorjeta_voltas()) # Fatia 3924: O guiche de voltas do ponto organizava as passagens de retorno.
		Grana.adicionar(CatracaDeEmbarqueDoPonto.gorjeta_catraca_embarque()) # Fatia 3929: A catraca de embarque do ponto controlava a entrada dos passageiros.
		Grana.adicionar(GuicheDeHorarioDoPonto.gorjeta_horario_ponto()) # Fatia 3934: O guiche de horario do ponto exibia os proximos onibus.
		Grana.adicionar(CatracaDePassagemDoPonto.gorjeta_catraca_passagem()) # Fatia 3939: A catraca de passagem do ponto controlava a entrada dos passageiros.
		Grana.adicionar(CatracaDeSaidaDoPonto.gorjeta_catraca_saida()) # Fatia 3944: A catraca de saida do ponto controlava a saida dos passageiros.
		Grana.adicionar(CatracaDeEntradaDoPonto.gorjeta_catraca_entrada()) # Fatia 3949: A catraca de entrada do ponto controlava os passageiros da linha.
		Grana.adicionar(CatracaDeRetornoDoPonto.gorjeta_catraca_retorno()) # Fatia 3954: A catraca de retorno do ponto controlava a saida dos passageiros.
		Grana.adicionar(CatracaDeAcessoDoPonto.gorjeta_catraca_acesso()) # Fatia 3959: A catraca de acesso do ponto controlava os passageiros da linha.
		Grana.adicionar(GuicheDeRetornoDoPonto.gorjeta_guiche_retorno()) # Fatia 3964: O guiche de retorno do ponto organizava as passagens de volta.
		Grana.adicionar(CatracaDeAtendimentoDoPonto.gorjeta_catraca_atendimento()) # Fatia 3969: A catraca de atendimento do ponto organizava a fila da linha.
		Grana.adicionar(GuicheDeSaidaDoPonto.gorjeta_guiche_saida()) # Fatia 3974: O guiche de saida do ponto organizava as passagens de retorno.
		Grana.adicionar(CatracaDeFilaDoPonto.gorjeta_catraca_fila()) # Fatia 3979: A catraca de fila do ponto organizava os passageiros da linha.
		Grana.adicionar(GuicheDeFilaDoPonto.gorjeta_guiche_fila()) # Fatia 3984: O guiche de fila do ponto organizava as passagens da linha.
		Grana.adicionar(CatracaDePrioridadeDoPonto.gorjeta_catraca_prioridade()) # Fatia 3989: A catraca de prioridade do ponto organizava a fila da linha.
		Grana.adicionar(GuicheDePrioridadeDoPonto.gorjeta_guiche_prioridade()) # Fatia 3994: O guiche de prioridade do ponto organizava as passagens da linha.
		Grana.adicionar(CatracaDeEmergenciaDoPonto.gorjeta_catraca_emergencia()) # Fatia 3999: A catraca de emergencia do ponto controlava a saida dos passageiros.
		Grana.adicionar(GuicheDeEmergenciaDoPonto.gorjeta_guiche_emergencia()) # Fatia 4004: O guiche de emergencia do ponto organizava as passagens da linha.
		Grana.adicionar(CatracaDePassageirosDoPonto.gorjeta_catraca_passageiros()) # Fatia 4009: A catraca de passageiros do ponto organizava a fila da linha.
		Grana.adicionar(GuicheDePassageirosDoPontoLote4014.gorjeta_guiche_passageiros()) # Fatia 4014: O guiche de passageiros do ponto organizava as passagens da linha.
		Grana.adicionar(CatracaDeEmbarqueDoPontoLote4019.gorjeta_catraca_embarque_4019()) # Fatia 4019: A catraca de embarque do ponto organizava a fila da linha.
		Grana.adicionar(GuicheDeEmbarqueDoPontoLote4024.gorjeta_guiche_embarque_4024()) # Fatia 4024: O guiche de embarque do ponto organizava as passagens da linha.
		Grana.adicionar(CatracaDeRetornoDoPontoLote4029.gorjeta_catraca_retorno_4029()) # Fatia 4029: A catraca de retorno do ponto organizava a fila da linha.
		Grana.adicionar(GuicheDeRetornoDoPontoLote4034.gorjeta_guiche_retorno_4034()) # Fatia 4034: O guiche de retorno do ponto organizava as passagens da linha.
		Grana.adicionar(CatracaDePassageirosDoPontoLote4039.gorjeta_catraca_passageiros_4039()) # Fatia 4039: A catraca de passageiros do ponto organizava a fila da linha.
		Grana.adicionar(GuicheDePassageirosDoPontoLote4044.gorjeta_guiche_passageiros_4044()) # Fatia 4044: O guiche de passageiros do ponto organizava as passagens da linha.
		Grana.adicionar(CatracaDeEmbarqueDoPontoLote4049.gorjeta_catraca_embarque_4049()) # Fatia 4049: A catraca de embarque do ponto organizava a fila da linha.
		Grana.adicionar(GuicheDeEmbarqueDoPontoLote4054.gorjeta_guiche_embarque_4054()) # Fatia 4054: O guiche de embarque do ponto organizava as passagens da linha.
		Grana.adicionar(CatracaDeEmbarqueDoPontoLote4059.gorjeta_catraca_embarque_4059()) # Fatia 4059: A catraca de embarque do ponto organizava a fila da linha.
		Grana.adicionar(GuicheDeEmbarqueDoPontoLote4064.gorjeta_guiche_embarque_4064()) # Fatia 4064: O guiche de embarque do ponto organizava as passagens da linha.
		Grana.adicionar(CatracaDeEmbarqueDoPontoLote4069.gorjeta_catraca_embarque_4069()) # Fatia 4069: A catraca de embarque do ponto organizava a fila da linha.
		Grana.adicionar(GuicheDeEmbarqueDoPontoLote4074.gorjeta_guiche_embarque_4074()) # Fatia 4074: O guiche de embarque do ponto organizava as passagens da linha.
		Grana.adicionar(CatracaDeEmbarqueDoPontoLote4079.gorjeta_catraca_de_embarque_do_ponto()) # Fatia 4079: O catraca de embarque do ponto foi adicionado ao jogo.
		Grana.adicionar(GuicheDeEmbarqueDoPontoLote4084.gorjeta_guiche_de_embarque_do_ponto()) # Fatia 4084: O guiche de embarque do ponto foi adicionado ao jogo.
		Grana.adicionar(CatracaDePassageirosDoPontoLote4089.gorjeta_catraca_de_passageiros_do_ponto()) # Fatia 4089: O catraca de passageiros do ponto foi adicionado ao jogo.
		Grana.adicionar(GuicheDePassageirosDoPontoLote4094.gorjeta_guiche_de_passageiros_do_ponto()) # Fatia 4094: O guiche de passageiros do ponto foi adicionado ao jogo.
		Grana.adicionar(CatracaDeRetornoDoPontoLote4099.gorjeta_catraca_de_retorno_do_ponto()) # Fatia 4099: O catraca de retorno do ponto foi adicionado ao jogo.
		Grana.adicionar(GuicheDeRetornoDoPontoLote4104.gorjeta_guiche_de_retorno_do_ponto()) # Fatia 4104: O guiche de retorno do ponto foi adicionado ao jogo.
		Grana.adicionar(CatracaDeFilaDoPontoLote4109.gorjeta_catraca_de_fila_do_ponto()) # Fatia 4109: O catraca de fila do ponto foi adicionado ao jogo.
		Grana.adicionar(GuicheDeFilaDoPontoLote4114.gorjeta_guiche_de_fila_do_ponto()) # Fatia 4114: O guiche de fila do ponto foi adicionado ao jogo.
		Grana.adicionar(CatracaDePrioridadeDoPontoLote4119.gorjeta_catraca_de_prioridade_do_ponto()) # Fatia 4119: O catraca de prioridade do ponto foi adicionado ao jogo.
		Grana.adicionar(GuicheDePrioridadeDoPontoLote4124.gorjeta_guiche_de_prioridade_do_ponto()) # Fatia 4124: O guiche de prioridade do ponto foi adicionado ao jogo.
		Grana.adicionar(CatracaDeEmbarqueDoPontoLote4129.gorjeta_catraca_de_embarque_do_ponto_4129()) # Fatia 4129: O catraca de embarque do ponto foi adicionado ao jogo.
		Grana.adicionar(GuicheDeEmbarqueDoPontoLote4134.gorjeta_guiche_de_embarque_do_ponto_4134()) # Fatia 4134: O guiche de embarque do ponto foi adicionado ao jogo.
		Grana.adicionar(CatracaDePassageirosDoPontoLote4139.gorjeta_catraca_de_passageiros_do_ponto_4139()) # Fatia 4139: O catraca de passageiros do ponto foi adicionado ao jogo.
		Grana.adicionar(GuicheDePassageirosDoPontoLote4144.gorjeta_guiche_de_passageiros_do_ponto_4144()) # Fatia 4144: O guiche de passageiros do ponto foi adicionado ao jogo.
		Grana.adicionar(CatracaDeBagagemDoPontoLote4149.gorjeta_catraca_de_bagagem_do_ponto()) # Fatia 4149: O catraca de bagagem do ponto foi adicionado ao jogo.
		Grana.adicionar(GuicheDeAtendimentoDoPontoLote4154.gorjeta_guiche_de_atendimento_do_ponto()) # Fatia 4154: O guiche de atendimento do ponto foi adicionado ao jogo.
		Grana.adicionar(CatracaDeMalasDoPontoLote4159.gorjeta_catraca_de_malas_do_ponto()) # Fatia 4159: O catraca de malas do ponto foi adicionado ao jogo.
		Grana.adicionar(GuicheDeSaidaDoPontoLote4164.gorjeta_guiche_de_saida_do_ponto()) # Fatia 4164: O guiche de saida do ponto foi adicionado ao jogo.
		Grana.adicionar(CatracaDeVolumesDoPontoLote4169.gorjeta_catraca_de_volumes_do_ponto()) # Fatia 4169: O catraca de volumes do ponto foi adicionado ao jogo.
		Grana.adicionar(GuicheDeControleDoPontoLote4174.gorjeta_guiche_de_controle_do_ponto()) # Fatia 4174: O guiche de controle do ponto foi adicionado ao jogo.
		Clientela.vendas_na_rua += 1
		Clientela.total_vendas += 1
	Calor.adicionar(6.0 * Gangue.fator_calor() * Temporadas.fator_calor())
	if _player_perto:
		_atualizar_prompt()
