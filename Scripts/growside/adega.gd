extends RefCounted
class_name AdegaDoSet

## A adega do set: um isopor de geladas que o Nino estaciona do lado do
## som. Compra o pacote fechado no armazem, vende gelada por gelada no
## meio do baile. Nao da grana de brisa, mas nunca falha, nunca esquenta
## o Calor e salva a noite quando a corrente quebra.

const PRECO_PACOTE := 80
const GELADAS_POR_PACOTE := 5
const PRECO_GELADA := 30

static var estoque := 0

static func repor() -> bool:
	if not Grana.gastar(PRECO_PACOTE):
		return false
	# Fatia 147 (Geladeira do Ponto): pacote rende 8 geladas em vez de 5.
	estoque += GELADAS_POR_PACOTE + GeladeiraDoPonto.geladas_extra() + ToalhaDoIsopor.gelada_extra() + AmpolaDoIsopor.gelada_extra()
	Grana.adicionar(PortaDaAdega.agradinho_entregador()) # Fatia 315: a porta de vidro rende o agradinho do entregador
	Grana.adicionar(RodinhaDoIsopor.gorjeta_chegada()) # Fatia 340: as rodinhas do isopor rendem a gorjeta da chegada fácil
	return true

static func vender_gelada() -> bool:
	if estoque <= 0:
		return false
	estoque -= 1
	# Fatia 115 (Gelo Seco da Festa): gelada gelada de verdade sai por R$45.
	Grana.adicionar(GeloSecoDaFesta.preco_gelada())
	Grana.adicionar(CoolerDaAdega.gorjeta_extra())
	Grana.adicionar(GeloDaMadrugada.gorjeta_noite()) # Fatia 244: gelada de madrugada rende mais
	Grana.adicionar(CanudoDoSol.gorjeta_dia()) # Fatia 251: gelada de dia paga o canudo do sol
	Grana.adicionar(PanelaDaGelada.gorjeta()) # Fatia 263: a panela de pressão segura o gelo e rende gorjeta
	Grana.adicionar(GeloDaRosca.gorjeta()) # Fatia 280: o gelo da rosca paga a gorjeta do padeiro
	Grana.adicionar(CoolerPortatil.caixinha()) # Fatia 291: o cooler de isopor rende a caixinha do bebum
	Grana.adicionar(VentiladorDaAdega.gorjeta_gelada()) # Fatia 306: o ventilador da isopor rende +R$7 de gorjeta
	Grana.adicionar(PrateleiraDeConservas.pinguinha_conserva()) # Fatia 325: a prateleira da vó rende a pinguinha de conservas
	Grana.adicionar(PortaCoposDaAdega.apoiador_gelada()) # Fatia 360: o porta copos segura a gelada e rende a gorjeta do apoio
	Grana.adicionar(GuardanapoDaGelada.cheirinho_limpo()) # Fatia 369: o guardanapo da vó rende a gorjeta do cheirinho limpo
	Grana.adicionar(RodelaDeLimao.rodela_limao()) # Fatia 375: a rodela de limão rende a gorjeta do limão na beirada
	Grana.adicionar(RolhaDaAdega.gorjeta_rolha()) # Fatia 401: a rolha de cortiça rende a gorjeta da garrafa vedada
	Grana.adicionar(CopinhoDaAdega.gorjeta_copinho()) # Fatia 424: o copinho de vidrinho rende a gorjeta do copo certo
	Grana.adicionar(GeloDaVovó.gorjeta_gelo()) # Fatia 440: o gelo caseiro da vó rende a gorjeta do gelo da casa
	Grana.adicionar(PortaIsopor.gorjeta_organizada()) # Fatia 483: o porta-isopor rende a gorjeta da parede organizada
	Grana.adicionar(ToalhaDaAdega.gorjeta_toalha()) # Fatia 506: a toalha bordada rende a gorjeta do gosto de casa
	Grana.adicionar(EstanteDaAdega.gorjeta_estante()) # Fatia 554: a estante rende a gorjeta da degustacao no ponto
	Grana.adicionar(TacaDaAdega.gorjeta_taca()) # Fatia 570: a taça rende a gorjeta da dose servida sem derramar
	Grana.adicionar(DegustadorDaAdega.gorjeta_degustador()) # Fatia 583: o degustador rende a estimacao da dose provada
	Grana.adicionar(BarrilDaAdega.gorjeta_barril()) # Fatia 596: o barril rende o cheiro da madeira
	Grana.adicionar(TonelDaAdega.gorjeta_tonel()) # Fatia 609: o tonel rende a coluna que nao deixa a casa secar
	Grana.adicionar(CaveDaAdega.gorjeta_cave()) # Fatia 622: a cave rende a garrafa que espera o momento
	Grana.adicionar(GuardaVinho.gorjeta_guarda()) # Fatia 635: o guarda-vinho rende a colar que nunca perde a conta
	Grana.adicionar(CopoDaAdega.gorjeta_copo_adega()) # Fatia 648: o copo rende a rodada que chegava na hora
	Grana.adicionar(RodadaDaAdega.gorjeta_rodada()) # Fatia 661: a rodada rende a hora que ninguem deixou passar
	Grana.adicionar(ConchaDaAdega.gorjeta_concha()) # Fatia 674: a concha rende o caldo que salvou a madrugada
	Grana.adicionar(PanoDaAdega.gorjeta_pano_adega()) # Fatia 687: o pano rende a mesa limpa antes do proximo
	Grana.adicionar(SacaRolhasDaAdega.gorjeta_sacarolhas()) # Fatia 700: o saca-rolhas rende a garrafa aberta sem quebrar a festa
	Grana.adicionar(AlambiqueDaAdega.gorjeta_alambique()) # Fatia 713: o alambique rende o destilado que a roda pedia
	Grana.adicionar(DestiladoDaAdega.gorjeta_destilado()) # Fatia 726: o destilado rende a fama que a roda carregava longe
	Grana.adicionar(PipaDaAdega.gorjeta_pipa()) # Fatia 739: a pipa rende o vinho que guardava o melhor da safra
	Grana.adicionar(GarrafeiraDaAdega.gorjeta_garrafeira()) # Fatia 752: a garrafeira rende a garrafa boa guardada pra festa
	Grana.adicionar(CochoDaAdega.gorjeta_cocho()) # Fatia 765: o cocho rende a cerveja gelada que segurava a roda
	Grana.adicionar(ConhaqueDaAdega.gorjeta_conhaque()) # Fatia 778: o conhaque rende o gole que espantava o frio da madrugada
	Grana.adicionar(LicorDaAdega.gorjeta_licor()) # Fatia 791: o licor rende o docinho que a vovinha deixava descansar
	Grana.adicionar(AbsintoDaAdega.gorjeta_absinto()) # Fatia 804: o absinto rende o copo verde do compositor
	Grana.adicionar(LorgonDaAdega.gorjeta_lorgon()) # Fatia 818: o lorgon rende o rotulo lido que a poeira escondia
	Grana.adicionar(TorneirinhaDaAdega.gorjeta_torneirinha()) # Fatia 831: a torneirinha rende o girao servido sem derramar uma gota
	Grana.adicionar(GotinhaDaAdega.gorjeta_gotinha()) # Fatia 844: a gotinha rende o resto que o dono guardava pro freguês da confiança
	Grana.adicionar(CoroteDaAdega.gorjeta_corote()) # Fatia 857: o corotinho rende o gelado que esperava o freguês honrado voltar
	Grana.adicionar(GargaloDaAdega.gorjeta_gargalo()) # Fatia 870: o gargalo rende a ultima gelada que ninguem conseguia esconder na adega
	Grana.adicionar(AmendoimDaAdega.gorjeta_amendoim()) # Fatia 883: o amendoim torrado que sumia no fundo da gaveta da adega
	Grana.adicionar(PescocaDaAdega.gorjeta_pescoca()) # Fatia 896: a pescoca que estalava no balcao enquanto o vasco conversava
	Grana.adicionar(BoiaDaAdega.gorjeta_boia()) # Fatia 909: a boia que flutuava no balcao e nao deixava ninguem afundar
	Grana.adicionar(CopoRasoDaAdega.gorjeta_copo_raso()) # Fatia 922: a boia que flutuava no balcao e nao deixava ninguem afundar
	Grana.adicionar(DespensaDaAdega.gorjeta_despensa()) # Fatia 935: a despensa rende a prateleira que escondia o lanche da madrugada na adega
	Grana.adicionar(DamajuanaDaAdega.gorjeta_damajuana()) # Fatia 948: a damajuana rende o vidro redondo que guardou a colheita boa ate a festa
	Grana.adicionar(PistolaDaAdega.gorjeta_pistola()) # Fatia 961: a pistola rende o esguicho que lavava a adega inteira com um so jato
	Grana.adicionar(MinuanoDaAdega.gorjeta_minuano()) # Fatia 974: o minuano rendia o vento frio que secava a adega e espantava o mofo da prateleira
	Grana.adicionar(BachichaDaAdega.gorjeta_bachicha()) # Fatia 987: a bachicha da adega era o pito enrolado que acompanhava o sarrafo e rendia prata a cada clienta servida
	Grana.adicionar(AlqueireDaAdega.gorjeta_alqueire()) # Fatia 1000: o alqueire da adega era a medida que dosava o vinho da casa e a cada dose rendia prata pro caixa
	Grana.adicionar(PinguelaDaAdega.gorjeta_pinguela()) # Fatia 1013: a pinguela de madeira atravessava a lama do patio sem sujar a meia e o trago da adega chegava sempre em pe
	Grana.adicionar(CachacaDaAdega.gorjeta_cachaca()) # Fatia 1026: a cachaça da adega era destilada na casinha do fundo e cada garrafa rendia prata pro caixa
	Grana.adicionar(TamancoDaAdega.gorjeta_tamanco()) # Fatia 1039: o tamanco de madeira do adegueiro batia no chao da varanda e o som avisava que a adega abriu e cada batida rendia prata
	Grana.adicionar(CopoBaixoDaAdega.gorjeta_copo_baixo()) # Fatia 1052: o copo baixo da adega media a dose certa sem escorrer e a rodada fechava sempre no ponto e cada gole rendia prata
	Grana.adicionar(RolhadorDaAdega.gorjeta_rolhador()) # Fatia 1089: o rolhador de mola da adega vedava a garrafa sem derramar uma gota e a garrafa guardada estava inteira no outro dia e cada garrafa rendia prata
	Grana.adicionar(AlcaraviaDaAdega.gorjeta_alcaravia()) # Fatia 1102: a alcaravia de vidro grosso da adega guardava o licor da casa no fundo da prateleira e so quem era de confianca provava e cada dose rendia prata
	Grana.adicionar(FunilinhoDaAdega.gorjeta_funilinho()) # Fatia 1115: o funilinho de lata da adega enchia a garrafa pequena gota a gota sem desperdicio e a sobra virava dose de prova e cada enchedeira rendia prata
	Grana.adicionar(PinguelaDuplaDaAdega.gorjeta_pinguela_dupla()) # Fatia 1148: a pinguela dupla da adega servia a cana por dois bicos ao mesmo tempo e a fila do balcao andava em dobro na hora do rush e cada par de doses rendia prata
	Grana.adicionar(CunhinhaDaAdega.gorjeta_cunhinha()) # Fatia 1161: a cunhinha de ferro da adega travava a moenda da cana no engenho e o caldo escorrendo sem falha enchia a cuba ate a marca e cada moagem rendia prata
	Grana.adicionar(PalhaDeMilhoDaAdega.gorjeta_adega()) # Fatia 1185: a palha de milho enrolada no gargalo da garrafa da adega fazia a tampa vedar sem vazar uma gota e a garrafa chegava inteira na mesa do fregues e cada viagem rendia prata
	Grana.adicionar(TricotaDaAdega.gorjeta_adega()) # Fatia 1211: a tricota de la encolhida no corpo da garrafa da adega segurava o calor da fogao a lenha ate a entrega e a garrafa chegava morna na mao do fregues e cada viagem rendia prata
	Grana.adicionar(RosquinhaDaAdega.gorjeta_adega()) # Fatia 1224: a rosquinha quentinha na cesta da adega acompanhava a gelada do isopor e o fregues que mordia a rosquinha ficava mais um trago e cada rosquinha rendia prata
	Grana.adicionar(TulhaDaAdega.gorjeta_adega()) # Fatia 1198: a tulha de taipa no fundo da adega guardava a cana picada da semana e a moenda que nao parava por falta de cana moia o dia inteiro e cada moagem cheia rendia prata
	Grana.adicionar(BarrilDeCarvalhoDaAdega.gorjeta_barril()) # Fatia 1236: o barril de carvalho encostado no balcao da adega soltava aquele cheiro de madeira boa e a visita pedia uma dose so pra sentir o aroma e cada visita rendia prata
	Grana.adicionar(TonelDouradoDaAdega.gorjeta_tonel()) # Fatia 1241: o tonel dourado no fundo da adega guardava a dose especial do fim de semana e a visita que provava voltava na semana seguinte e cada visita rendia prata
	Grana.adicionar(EstanteDeGarrafasDaAdega.gorjeta_estante()) # Fatia 1246: a estante de garrafas na parede da adega mostrava o estoque todo arrumado e a visita confiava na prateleira e pedia sem medo e cada visita rendia prata
	Grana.adicionar(BalancaDaAdega.gorjeta_balanca()) # Fatia 1251: a balanca da adega pesava a compra na frente do fregues e a visita via que nada era caixinha de surpresa e voltava sempre e cada visita rendia prata
	Grana.adicionar(BaldeDaAdega.gorjeta_balde()) # Fatia 1260: o balde de gelo no balcão da adega segurava as garrafas do fregues da tarde e a visita via a sua gelada esperando e ficava pra conversar e cada visita rendia prata e cada visita rendia prata
	Grana.adicionar(VelaDaAdega.gorjeta_vela()) # Fatia 1265: a vela de cera na mesa da adega acendia quando escurecia e o fregues da última dose ficava pro papo a luz de vela e cada visita rendia prata e cada visita rendia prata
	Grana.adicionar(PortaGuardanapoDaAdega.gorjeta_guardanapo()) # Fatia 1270: o porta-guardanapo de lata na mesa da adega segurava o guardanapo de papel da semana e a visita limpava a boca e pedia mais uma dose e cada visita rendia prata
	Grana.adicionar(CumbucaDaAdega.gorjeta_cumbuca()) # Fatia 1275: a cumbuca de barro na mesa da adega servia o amendoim torrado da casa e a visita que provava ficava pro segundo gole e cada visita rendia prata
	Grana.adicionar(CestoDeVimeDaAdega.gorjeta_cesto()) # Fatia 1280: o cesto de vime no balcão da adega entregava a compra com cheiro de palha boa e a visita levava o cesto pra casa e voltava pra devolver e cada visita rendia prata
	Grana.adicionar(AbajurDaAdega.gorjeta_abajur()) # Fatia 1285: o abajur de pano nas mesas da adega deixava a luz amarela e o papo longo e a visita perdia a hora sem perceber e cada visita rendia prata
	Grana.adicionar(TampaDeBarroDaAdega.gorjeta_tampa()) # Fatia 1290: a tampa de barro assado no gargalo da garrafa da adega vedava a gelada do jeito do tempo da vovo e o fregues antigo pedia a garrafa com tampa e cada visita rendia prata
	Grana.adicionar(ViolaDaAdega.gorjeta_viola()) # Fatia 1295: a viola de dez cordas pendurada na parede da adega tocava moda de viola na sexta e o fregues cantava baixinho junto e pedia mais uma e cada visita rendia prata
	Grana.adicionar(GarrafaoDeVidroDaAdega.gorjeta_garrafao()) # Fatia 1300: o garrafão de vidro de vinte litros no balcão da adega mostrava a cor da cana da semana e o fregues olhava a cor e pedia a dose da semana e cada visita rendia prata
	Grana.adicionar(CasticalDaAdega.gorjeta_castical()) # Fatia 1305: o castical de lata na mesa da adega segurava a vela firme no vento da porta e a luz parada deixava o papo comprido e cada visita rendia prata
	Grana.adicionar(PortaTampaDaAdega.gorjeta_portatampa()) # Fatia 1310: o porta-tampa de madeira no balcão da adega guardava as tampinhas de cortiça da semana e o fregues colecionava a dele na mesa e cada visita rendia prata
	Grana.adicionar(CepoDeCorteDaAdega.gorjeta_cepo()) # Fatia 1315: o cepo de madeira nobre na bancada da adega fatiava a cebola do tira-gosto na hora e o cheiro do corte abria o apetite da mesa e cada visita rendia prata
	Grana.adicionar(RadioVelhoDaAdega.gorjeta_radio()) # Fatia 1320: o rádio de pilha no balcão da adega tocava a moda de viola da tarde e o fregues que cantarolava junto saia da adega mais leve e cada visita rendia prata
	Grana.adicionar(PingenteDeAlhoDaAdega.gorjeta_alho()) # Fatia 1330: o pingente de alho trançado no batente da adega era a proteção da casa e o fregues que comprava uma cabeça levava a sorte de brinde e cada visita rendia prata
	Grana.adicionar(AlmofadaDeCosturaDaAdega.gorjeta_almofada()) # Fatia 1340: a almofada de agulhas no balcão da adega remendava a camisa do fregues apressado e quem saia remendado com carinho voltava agradecendo com uma gelada e cada visita rendia prata
	Grana.adicionar(CaixaDeBiscoitoDaAdega.gorjeta_biscoito()) # Fatia 1350: a caixa de biscoito amarela no balcão da adega guardava o sequilho da tarde e o fregues que provava um levava a dúzia pra casa de presente e cada visita rendia prata
	Grana.adicionar(RoloDeMassaDaAdega.gorjeta_rolo()) # Fatia 1360: o rolo de madeira gasto na bancada da adega abria a massa da pastel do dia e o fregues que ouvia o rolo no rolo já pedia dois quentes e cada visita rendia prata
	Grana.adicionar(PrateleiraDeConservasDaAdega.gorjeta_conservas()) # Fatia 1370: a prateleira de conservas no fundo da adega alinhava os potes de pimenta da safra e o fregues que provava a pimenta levava um pote e uma história e cada visita rendia prata
	Grana.adicionar(QueijeiraDaAdega.gorjeta_queijeira()) # Fatia 1375: a queijeira de telha no balcão da adega mantinha o queijo coalho na temperatura certa e o fregues que espetava o palito de queijo já pedia a gelada e cada visita rendia prata
	Grana.adicionar(TorneiraDeBarrilDaAdega.gorjeta_torneira()) # Fatia 1380: a torneira de barril no balcão da adega servia o vinho da casa na canequinha e o fregues que puxava a torneira ouvia o avô contar da primeira safra e cada visita rendia prata
	Grana.adicionar(DiarinhaDeContasDaAdega.gorjeta_diarinha()) # Fatia 1385: a diarinha de contas no balcão da adega fechava o dia no caderno de capa dura e o fregues fiado que aparecia pra pagar virava nome riscado com orgulho e cada visita rendia prata
	Grana.adicionar(CortinaDeRetalhosDaAdega.gorjeta_cortina()) # Fatia 1390: a cortina de retalhos na porta da cozinha da adega contava a história de cada pano doado e o fregues que atravessava a cortina entrava na memória da casa e cada visita rendia prata
	Grana.adicionar(TábuaDeQueijosDaAdega.gorjeta_tabua()) # Fatia 1395: a tábua de queijos no balcão da adega apresentava a serra da canastra em fatias e o fregues que montava a tábua pro cliente virava mestre do tira-gosto e cada visita rendia prata
	Grana.adicionar(RapaduraDoBalcãoDaAdega.gorjeta_rapadura()) # Fatia 1400: a rapadura de latinha no balcão da adega adoçava o café do fregues da roça e o fregues que mordia a rapadura lembrava da infância no engenho e cada visita rendia prata
	Grana.adicionar(CaixinhaDePimentaDaAdega.gorjeta_caixinha()) # Fatia 1405: a caixinha de pimenta de mel no balcão da adega era o desafio do fregues novo e quem provava sem beber água ganhava a rodada por conta da casa e cada visita rendia prata
	Grana.adicionar(GarrafaDePingaDaAdega.gorjeta_pinga()) # Fatia 1410: a garrafa de cachaça artesanal no balcão da adega era a medalha da casa e o fregues que brindava o dedinho curtia a prova do sítio do compadre e cada visita rendia prata
	Grana.adicionar(CestinhaDePãoDaAdega.gorjeta_cestinha()) # Fatia 1415: a cestinha de pão quente no balcão da adega abria o almoço da roda e o fregues que pegava o pão da ponta já pedia o pão do meio pra si e cada visita rendia prata
	Grana.adicionar(TapeteDePalhaDaAdega.gorjeta_tapete()) # Fatia 1420: o tapete de palha na entrada da adega recebia a poeira da rua e a visita que limpava a bota no tapete entrava como quem entra na casa de parente e cada visita rendia prata
	Grana.adicionar(CuscuzDaPanelaDaAdega.gorjeta_cuscuzpanela()) # Fatia 1425: o cuscuz da panela de barro na adega era o café da manhã do fregues da feira e quem provava o cuscuz no barro jurava que o milho sabia mais doce e cada visita rendia prata
	Grana.adicionar(PilhaDeLenhaDaAdega.gorjeta_pilhalenha()) # Fatia 1430: a pilha de lenha encostada na parede da adega alimentava o forno do pão e a visita que sentia o cheiro da fumaça já sabia que tinha bolo quente e cada visita rendia prata
	Grana.adicionar(SuqueiraDaAdega.gorjeta_suqueira()) # Fatia 1435: a suqueira de vidro na mesa da adega guardava o suco do dia e a visita que servia o copo viu a polpa assentar e pedia outra rodada de pão e cada visita rendia prata
	Grana.adicionar(JambeiroDaAdega.gorjeta_jambeiro()) # Fatia 1440: o jambeiro na porta da adega dava a fruta vermelha doce e a visita que colhia o jambo comia na hora e levava um saquinho pra estrada e cada visita rendia prata
	Grana.adicionar(DoceDeLeiteDaAdega.gorjeta_doceleite()) # Fatia 1445: o doce de leite na tigela da adega era feito no fogão a lenha e a visita que provava o doce fechava o olho e pedia a receita de novo e cada visita rendia prata
	Grana.adicionar(TamborDeCachaçaDaAdega.gorjeta_tamborcacha()) # Fatia 1450: o tambor de cachaça no canto da adega guardava a branquinha da feira e a visita que provava a cachaça do tambor pedia o quentão da casa junto e cada visita rendia prata
	Grana.adicionar(CuscuzeiroDaAdega.gorjeta_cuscuzeiro()) # Fatia 1455: o cuscuzeiro de alumínio na adega apitava às seis da manhã e a visita que ouvia o apito entrava na hora exata do cuscuz quente e cada visita rendia prata
	Grana.adicionar(GamelaDaAdega.gorjeta_gamela()) # Fatia 1460: a gamela de madeira na entrada da adega recebia a farinha do dia e a visita que metia a mão na gamela provava a farofa doce e pedia o tira-gosto e cada visita rendia prata
	Grana.adicionar(FornoDePãoDaAdega.gorjeta_fornopao()) # Fatia 1465: o forno de barro da adega assava o pão da manhã e a visita que chegava com o forno aberto recebia a ponta do pão quente de presente e cada visita rendia prata
	Grana.adicionar(GamelaDePedraDaAdega.gorjeta_gamelapedra()) # Fatia 1470: a gamela de pedra no fundo da adega mantinha a água fria do poço e a visita que mergulhava a garrafa na gamela servia a gelada do próprio poço e cada visita rendia prata
	Grana.adicionar(TapeteDeRetalhoDaAdega.gorjeta_tapeteretalho()) # Fatia 1475: o tapete de retalho costurado pela dona da adega coloria o chão de barro e a visita que entrava no tapete de retalho já ouvia a história de cada pano e cada visita rendia prata
	Grana.adicionar(BalaioDaAdega.gorjeta_balaio()) # Fatia 1480: o balaio de cipó na entrada da adega recolhia as compras da feira e a visita que chegava com o balaio cheio ficava conversando sobre o preço do tudo e cada visita rendia prata
	Grana.adicionar(AlgibeiraDaAdega.gorjeta_algibeira()) # Fatia 1485: a algibeira pregada na parede da adega guardava o troco do freguês fiel e a visita que espiava a algibeira via as moedas da semana amontoadas e cada visita rendia prata
	Grana.adicionar(GamelaDeBarroDaAdega.gorjeta_gamelabarro()) # Fatia 1490: a gamela de barro na mesa da adega servia a pirão do dia e a visita que raspava a gamela com a colher de pau jurava que barro dá gosto na comida e cada visita rendia prata
	Grana.adicionar(BorboletárioDaAdega.gorjeta_borboletario()) # Fatia 1495: o borboletário de vidro na janela da adega guardava as asas que o vento trazia e a visita que olhava o borboletário ficava em silêncio admirando a coleção e cada visita rendia prata
	Grana.adicionar(TachoDeDoceDaAdega.gorjeta_tachodoce()) # Fatia 1500: o tacho de doce no fogão da adega mexia o brigadeiro de colher de pau e a visita que provava o doce do tacho pedia a receita antes de ir e cada visita rendia prata
	Grana.adicionar(JanelaDeMadeiraDaAdega.gorjeta_janelamadeira()) # Fatia 1505: a janela de madeira range na adega desde a fundação e a visita que abre a janela range o marco e ouve o vento da serra entrar junto e cada visita rendia prata
	Grana.adicionar(PilãoDaAdega.gorjeta_pilao()) # Fatia 1510: o pilão de madeira no canto da adega socava o alho do tempero e a visita que ouvia o soco do pilão já sabia que o almoço tava começando e cada visita rendia prata
	Grana.adicionar(FumeiroDaAdega.gorjeta_fumeiro()) # Fatia 1515: o fumeiro de ripa no fundo da adega pendurava a carne salgada da semana e a visita que olhava o fumeiro pedia a fatia fina com o queijo da casa e cada visita rendia prata
	Grana.adicionar(BarricaDeCarvalhoDaAdega.gorjeta_barrica()) # Fatia 1520: a barrica de carvalho no fundo da adega guardava a cachaça envelhecida e o fregues que provava o gole da barrica voltava com a garrafa pra encher e cada visita rendia prata
	Grana.adicionar(TarecoDaAdega.gorjeta_tareco()) # Fatia 1525: o tareco de barro no fogão da adega esquentava o café da tarde e o fregues que cheirava o café do tareco sentava pra esperar e cada visita rendia prata
	Grana.adicionar(TaçaDeCristalDaAdega.gorjeta_taca()) # Fatia 1530: a taça de cristal da adega servia o vinho da visita ilustre e o fregues que bebia na taça contava a história pra toda mesa e cada visita rendia prata
	Grana.adicionar(FunilDeCobreDaAdega.gorjeta_funilcobre()) # Fatia 1535: o funil de cobre da adega enchia as garrafas do engarrafamento da casa e o fregues que via o funil brilhando confiava no vinho da casa e cada visita rendia prata
	Grana.adicionar(EspelhoDoBalcãoDaAdega.gorjeta_espelhobalcao()) # Fatia 1540: o espelho do balcão da adega duplicava as fileiras de garrafa e o fregues que se via no espelho pedia a mesma dose de sempre e cada visita rendia prata
	Grana.adicionar(GarrafãoDeVinhoDaAdega.gorjeta_garrafao()) # Fatia 1545: o garrafão de vinho da adega sustentava a mesa de domingo e o fregues que enchia a garrafa no garrafão voltava com a família e cada visita rendia prata
	Grana.adicionar(CaixaDeCharutosDaAdega.gorjeta_charutos()) # Fatia 1550: a caixa de charutos da adega esperava a comemoração do compadre e o fregues que acendia o charuto contava a estória do ano e cada visita rendia prata
	Grana.adicionar(DornaDaAdega.gorjeta_dorna()) # Fatia 1555: a dorna de carvalho da adega curtia o vinagre da casa e o fregues que levava o vinagre da dorna voltava com a salada do almoço e cada visita rendia prata
	Grana.adicionar(PrateleiraDeConservaDaAdega.gorjeta_conserva()) # Fatia 1560: a prateleira de conserva da adega exibia o picles e a azeitona da casa e o fregues que comprava o vidro de conserva voltava com a receita da tia e cada visita rendia prata
	Grana.adicionar(EscaninhoDeDoceDaAdega.gorjeta_escaninho()) # Fatia 1565: o escaninho de doce da adega guardava a goiabada e o doce de leite da casa e o fregues que comprava o doce levava o café da sobremesa e cada visita rendia prata
	Grana.adicionar(TamboreteDeBalcãoDaAdega.gorjeta_tamborete()) # Fatia 1570: o tamborete de balcão da adega esperava o freguês do copo cheio e o fregues que sentava no tamborete virava cliente de balcão e cada visita rendia prata
	Grana.adicionar(PortaOvosDaAdega.gorjeta_ovos()) # Fatia 1575: o porta-ovos da adega guardava a dúzia da fazenda da semana e o fregues que comprava a dúzia levava a vovó do ovo caipira e cada visita rendia prata
	Grana.adicionar(RolhaDeCeraDaAdega.gorjeta_cera()) # Fatia 1580: a rolha de cera da adega selava a garrafa da reserva da casa e o fregues que quebrava o selo da cera provava o vinho da safra guardada e cada visita rendia prata
	Grana.adicionar(ChaleiraDeAlumínioDaAdega.gorjeta_chaleira()) # Fatia 1585: a chaleira de alumínio da adega apitava o chá da tarde do balcão e o fregues que ouvia o apito da chaleira pedia a dose com o chá e cada visita rendia prata
	Grana.adicionar(EstanteDeGarrafaDaAdega.gorjeta_estantegarrafa()) # Fatia 1590: a estante de garrafa da adega enfileirava o vinho da casa deitado na prateleira e o fregues que escolhia da estante levava a garrafa da safra boa e cada visita rendia prata
	Grana.adicionar(PegadorDeGarrafaDaAdega.gorjeta_pegador()) # Fatia 1595: o pegador de garrafa da adega alcançava a garrafa do alto da prateleira e o fregues que via o pegador andando confiava na escolha do dono e cada visita rendia prata
	Grana.adicionar(DoseiroDaAdega.gorjeta_doseiro()) # Fatia 1600: o doseiro da adega marcava a dose cheia da cachaça do balcão e o fregues que via o doseiro transbordar pedia a rodada da casa e cada visita rendia prata
	Grana.adicionar(FunilDaAdega.gorjeta_funil()) # Fatia 1605: o funil da adega enchia a garrafa do vinho da casa sem derramar uma gota e o fregues que pedia o funil garantia a dose redonda e cada visita rendia prata
	Grana.adicionar(BandejaDaAdega.gorjeta_bandeja()) # Fatia 1610: a bandeja da adega servia a dose dupla do fregues freguês do balcão e o fregues que recebia a bandeja cumprimentava a casa e cada visita rendia prata
	Grana.adicionar(CoadorDaAdega.gorjeta_coador()) # Fatia 1615: o coador da adega filtrava a cachaça do barril na garrafa do balcão e o fregues que via o coador trabalhar pedia a dose coada e cada visita rendia prata
	Grana.adicionar(GarrafãoDaAdega.gorjeta_garrafao()) # Fatia 1620: o garrafão da adega guardava o vinho da casa de vinte litros no canto do balcão e o fregues que trazia o vasilhame enchia o garrafão por conta da casa e cada visita rendia prata
	Grana.adicionar(CanecaDaAdega.gorjeta_caneca()) # Fatia 1625: a caneca da adega media a dose do freguês de sempre no balcão e o fregues que recebia a caneca cheia brindava com a dona da casa e cada visita rendia prata
	Grana.adicionar(EngradadoDaAdega.gorjeta_engradado()) # Fatia 1630: o engradado da adega carregava a dúzia de garrafa cheia do depósito pro balcão e o fregues que pedia o engradado levava a semana inteira de dose e cada visita rendia prata
	Grana.adicionar(GarrafinhaDaAdega.gorjeta_garrafinha()) # Fatia 1635: a garrafinha da adega media a dose de cortesia do balcão pro freguês novo e o fregues que provava a garrafinha voltava pela dose grande e cada visita rendia prata
	Grana.adicionar(GeladeiraDaAdega.gorjeta_geladeira()) # Fatia 1640: a geladeira da adega gelava o vinho branco do fim de tarde do balcão e o fregues que pedia o vinho da geladeira levava a garrafa estalando de fria e cada visita rendia prata
	Grana.adicionar(LimãoDaAdega.gorjeta_limao()) # Fatia 1645: o limão da adega cortava a dose da caipirinha do balcão e o fregues que pedia o limão da casa garantia a rodada mais gelada e cada visita rendia prata
	Grana.adicionar(BocaDaAdega.gorjeta_boca()) # Fatia 1650: a boca da adega abria o barril da cerveja chopp do fim de semana e o fregues que via a boca do barril aberta pedia o chope da casa e cada visita rendia prata
	Grana.adicionar(BaralhoDaAdega.gorjeta_baralho()) # Fatia 1655: o baralho da adega corria a mesa da trucoada do fim de tarde e o fregues que embaralhava o baralho da casa virava o zagueiro da dupla e cada visita rendia prata
	Grana.adicionar(CopoMedidorDaAdega.gorjeta_medidor()) # Fatia 1660: o copo medidor da adega marcava a dose justa da venda a granel do balcão e o fregues que via o copo medidor encher confiava na medida da casa e cada visita rendia prata
	Grana.adicionar(TampaDaAdega.gorjeta_tampa()) # Fatia 1665: a tampa da adega fechava o barril da dose da noite e o fregues que ouvia a tampa bater sabia que a rodada acabou por hoje e cada visita rendia prata
	Grana.adicionar(BojoDaAdega.gorjeta_bojo()) # Fatia 1670: o bojo da adega guardava o vinho da reserva no escuro da prateleira de baixo e o fregues que provava do bojo da adega pedia pra repetir a dose e cada visita rendia prata
	Grana.adicionar(MoedorDaAdega.gorjeta_moedor()) # Fatia 1675: o moedor da adega ralava a canela da receita da casa na hora e o fregues que sentia o moedor da adega moer já sabia que a dose vinha caprichada e cada visita rendia prata
	Grana.adicionar(BicaDaAdega.gorjeta_bica()) # Fatia 1680: a bica da adega vertia a dose do barril sem pingar no balcão e o fregues que via a bica da adega correr confiava na dose cheia e cada visita rendia prata
	Grana.adicionar(CubaDaAdega.gorjeta_cuba()) # Fatia 1685: a cuba da adega lavava o copo da dose no canto do balcão e o fregues que via a cuba da adega brilhar pedia o copo da casa e cada visita rendia prata
	Grana.adicionar(TalonDaAdega.gorjeta_talon()) # Fatia 1690: o talão da adega anotava a conta fiado do mês no bloquinho do balcão e o fregues que assava o talão da adega guardava o confete da dívida e cada visita rendia prata
	Grana.adicionar(DoseDaAdega.gorjeta_dose()) # Fatia 1695: a dose da adega caía no copo grosso da casa e o fregues que brindava a dose da adega pagava a rodada do dia e cada visita rendia prata
	Grana.adicionar(CorticaDaAdega.gorjeta_cortica()) # Fatia 1700: a cortiça da adega guardava o perfume do vinho na garrafa aberta e o fregues que sentia a cortiça da adega confirmava a bebida de verdade e cada visita rendia prata
	Grana.adicionar(LunetaDaAdega.gorjeta_luneta()) # Fatia 1705: a luneta da adega vigiava o estoque da prateleira alta do balcão e o fregues que via a luneta da adega girar sabia que chegada bebida nova e cada visita rendia prata
	Grana.adicionar(PrateleiraDaAdega.gorjeta_prateleira()) # Fatia 1710: a prateleira da adega exibia as garrafas raras de trás do balcão e o fregues que olhava a prateleira da adega pedia a história de cada rótulo e cada visita rendia prata
	Grana.adicionar(CaixaDaAdega.gorjeta_caixa()) # Fatia 1715: a caixa da adega chegava lacrada do interior com o vinho da safra e o fregues que esperava a caixa da adega reservava a garrafa do domingo e cada visita rendia prata
	Grana.adicionar(AlambiqueNovoDaAdega.gorjeta_alambiquenovo()) # Fatia 1720: o alambique novo da adega destilava a cachaça da safra no fundo do quintal da casa e o fregues que provava do alambique novo da adega pedia a garrafa inteira e cada visita rendia prata
	Grana.adicionar(RolhaDeArameDaAdega.gorjeta_rolhaarame()) # Fatia 1725: a rolha de arame da adega selava o espumante da festa na prateleira do fundo e o fregues que arrancava a rolha de arame da adega abria o motivo do brinde e cada visita rendia prata
	Grana.adicionar(RodoDaAdega.gorjeta_rodo()) # Fatia 1730: o rodo da adega limpava o piso do balcão depois da rodada e o fregues que via o rodo da adega passar sabia que a casa fechava em ponto e cada visita rendia prata
	Grana.adicionar(TampaDeLataDaAdega.gorjeta_tampalata()) # Fatia 1735: a tampa de lata da adega fechava o galão da dose da semana e o fregues que ouvia a tampa de lata da adega bater já pedia o copo e cada visita rendia prata
	Grana.adicionar(TorneiraNovaDaAdega.gorjeta_torneiranova()) # Fatia 1740: a torneira nova da adega vertia o vinho da casa sem vazar gota e o fregues que provava da torneira nova da adega elogiava a dose limpa e cada visita rendia prata
	Grana.adicionar(BicoDaAdega.gorjeta_bico()) # Fatia 1745: o bico da adega dosava a pinga do teste do balcão e o fregues que provava do bico da adega aprovava a safra na hora e cada visita rendia prata
	Grana.adicionar(PingadeiraDaAdega.gorjeta_pingadeira()) # Fatia 1750: a pingadeira da adega enchia o copo do fregues gota a gota no balcão e o fregues que esperava a pingadeira da adega elogiava a dose caprichada e cada visita rendia prata
	Grana.adicionar(PetiscoDaAdega.gorjeta_petisco()) # Fatia 1755: o petisco da adega chegava junto da primeira rodada no balcão e o fregues que provava o petisco da adega pedia outra rodada na hora e cada visita rendia prata
	Grana.adicionar(PoraoDaAdega.gorjeta_porao()) # Fatia 1760: o porão da adega guardava a reserva da casa na escada de baixo e o fregues que descia ao porão da adega saía com a garrafa rara e cada visita rendia prata
	Grana.adicionar(QueijoDaAdega.gorjeta_queijo()) # Fatia 1765: o queijo da adega acompanhava o vinho na tábua do balcão e o fregues que provava o queijo da adega fechava a noite com a garrafa inteira e cada visita rendia prata
	Grana.adicionar(BarricaDaAdega.gorjeta_barrica()) # Fatia 1770: a barrica da adega descansava o vinho da casa no canto do porão e o fregues que provava da barrica da adega elogiava o corpo do vinho e cada visita rendia prata
	Grana.adicionar(AzeitonaDaAdega.gorjeta_azeitona()) # Fatia 1775: a azeitona da adega chegava no potinho junto da dose e o fregues que beliscava a azeitona da adega alongava a conversa no balcão e cada visita rendia prata
	Grana.adicionar(RapaduraDaAdega.gorjeta_rapadura()) # Fatia 1780: a rapadura da adega adoçava o cafezinho do balcão e o fregues que provava a rapadura da adega elogiava a lembrança do interior e cada visita rendia prata
	Grana.adicionar(SardinhaDaAdega.gorjeta_sardinha()) # Fatia 1785: a sardinha da adega vinha na tábua com a dose da casa e o fregues que petiscava a sardinha da adega pedia mais pão pra molhar e cada visita rendia prata
	Grana.adicionar(LinguicaDaAdega.gorjeta_linguica()) # Fatia 1790: a linguiça da adega assava na grelha da entrada e o fregues que provava a linguiça da adega pedia a dose da casa pra acompanhar e cada visita rendia prata
	Grana.adicionar(FarofaDaAdega.gorjeta_farofa()) # Fatia 1795: a farofa da adega vinha na cuscuzeira junto da dose e o fregues que pinicava a farofa da adega alongava a rodada no balcão e cada visita rendia prata
	Grana.adicionar(PresuntoDaAdega.gorjeta_presunto()) # Fatia 1800: o presunto da adega pendurava fatiado na sala do fundo e o fregues que provava o presunto da adega pedia a taça da casa junto e cada visita rendia prata
	Grana.adicionar(GoiabadaDaAdega.gorjeta_goiabada()) # Fatia 1805: a goiabada da adega vinha com o queijo na tábua do balcão e o fregues que provava a goiabada da adega lembrava da casa da avó e cada visita rendia prata
	Grana.adicionar(CastanhaDaAdega.gorjeta_castanha()) # Fatia 1810: a castanha da adega torrava na panela da entrada e o fregues que descascava a castanha da adega alongava a conversa com a dose e cada visita rendia prata
	Grana.adicionar(CanjicaDaAdega.gorjeta_canjica()) # Fatia 1815: a canjica da adega saía quentinha na caneca do inverno e o fregues que tomava a canjica da adega pedia o canudo de canela pra polvilhar e cada visita rendia prata
	Grana.adicionar(MandiocaDaAdega.gorjeta_mandioca()) # Fatia 1820: a mandioca da adega vinha cozida na cesta do fundo e o fregues que petiscava a mandioca da adega pedia a manteiga da casa pra regar e cada visita rendia prata
	Grana.adicionar(CafezinhoDaAdega.gorjeta_cafezinho()) # Fatia 1825: o cafezinho da adega passava na coador de pano do fundo e o fregues que aceitava o cafezinho da adega ficava a tarde no balcão e cada visita rendia prata
	Grana.adicionar(ProvoloneDaAdega.gorjeta_provolone()) # Fatia 1830: o provolone da adega grelhava na chapa da entrada e o fregues que puxava o provolone da adega pedia a dose da casa pra fechar a rodada e cada visita rendia prata
	Grana.adicionar(PolentaDaAdega.gorjeta_polenta()) # Fatia 1840: a polenta da adega fritava na frigideira do fim de semana e o fregues que provava a polenta da adega pedia a dose do sul pra acompanhar e cada visita rendia prata
	Grana.adicionar(BroaDaAdega.gorjeta_broa()) # Fatia 1850: a broa da adega esquentava no forno do fundo na hora do café e o fregues que partia a broa da adega pedia o café sem açúcar pra umedecer e cada visita rendia prata
	Grana.adicionar(QueijoProvoloneDaAdega.gorjeta_provolone()) # Fatia 1855: o queijo provolone da adega pendurava na corda do balcão inteiro e o fregues que ralava o queijo provolone da adega pedia a dose pra fechar a conta e cada visita rendia prata
	Grana.adicionar(GarrafaDeCristalDaAdega.gorjeta_cristal()) # Fatia 1860: a garrafa de cristal da adega brilhava na prateleira de cima e o fregues que pedia a garrafa de cristal da adega só servia pra visita ilustre e cada visita rendia prata
	Grana.adicionar(MatulaDaAdega.gorjeta_matula()) # Fatia 1865: a matula da adega chegava embrulhada no pano xadrez da tarde e o fregues que abria a matula da adega dividia o poço do almoço com o caixeiro e cada visita rendia prata
	Grana.adicionar(CodornaDaAdega.gorjeta_codorna()) # Fatia 1870: a codorna da adega chegava em conserva no pote de vidro da prateleira e o fregues que provava a codorna da adega pedia a dose branca pra lavar e cada visita rendia prata
	Grana.adicionar(ChinaDaAdega.gorjeta_china()) # Fatia 1875: a chinela da adega rangia no piso do porão entre os barris e o caixeiro que calçava a chinela da adega subia a escada com a caixa no ombro e cada visita rendia prata
	Grana.adicionar(BroaDeMilhoDaAdega.gorjeta_broamilho()) # Fatia 1880: a broa de milho da adega chegava quente no cesto de palha do caixeiro e o fregues que rachava a broa de milho da adega pedia a manteiga da lata e cada visita rendia prata
	Grana.adicionar(DoceDeAboboraDaAdega.gorjeta_doceabobora()) # Fatia 1885: o doce de abóbora da adega fervia na panela de fundo largo da cozinha e o fregues que provava o doce de abóbora da adega levava o pote pra sobremesa do domingo e cada visita rendia prata
	Grana.adicionar(QueijoMinasDaAdega.gorjeta_queijominas()) # Fatia 1890: o queijo minas da adega descansava no pano de prato da bancada e o fregues que cortava o queijo minas da adega pedia o café do meio da manhã pra acompanhar e cada visita rendia prata
	Grana.adicionar(VidroDeLicorDaAdega.gorjeta_licor()) # Fatia 1895: o vidro de licor da adega guardava o doce da fruta da estação no fundo do balcão e o fregues que brindava o vidro de licor da adega falava mais alto da vida e cada visita rendia prata
	Grana.adicionar(LaranjaBaiaDaAdega.gorjeta_laranjabaia()) # Fatia 1900: a laranja baía da adega empilhava no caixote do canto da porta e o fregues que espremia a laranja baía da adega levava o suco da manhã pro balcão e cada visita rendia prata
	Grana.adicionar(RolhaDeCorticaDaAdega.gorjeta_rolhacortica()) # Fatia 1910: a rolha de cortiça da adega estalava na abertura da garrafa reserva e o fregues que cheirava a rolha de cortiça da adega aprovava a safra antes do primeiro gole e cada visita rendia prata
	Grana.adicionar(TacaDeDegustacaoDaAdega.gorjeta_tacadegustacao()) # Fatia 1915: a taça de degustação da adega girava o vinho contra a luz da prateleira e o fregues que provava da taça de degustação da adega escolhia a garrafa no olho e cada visita rendia prata
	Grana.adicionar(GavetaDeCharutosDaAdega.gorjeta_gavetacharutos()) # Fatia 1920: a gaveta de charutos da adega guardava o fumo do santo do cheiro forte no fundo do balcão e o fregues que abria a gaveta de charutos da adega escolhia o palito com respeito e cada visita rendia prata
	Grana.adicionar(FunilDeAzeiteDaAdega.gorjeta_funilazeite()) # Fatia 1930: o funil de azeite da adega enchia o frasco do fregues da feira da semana e a visita que trazia o funil de azeite da adega garantia o filete sem derramar na prata e cada visita rendia prata
	Grana.adicionar(CaixaDeRolhasDaAdega.gorjeta_caixarolhas()) # Fatia 1935: a caixa de rolhas da adega colecionava a lembrança de cada garrafa aberta na mesa e o fregues que achava a da caixa de rolhas da adega celebrava a safra do casamento e cada visita rendia prata
	Grana.adicionar(BicaDeAguaDaAdega.gorjeta_bicaagua()) # Fatia 1940: a bica de água da adega jorrava o pouso da fonte no copo do viajante e o fregues que bebia da bica de água da adega sentava na caixa pra contar a estrada e cada visita rendia prata
	Grana.adicionar(TacaDeCafeDaAdega.gorjeta_tacacafe()) # Fatia 1945: a taça de café da adega aromava o torrado da fazenda no fundo do balcão e o fregues que sorria a taça de café da adega fechava a compra da semana no cheiro e cada visita rendia prata
	Grana.adicionar(PrateleiraDeErvasDaAdega.gorjeta_prateleiraervas()) # Fatia 1950: a prateleira de ervas da adega pendurava o alecrim da serra de cabeça pra baixo e o fregues que escolhia da prateleira de ervas da adega levava o amargo pro chá da noite e cada visita rendia prata
	Grana.adicionar(BarrilDeTintaDaAdega.gorjeta_barriltinta()) # Fatia 1955: o barril de tinta da adega emprestava a cor da fachada nova pro pintor da rua e o fregues que molhava a brocha no barril de tinta da adega pintava a vitrine de domingo e cada visita rendia prata
	Grana.adicionar(CaixaDeLaranjaDaAdega.gorjeta_caixalaranja()) # Fatia 1960: a caixa de laranja da adega cheirava o pomar da feira na entrada da loja e o fregues que levava a caixa de laranja da adega espremia o suco de domingo em casa e cada visita rendia prata
	Grana.adicionar(CadernoDeVendasDaAdega.gorjeta_cadernovendas()) # Fatia 1965: o caderno de vendas da adega anotava as fiadas do mes com a letra firme do dono e o fregues que olhava no caderno de vendas da adega pagava a fiado sem atraso e cada visita rendia prata
	Grana.adicionar(BalancaDePratosDaAdega.gorjeta_balancapratos()) # Fatia 1970: a balanca de pratos da adega pesava a louça da encomenda com o clique do ferro e o fregues que conferia na balanca de pratos da adega levava a dúzia certa sem reclamar e cada visita rendia prata
	Grana.adicionar(BarricaDoFundoDaAdega.gorjeta_barricafundo()) # Fatia 1975: a barrica do fundo da adega guardava o vinho da colheita com o cheiro da madeira velha e o fregues que provava da barrica do fundo da adega levava a garrafa embrulhada em jornal e cada visita rendia prata
	Grana.adicionar(PrateleiraDeTemperoDaAdega.gorjeta_prateleiratempero()) # Fatia 1980: a prateleira de tempero da adega cheirava o alecrim do sache da feira e o fregues que catou na prateleira de tempero da adega levou o tempero do domingo pro fogao e cada visita rendia prata
	Grana.adicionar(BarrilDeAzeiteDaAdega.gorjeta_barrilazeite()) # Fatia 1985: o barril de azeite da adega vertia o ouro da colheita na lata da encomenda e o fregues que encheu no barril de azeite da adega levou o tempero da salada da semana e cada visita rendia prata
	Grana.adicionar(CabacaDaAdega.gorjeta_cabaca()) # Fatia 1990: a cabaca da adega servia o caldo da feijoada com a concha de madeira e o fregues que repetiu a cabaca da adega limpou o prato com o pedaço do pão e cada visita rendia prata
	Grana.adicionar(FardoDePalhaDaAdega.gorjeta_fardopalha()) # Fatia 1995: o fardo de palha da adega embrulhava a vidraria da entrega com o fio de estopa e o fregues que recebeu o fardo de palha da adega abriu o pacote sem um estalo e cada visita rendia prata
	Grana.adicionar(EngradadoDeCervejaVaziaDaAdega.gorjeta_engradadovazia()) # Fatia 2000: o engradado de cerveja vazia da adega empilhava o retorno da semana com o tilintar do vidro e o fregues que devolveu o engradado de cerveja vazia da adega ganhou o desconto da dúzia e cada visita rendia prata
	Grana.adicionar(BaldeDeGeloDaAdega.gorjeta_baldegelo()) # Fatia 2005: o balde de gelo da adega resfriou a garrafa da comemoração com o zunido do gelo picado e o fregues que tirou do balde de gelo da adega brindou a conquista da semana e cada visita rendia prata
	Grana.adicionar(CaixaDeFosforoDaAdega.gorjeta_caixafosforo()) # Fatia 2010: a caixa de fosforo da adega accendeu o lampião do fundo com o riscar do palito e o fregues que comprou a caixa de fosforo da adega acendeu o fogão da janta e cada visita rendia prata
	Grana.adicionar(RolhaDeVidroDaAdega.gorjeta_rolhavidro()) # Fatia 2015: a rolha de vidro da adega fechou o vinho da guarda com o estalo de vidro lapidado e o fregues que guardou a rolha de vidro da adega colecionou a data da colheita e cada visita rendia prata
	Grana.adicionar(PipaDeVinhoDaAdega.gorjeta_pipavinho()) # Fatia 2020: a pipa de vinho da adega descansou na sombra da casa com as argolas firmes de sempre e o fregues que provou da pipa de vinho da adega e cada visita rendia prata
	Grana.adicionar(AlambiqueDeVoDaAdega.gorjeta_alambiquevo()) # Fatia 2025: o alambique da vo da adega borbulhou na cozinha do fundo com o cobre enegrecido de sempre e o fregues que provou o destilado do alambique da vo da adega e cada visita rendia prata
	Grana.adicionar(GarrafaTermicaDaAdega.gorjeta_garrafatermica()) # Fatia 2030: a garrafa termica da adega manteve o quentinho da bebida com a tampa apertada de sempre e o fregues que encheu o copo na garrafa termica da adega e cada visita rendia prata
	Grana.adicionar(VinhoDePanelaDaAdega.gorjeta_vinhopanela()) # Fatia 2035: o vinho de panela da adega esquentou a noite fria com as especiarias da receita de sempre e o fregues que sorveu o vinho de panela da adega e cada visita rendia prata
	Grana.adicionar(BalsaDePedraDaAdega.gorjeta_balsapedra()) # Fatia 2040: a balsa de pedra da adega segurou as garrafas do porão com a pedra fria de sempre e o fregues que escolheu a garrafa na balsa de pedra da adega e cada visita rendia prata
	Grana.adicionar(PipaDeCachacaDaAdega.gorjeta_pipacachaca()) # Fatia 2045: a pipa de cachaca da adega desceu a dose da curtição com a madeira curtida de sempre e o fregues que pediu a dose da pipa de cachaca da adega e cada visita rendia prata
	Grana.adicionar(PipaDoDestiladoDaAdega.gorjeta_pipadestilado()) # Fatia 2050: a pipa do destilado da adega envelheceu a aguardente da casa com a tora escura de sempre e o fregues que provou a dose da pipa do destilado da adega e cada visita rendia prata
	Grana.adicionar(CascoDoBarrilDaAdega.gorjeta_cascobarril()) # Fatia 2055: o casco do barril da adega guardou a lembrança da safra velha com as aduelas soltas de sempre e o fregues que ouviu a história do casco do barril da adega e cada visita rendia prata
	Grana.adicionar(ToneuDeMadeiraDaAdega.gorjeta_toneumadeira()) # Fatia 2060: o toneu de madeira da adega arredondou a guarda do vinho com as argolas ferrugentas de sempre e o fregues que girou a torneira do toneu de madeira da adega e cada visita rendia prata
	Grana.adicionar(PrateleiraDeSafraDaAdega.gorjeta_rateleirasafra()) # Fatia 2065: a prateleira de safra da adega organizou as garrafas por ano com as etiquetas amarelando de sempre e o fregues que caçou a safra na prateleira de safra da adega e cada visita rendia prata
	EstanteDeBarrisDaAdega.gorjeta_estbarris()
	RoloDeCordaDaAdega.gorjeta_rolocorda()
	BauDeFreteDaAdega.gorjeta_baufrete()
	CaixaDeUvaDaAdega.gorjeta_caixauva()
	EngradadoDeVidroDaAdega.gorjeta_engravidro()
	CaixaDeAlhoDaAdega.gorjeta_caixaalho()
	CaixaDeCebolaDaAdega.gorjeta_caixacebola()
	PipaDeQueijoDaAdega.gorjeta_pipaqueijo()
	TinaDeQueijoDaAdega.gorjeta_tinaqueijo()
	PrateleiraDeMolhoDaAdega.gorjeta_pratmolho()
	PrateleiraDeGarrafaDaAdega.gorjeta_pratgarrafa()
	TampaDoTonelDaAdega.gorjeta_tampatonel()
	CadeiraDePalhaDaAdega.gorjeta_cadeirapalha()
	MesaDeFeiraDaAdega.gorjeta_mesafeira()
	SacolaDeFeiraDaAdega.gorjeta_sacfeira()
	ColchaoDaAdega.gorjeta_colchaod()
	MesaDeBarrisDaAdega.gorjeta_mesabarris()
	EspelhoDePoraoDaAdega.gorjeta_espporao()
	BarrilDeCabecaDaAdega.gorjeta_barrilcab()
	CandieiroDaAdega.gorjeta_candieiro()
	XaleDaAdega.gorjeta_xale()
	PeneiraDaAdega.gorjeta_peneira()
	BicoDeGasDaAdega.gorjeta_bicogas()
	RabinhoDePorcoDaAdega.gorjeta_rabinho()
	CarvaoDaAdega.gorjeta_carvao()
	MelacoDaAdega.gorjeta_melaco()
	SacoDeCarvaoDaAdega.gorjeta_sacocarv()
	VasoDeManjericaoDaAdega.gorjeta_vasomanj()
	CasinhaDePassarinhoDaAdega.gorjeta_casinhapas()
	ColchaDaAdega.gorjeta_colcha()
	CortinaDaAdega.gorjeta_cortinaad()
	CdVelhoDaAdega.gorjeta_cdvelho()
	GavetaDeEspeciariasDaAdega.gorjeta_gavespice()
	RegadorDeLataDaAdega.gorjeta_regador()
	PrateleiraDeFerramentaDaAdega.gorjeta_pratferra()
	BaudeDaAdega.gorjeta_baude()
	MoringaDaAdega.gorjeta_moringa()
	SamovarDaAdega.gorjeta_samovar()
	DedalDaAdega.gorjeta_dedal()
	CaixaDeSabaoDaAdega.gorjeta_caixsabao()
	CachepoDaAdega.gorjeta_cachepo()
	BalaDeCobreDaAdega.gorjeta_balacobre()
	RasteloDaAdega.gorjeta_rastelo()
	CestaDeVimeDaAdega.gorjeta_cestavime()
	PortaGarrafaDaAdega.gorjeta_portagarr()
	TampaDeBarricaDaAdega.gorjeta_tampabarr()
	CascoDeBarrilDaAdega.gorjeta_cascobarr()
	EngradadoDeRetornoDaAdega.gorjeta_engradado()
	BicoDeLataDaAdega.gorjeta_bicolata()
	BalcaoDeVinhoDaAdega.gorjeta_balcaovinho()
	CaixaDeIsoporDaAdega.gorjeta_caixisopor()
	FunilDeOleoDaAdega.gorjeta_funoleo()
	CestoDeRoupaDaAdega.gorjeta_cestroupa()
	ContaGotasDaAdega.gorjeta_contagotas()
	CanecoDeAluminioDaAdega.gorjeta_canalu()
	BombaDeSifaoDaAdega.gorjeta_bomsifao()
	BalancaDeFiarDaAdega.gorjeta_balfiar()
	DoseiraDeCafeDaAdega.gorjeta_dosecafe()
	FruteiraDeVidroDaAdega.gorjeta_frutvidro()
	CoadorDeChaDaAdega.gorjeta_coadcha()
	TamborDeOleoDaAdega.gorjeta_tamboleo()
	PrateleiraDeDocesDaAdega.gorjeta_pradoces()
	BalancaDePratoDaAdega.gorjeta_balprato()
	CaixaDeCigarroDaAdega.gorjeta_caixcigar()
	BaldeDeChaoDaAdega.gorjeta_baldchao()
	CaixaDeDuziaDaAdega.gorjeta_caixduzia()
	LataDeCortarDaAdega.gorjeta_latcortar()
	BicoDeGaloDaAdega.gorjeta_bicgalo()
	MosquiteiroDaAdega.gorjeta_mosquit()
	CandeeiroDaAdega.gorjeta_candeeiro()
	TampaDeBarrilDaAdega.gorjeta_tampbarril()
	ComadreDaAdega.gorjeta_comadre()
	CuiasDaAdega.gorjeta_cuias()
	JarraoDeBarroDaAdega.gorjeta_jarraobarro()
	CuiasDeCaldoDaAdega.gorjeta_cuiascaldo()
	PrateleiraDePimentaDaAdega.gorjeta_pratpimenta()
	BarrilDePingaDaAdega.gorjeta_barrilpinga()
	CanoDeGasDaAdega.gorjeta_canogas()
	ChaleiraDaAdega.gorjeta_chaleira()
	CofreDaAdega.gorjeta_cofre()
	BalcaoVelhoDaAdega.gorjeta_balcaovelho()
	SifaoDaAdega.gorjeta_sifao()
	EixoDeBarrilDaAdega.gorjeta_eixobarril()
	TrempedeDaAdega.gorjeta_trempede()
	RodaDeQueijoDaAdega.gorjeta_rodaqueijo()
	PrumoDaAdega.gorjeta_prumo()
	ToneleDaAdega.gorjeta_tonele()
	JarrinhaDoAdego.gorjeta_jarrinha()
	AlambiqueDoAdego.gorjeta_alambique()
	BarbanteDaAdega.gorjeta_barbante()
	PipaDeTrabalhoDaAdega.gorjeta_pipadetrabalho()
	CordaoDaVarandaDoAdego.gorjeta_cordao()
	PaninhoDaMesaDoAdego.gorjeta_paninhomesa()
	TapetinhoDaPortaDoAdego.gorjeta_tapetinho()
	FunilDeLataDoAdego.gorjeta_funillata()
	BarricaDoAdego.gorjeta_barrica()
	MoringaDoAdego.gorjeta_moringa()
	CaixaDeUvaDoAdego.gorjeta_caixauva()
	PinguelaDoAdego.gorjeta_pinguela()
	MoringaDeCafeDoAdego.gorjeta_moringacafe()
	TampaDaMoringaDoAdego.gorjeta_tampamoringa()
	BaldeDoGeloDoBar.gorjeta_baldegelo()
	VaralzinhoDoAdego.gorjeta_varalzinho()
	RodoDoPisoDoAdego.gorjeta_rodo()
	TampaDaTermicaDoAdego.gorjeta_tampatermica()
	TampaDoBarrilDeAguaDoAdego.gorjeta_tampabarrilagua()
	CovaDaCebolaBrancaDoQuintal.gorjeta_covacebolabranca()
	CuiaDoBarrilDoAdego.gorjeta_cuiabarril()
	TapeteDaPortaDoAdego.gorjeta_tapeteporta()
	PedraDoFiltroDoAdego.gorjeta_pedrafiltro()
	XicaraDoFiltroDoAdego.gorjeta_xicarafiltro()
	PaninhoDoFiltroDoAdego.gorjeta_paninhofiltro()
	JarraDoLeiteDoAdego.gorjeta_jarraleite()
	TampaDoCoadorDoAdego.gorjeta_tampacoador()
	FunilDoLeiteDoAdego.gorjeta_funilleite()
	PanoDaTalhaDoAdego.gorjeta_panotalha()
	BaldeDaAguaDoAdego.gorjeta_baldeagua()
	TapecariaDoBancoDoAdego.gorjeta_tapecariabanco()
	PaninhoDoBaldeDoAdego.gorjeta_paninhobalde()
	TampaDoBaldeDoAdego.gorjeta_tampabalde()
	CortinaDaPortaDoAdego.gorjeta_cortinaporta()
	ColchaDoBancoDoAdego.gorjeta_colchabanco()
	PedraDaPortaDoAdego.gorjeta_pedraporta()
	ToalhaDoBancoDoAdego.gorjeta_toalhabanco()
	CortinaDaJanelaDoAdego.gorjeta_cortinajanela()
	EsteiraDoBancoDoAdego.gorjeta_esteirabanco()
	ToalhaDaVarandaDoAdego.gorjeta_toalhavaranda()
	TapeteDoBancoDoAdego.gorjeta_tapetebanco()
	FunilDaAguaDoAdego.gorjeta_funilagua()
	CortinaDaVarandaDoAdego.gorjeta_cortinavaranda()
	ColchaDaCadeiraDoAdego.gorjeta_colchacadeira()
	PortaDaTalhaDoAdego.gorjeta_portatalha()
	TapeteDaCadeiraDoAdego.gorjeta_tapetecadeira()
	ToalhaDaTalhaDoAdego.gorjeta_toalhatalha()
	CortinaDaCadeiraDoAdego.gorjeta_cortinacadeira()
	CopoDoDoseDoAdego.gorjeta_copodose()
	RolhaDaTalhaDoAdego.gorjeta_rolhatalha()
	CordinhaDoDoseDoAdego.gorjeta_cordinhadose()
	XicaraDaTalhaDoAdego.gorjeta_xicaratalha()
	ColchaDoDoseDoAdego.gorjeta_colchadose()
	ToalhaDaCadeiraDoAdego.gorjeta_toalhacadeira()
	PratinhoDoDoseDoAdego.gorjeta_pratinhodose()
	ToalhaDoBarrilDoAdego.gorjeta_toalhabarril()
	CumbucaDoDoseDoAdego.gorjeta_cumbucadose()
	RolhaDoBarrilDoAdego.gorjeta_rolhabarril()
	FunilDoBarrilDoAdego.gorjeta_funilbarril()
	TampaDoGarrafaoDoAdego.gorjeta_tampagarrafao()
	RolhaDoGarrafaoDoAdego.gorjeta_rolhagarrafao()
	FunilDoGarrafaoDoAdego.gorjeta_funilgarrafao()
	AlcaDaCuiaDoAdego.gorjeta_alcacuia()
	RolinhoDaCuiaDoAdego.gorjeta_rolinhocuia()
	AroDoBarrilDoAdego.gorjeta_arobarril()
	TorneirinhaDoBarrilDoAdego.gorjeta_torneirinhabarril()
	MesaDoBarrilDoAdego.gorjeta_mesabarril()
	PoncheiraDoBarrilDoAdego.gorjeta_poncheirabarril()
	TrempesDoBarrilDoAdego.gorjeta_trempesbarril()
	GrelhaDoBarrilDoAdego.gorjeta_grelhabarril()
	ChapaDoBarrilDoAdego.gorjeta_chapabarril()
	CascoDoBarrilDoAdego.gorjeta_cascobarril()
	TampaDaPoncheiraDoAdego.gorjeta_tampponcheira()
	BicaDoGarrafaoDoAdego.gorjeta_gorjeta_bicagarrafao()
	AlcaDoGarrafaoDoAdego.gorjeta_alcagarrafao()
	PezinhoDoGarrafaoDoAdego.gorjeta_pezinhogarrafao()
	CintaDoGarrafaoDoAdego.gorjeta_cintagarrafao()
	PescocoDoGarrafaoDoAdego.gorjeta_pescocogarrafao()
	BojoDoGarrafaoDoAdego.gorjeta_bojogarrafao()
	RotuloDoGarrafaoDoAdego.gorjeta_rotulogarrafao()
	BaseDoGarrafaoDoAdego.gorjeta_basegarrafao()
	CestoDoGarrafaoDoAdego.gorjeta_cestogarrafao()
	PipaDoGarrafaoDoAdego.gorjeta_pipagarrafao()
	VedanteDoGarrafaoDoAdego.gorjeta_vedantegarrafao()
	SeloDoGarrafaoDoAdego.gorjeta_selogarrafao()
	GargaloDoGarrafaoDoAdego.gorjeta_gargalogarrafao()
	BuchaDoGarrafaoDoAdego.gorjeta_buchagarrafao()
	GanchoDoGarrafaoDoAdego.gorjeta_ganchogarrafao()
	VimeDoGarrafaoDoAdego.gorjeta_vimegarrafao()
	EnfeiteDoGarrafaoDoAdego.gorjeta_enfeitegarrafao()
	FundoDoGarrafaoDoAdego.gorjeta_fundogarrafao()
	AsaDoGarrafaoDoAdego.gorjeta_asagarrafao()
	OmbroDoGarrafaoDoAdego.gorjeta_ombrogarrafao()
	BocalDoGarrafaoDoAdego.gorjeta_bocalgarrafao()
	RolhoDoGarrafaoDoAdego.gorjeta_rolhogarrafao()
	TorneiraDoGarrafaoDoAdego.gorjeta_torneiragarrafao()
	BicaDaPoncheiraDoAdego.gorjeta_gorjeta_bicaponcheira()
	RolinhoDoBarrilDoAdego.gorjeta_rolinhobarril()
	MangueiraDoBarrilDoAdego.gorjeta_mangueirabarril()
	PaletaDoBarrilDoAdego.gorjeta_paletabarril()
	AnelDoBarrilDoAdego.gorjeta_anelbarril()
	CubaDoBarrilDoAdego.gorjeta_cubabarril()
	BanquetaDoBarrilDoAdego.gorjeta_banquetabarril()
	TampinhaDoBarrilDoAdego.gorjeta_tampinhabarril()
	PapelaoDoBarrilDoAdego.gorjeta_papelaobarril()
	BoquilhaDoBarrilDoAdego.gorjeta_boquilhabarril()
	EtiquetaDoBarrilDoAdego.gorjeta_etiquetabarril()
	BicaDoBarrilDoAdego.gorjeta_bicabarril()
	CortinaDoBarrilDoAdego.gorjeta_cortinabarril()
	PaninhoDoBarrilNovoDoAdego.gorjeta_paninhobarrilnovo()
	CortinaDaTalhaDoAdego.gorjeta_cortinatalha()
	PaninhoDoGarrafaoDoAdego.gorjeta_paninhogarrafao()
	TampaDoDoseDoAdego.gorjeta_tampadose()
	PaninhoDoBarrilDoAdego.gorjeta_paninhobarril()
	FunilDoDoseDoAdego.gorjeta_funildose()
	CortinaDoDoseDoAdego.gorjeta_cortinadose()
	RolhaDoDoseDoAdego.gorjeta_rolhadose()
	PaninhoDoDoseDoAdego.gorjeta_paninhodose()
	FunilDaTalhaDoAdego.gorjeta_funilatalha()
	PaninhoDaTalhaDoAdego.gorjeta_paninhotalha()
	ToalhaDoDoseDoAdego.gorjeta_toalhadose()
	BandejaDoDoseDoAdego.gorjeta_bandejadose()
	TapeteDaTalhaDoAdego.gorjeta_tapetetalha()
	TampaDaTalhaDoAdego.gorjeta_tampatalha()
	GarrafaTermicaNovaDoAdego.gorjeta_termicanova()
	TalhaDoAdego.gorjeta_talha()
	BarrilDeAguaDoAdego.gorjeta_barrilagua()
	LampiaoDoAdego.gorjeta_lampiaoadego()
	TravesseiroDaRedinhaDoAdego.gorjeta_travesseiro()
	XicaraDePorcelanaDoAdego.gorjeta_xicara()
	PipaDeAguaDoAdego.gorjeta_pipaagua()
	GarrafaoDoAdego.gorjeta_garrafao()
	TapeteDaVarandaDoAdego.gorjeta_tapetevaranda()
	TampaDoBarrilDoAdego.gorjeta_tampabarril()
	TampaDeEsmalteDoAdego.gorjeta_tampaesmalte()
	BaciaDeLavarDoAdego.gorjeta_bacia()
	TorneiraDaVarandaDoAdego.gorjeta_torneiradavaranda()
	MoitaoDaAdega.gorjeta_moitao()
	PrensaDaAdega.gorjeta_prensa()
	PneuDaAdega.gorjeta_pneu()
	RaloDaAdega.gorjeta_ralo()
	PrateleiraDoFundoDaAdega.gorjeta_pratfundo()
	BarricaNovaDaAdega.gorjeta_barricanova()
	TabelaDePrecoDaAdega.gorjeta_tabelapreco()
	ManometroDaAdega.gorjeta_manometro()
	GamelaDeTirarCascaDaAdega.gorjeta_gamelacasca()
	ColherDePauDaAdega.gorjeta_colherpau()
	PeneiraDeFarinhaDaAdega.gorjeta_penefarinha()
	QuengaDaAdega.gorjeta_quenga()
	TabuleiroDaAdega.gorjeta_tabuleiro()
	BocaDoFornoDaAdega.gorjeta_bocaforno()
	BarrilDeChopeDaAdega.gorjeta_barrchope()
	FunilDeLataDaAdega.gorjeta_funillata()
	ColmeiaDaAdega.gorjeta_colmeia()
	LatinhaDaAdega.gorjeta_latinha()
	EsperaDaAdega.gorjeta_espera()
	PrensaDeFarinhaDaAdega.gorjeta_prensafarinha()
	LampiaoDeQueroseneDaAdega.gorjeta_lampqero()
	IsqueiroDaAdega.gorjeta_isqueiro()
	TapeteDeBorrachaDaAdega.gorjeta_tapborr()
	CanudoDeAcucarDaAdega.gorjeta_canudoacucar()
	PoteDeManteigaDaAdega.gorjeta_potemant()
	GavetaDaAdega.gorjeta_gaveta()
	CanecoDaAdega.gorjeta_caneco()
	CaixoteDaAdega.gorjeta_caixote()
	CorticaDaGarrafaDaAdega.gorjeta_cortica()
	CaixaDeMadeiraDaAdega.gorjeta_caixamad()
	PrateleiraDeCoposDaAdega.gorjeta_pratcopos()
	BalaioDeFeiraDaAdega.gorjeta_balaio()
	LampiaoDaAdega.gorjeta_lampad()
	DornaDeCachacaDaAdega.gorjeta_dornacach()
	CordaDePresuntoDaAdega.gorjeta_cordapresu()
	BarrilDeCervejaDaAdega.gorjeta_barrilcerv()
	TonelDeVinhoDaAdega.gorjeta_tonelvinho()
	CochoDeAzeitonaDaAdega.gorjeta_cochazeit()
	CilindroDeGasDaAdega.gorjeta_cilgas()
	TachoDeGoiabadaDaAdega.gorjeta_tachogoiabada()
	CaixaDePassasDaAdega.gorjeta_caixapassas()
	FunilDeVinhoDaAdega.gorjeta_funilvinho()
	VelaDoPoraoDaAdega.gorjeta_velaporao()
	BotaDeCouroDaAdega.gorjeta_botacouro()
	Grana.adicionar(AlambiqueDeMesaDaAdega.gorjeta_alambiquemesa()) # Fatia 1925: o alambique de mesa da adega destilava a amostra da cana nova em dose pequena e o fregues que provava do alambique de mesa da adega aprovava o lote com um aceno e cada visita rendia prata
	Grana.adicionar(FigoDaAdega.gorjeta_figo()) # Fatia 1905: o figo da adega chegava em calda no pote do balcão da sobremesa e o fregues que provava o figo da adega pedia a dose do sul pra lavar o doce e cada visita rendia prata
	Grana.adicionar(CaipirinhaDaAdega.gorjeta_caipirinha()) # Fatia 1845: a caipirinha da adega macetava o limão no pilão do balcão e o fregues que brindava a caipirinha da adega cantava o samba da rádio e cada visita rendia prata
	Grana.adicionar(CocadaDaAdega.gorjeta_cocada()) # Fatia 1835: a cocada da adega chegava doce do tabuleiro da cozinha e o fregues que mordia a cocada da adega lembrava do sertão na primeira mordida e cada visita rendia prata
	Grana.adicionar(CoberturaDeVidroDaAdega.gorjeta_vidro()) # Fatia 1365: a cobertura de vidro do balcão da adega mostrava o tira-gosto do dia sem poeira e o fregues que apontava o dedo no vidro já tinha decidido o almoço e cada visita rendia prata
	Grana.adicionar(BalancaDeFeiraDaAdega.gorjeta_balanca()) # Fatia 1355: a balança de dois pratos no balcão da adega pesava o queijo da serra com justiça e o fregues que conferia o peso saia confiando pra sempre e cada visita rendia prata
	Grana.adicionar(PesebreDaAdega.gorjeta_pesebre()) # Fatia 1345: o pesebre de barro no balcão da adega ficava armado o ano todo com os bonequinhos da vila e o fregues que trocava um boneco virava parte do presépio e cada visita rendia prata
	Grana.adicionar(RedeDeDescansoDaAdega.gorjeta_rede()) # Fatia 1335: a rede pendurada no alpendre da adega era a sesta da tarde de domingo e o fregues que cochilava nela acordava com a rodada servida e cada visita rendia prata
	Grana.adicionar(BarrilDeVinagreDaAdega.gorjeta_barril()) # Fatia 1325: o barril de vinagre no fundo da adega temperava a salada do tira-gosto e o fregues que provava levava um vidrinho pra casa e cada visita rendia prata
	Grana.adicionar(SeloDoVinhoDoAdega.gorjeta_selovinho()) # Fatia 3414: o selo de cera do vinho de casa lacrava a garrafa reservada pro fregues de longa data
	Grana.adicionar(TacaDoVinhoDoAdega.gorjeta_tacavinho()) # Fatia 3424: a taça de vinho na adega servia o gole devagar e alongava a conversa da roda
	Grana.adicionar(BuleDoVinhoDoAdega.gorjeta_bulevinho()) # Fatia 3434: o bule de vinho na adega servia o vinho da casa sem pressa e sem conta na lousa
	Grana.adicionar(VelaDeCeraDoAdega.gorjeta_velacera()) # Fatia 3446: a vela de cera na adega iluminava o cantinho frio e alongava a roda ate tarde
	Grana.adicionar(FrascosDeOleoEssencialDoAdega.gorjeta_essencial()) # Fatia 3461: os frascos de oleo essencial na adega perfumavam o cantinho e acalmavam a roda
	Grana.adicionar(QuadroDeAvisosDoAdega.gorjeta_avisos()) # Fatia 3466: o quadro de avisos na adega fixava recados da roda e guardava a conversa em pe
	Grana.adicionar(SaboneteiraDoChoaoDoAdega.gorjeta_saboneteira()) # Fatia 3471: a saboneteira do choao na adega guardava o sabonete seco e cheirava cozinha limpa
	Grana.adicionar(QuadroDeFotosDoAdega.gorjeta_fotos()) # Fatia 3476: o quadro de fotos na adega exponha a familia da roda e guarda a saudade
	Grana.adicionar(GarrafaDeAguardenteDoAdega.gorjeta_aguardente()) # Fatia 3478: a garrafa de aguardente na adega guardava a bebida da roda e aquecia a conversa
	Grana.adicionar(FrascosDeTemperoDoAdega.gorjeta_tempero()) # Fatia 3483: os frascos de tempero na adega guardavam o tempero da casa e perfumavam o jantar
	Grana.adicionar(FrascoDeMelDoAdega.gorjeta_mel()) # Fatia 3494: o frasco de mel na adega guardava o mel da colmeia e docia o cha da roda
	Grana.adicionar(FrascosDeErvasDoAdega.gorjeta_ervas()) # Fatia 3502: os frascos de ervas na adega guardavam as ervas da casa e perfumavam o cha
	Grana.adicionar(GarrafaDeAguaDoAdega.gorjeta_agua()) # Fatia 3508: a garrafa de agua na adega guardava a agua fresca da roda e refrescava a visita
	Grana.adicionar(TabuletaDeRecadosDoAdega.gorjeta_recados()) # Fatia 3522: a tabuleta de recados na adega anotava recado em recado e guardava a conversa
	Grana.adicionar(RadioDoAdega.gorjeta_radio()) # Fatia 3525: o radio da adega tocava a musica da roda e animava a visita
	Grana.adicionar(TabuletaDePrecosDoAdega.gorjeta_precos()) # Fatia 3542: a tabuleta de precos na adega anotava os precos da roda e evitava discussao na conta
	Grana.adicionar(SaboneteDeChoaoDoAdega.gorjeta_sabonete()) # Fatia 3562: o sabonete de choao na adega lavava as mao da visita e cheirava casa limpa
	Grana.adicionar(CestoDeFrutasDoAdega.gorjeta_frutas()) # Fatia 3568: O cesto de frutas da adega mantinha a visita fresca entre uma garrafa e outra.
	Grana.adicionar(CadeadoDoBaileDoAdega.gorjeta_baile()) # Fatia 3570: O cadeado do baile da adega travava o salon antes da filarmonica comecar.
	Grana.adicionar(VentosaDoAvisoDoAdega.gorjeta_aviso()) # Fatia 3571: A ventosa do aviso da adega segurava o cartel de precos mesmo com a porta abierta.
	Grana.adicionar(AvisoDePrecosDoAdega.gorjeta_precos()) # Fatia 3573: O aviso de precos da adega avisava o preco antes do gole, sem surpresa na conta.
	Grana.adicionar(CestoDeLimpezaDoAdega.gorjeta_limpeza()) # Fatia 3575: O cesto de limpeza da adega recolhia os copos que a roda havia deixado no chao.
	Grana.adicionar(LanternaDoSalaoDoAdega.gorjeta_luz()) # Fatia 3583: A lanterna do salao da adega iluminava a degustacao ate a ultima garrafa.
	Grana.adicionar(LampadaDeOleoDoAdega.gorjeta_oleo()) # Fatia 3590: A lampada de oleo da adega iluminava as garrafas mais velhas da colecao.
	Grana.adicionar(CandeeiroDoAdega.gorjeta_oleo()) # Fatia 3600: O candeeiro da adega espalhava uma luz quente sobre as garrafas antigas.
	Grana.adicionar(BalaoDeFestaDoAdega.gorjeta_festa()) # Fatia 3606: O balao de festa da adega decorava o salao para o aniversario da dona.
	Grana.adicionar(GarrafaoDeAguaDoAdega.gorjeta_agua()) # Fatia 3611: O garrafao de agua da adega mantinha a visita hidratada entre uma degustacao e outra.
	Grana.adicionar(AlicateDoAdega.gorjeta_alicate()) # Fatia 3616: O alicate da adega abria as garrafas velhas sem quebrar a rolha.
	Grana.adicionar(CinzeiroDoAdega.gorjeta_cinzero()) # Fatia 3621: O cinzeiro da adega recolhia as pontas de cigarro do salao.
	Grana.adicionar(BuchaDeLimpezaDoAdega.gorjeta_limpeza()) # Fatia 3624: A bucha de limpeza da adega removia a poeira dos toneis de vinho.
	Grana.adicionar(TorneiraDoAdega.gorjeta_torneira()) # Fatia 3631: A torneira da adega servia a agua fresquinha para a degustacao.
	Grana.adicionar(BombonaDoAdega.gorjeta_vinho()) # Fatia 3641: A bombona da adega guardava o vinho especial para a ocasiao da dona.
	Grana.adicionar(TermometroDoAdega.gorjeta_temperatura()) # Fatia 3645: O termometro da adega controlava a temperatura ideal das garrafas.
	Grana.adicionar(DecanterDoAdega.gorjeta_decanter()) # Fatia 3651: O decanter da adega arejava o vinho especial antes de servir a visita.
	Grana.adicionar(RoloDeFitaDoAdega.gorjeta_fita()) # Fatia 3655: O rolo de fita da adega lacrava as caixas de garrafas da entrega.
	Grana.adicionar(CaixoteDeVinhoDoAdega.gorjeta_vinho()) # Fatia 3661: O caixote de vinho da adega transportava as garrafas com cuidado.
	Grana.adicionar(BarometroDoAdega.gorjeta_pressao()) # Fatia 3665: O barometro da adega indicava a pressao ideal para a conservacao do vinho.
	Grana.adicionar(AmpolaDoAdega.gorjeta_vinho()) # Fatia 3671: A ampola da adega guardava uma amostra especial do vinho da casa.
	Grana.adicionar(HigrometroDoAdega.gorjeta_umidade()) # Fatia 3675: O higrometro da adega controlava a umidade ideal dos toneis de vinho.
	Grana.adicionar(GarrafaDeVinhoDoAdega.gorjeta_garrafa()) # Fatia 3681: A garrafa de vinho da adega envelhecia no tono para a ocumpiao especial.
	Grana.adicionar(AnemometroDoAdega.gorjeta_vento()) # Fatia 3685: O anemometro da adega media a ventilacao do salao de degustacao.
	Grana.adicionar(TaquilhaDoAdega.gorjeta_vinhos()) # Fatia 3691: A taquilha da adega guardava as garrafas especiais da colecao da dona.
	Grana.adicionar(PluviometroDoAdega.gorjeta_chuva()) # Fatia 3695: O pluviometro da adega media a chuva que caia sobre o telhado.
	Grana.adicionar(PrateleiraDoAdega.gorjeta_garrafas()) # Fatia 3701: A prateleira da adega organizava as garrafas por ano de safra.
	Grana.adicionar(UmidimetroDoAdega.gorjeta_umidade()) # Fatia 3705: O umidimetro da adega media a umidade do ar no salao de degustacao.
	Grana.adicionar(GaveteiroDoAdega.gorjeta_gavetas()) # Fatia 3711: O gaveteiro da adega guardava os acessorios de degustacao da dona.
	Grana.adicionar(TermografoDoAdega.gorjeta_temperatura()) # Fatia 3715: O termografo da adega registrava a temperatura do salao ao longo do dia.
	Grana.adicionar(GavetaDoAdega.gorjeta_gaveta()) # Fatia 3721: A gaveta da adega guardava as rolhas e os acessorios da degustacao.
	Grana.adicionar(TermohigrigrafoDoAdega.gorjeta_clima()) # Fatia 3725: O termohigrigrafo da adega registrava temperatura e umidade do salao.
	Grana.adicionar(CompartimentoDoAdega.gorjeta_compartimentos()) # Fatia 3731: O compartimento da adega guardava as garrafas raras da colecao.
	Grana.adicionar(HigrigrafoDoAdega.gorjeta_umidade()) # Fatia 3735: O higrigrafo da adega registrava a umidade do ar no salao.
	Grana.adicionar(CompartimentoDeGarrafasDoAdega.gorjeta_garrafas()) # Fatia 3741: O compartimento de garrafas da adega organizava a colecao por tipo.
	Grana.adicionar(HigrigrafoDeParedeDoAdega.gorjeta_umidade()) # Fatia 3745: O higrigrafo de parede da adega monitorava a umidade do salao.
	Grana.adicionar(CompartimentoDeAcessoriosDoAdega.gorjeta_acessorios()) # Fatia 3751: O compartimento de acessorios da adega guardava os itens de degustacao.
	Grana.adicionar(HigrigrafoDeTetoDoAdega.gorjeta_umidade()) # Fatia 3755: O higrigrafo de teto da adega monitorava a umidade do ar no salao.
	Grana.adicionar(CompartimentoDeRolhasDoAdega.gorjeta_rolhas()) # Fatia 3761: O compartimento de rolhas da adega guardava as rolhas de reposicao.
	Grana.adicionar(HigrigrafoDeChaoDoAdega.gorjeta_umidade()) # Fatia 3765: O higrigrafo de chao da adega monitorava a umidade do ambiente.
	Grana.adicionar(CompartimentoDeTampasDoAdega.gorjeta_tampas()) # Fatia 3771: O compartimento de tampas da adega guardava as tampas de reposicao.
	Grana.adicionar(HigrigrafoDeBalcaoDoAdega.gorjeta_umidade()) # Fatia 3775: O higrigrafo de balcao da adega monitorava a umidade do atendimento.
	Grana.adicionar(CompartimentoDeCapsulasDoAdega.gorjeta_capsulas()) # Fatia 3781: O compartimento de capsulas da adega guardava as capsulas de reposicao.
	Grana.adicionar(HigrigrafoDeGuicheDoAdega.gorjeta_umidade()) # Fatia 3785: O higrigrafo de guiche da adega monitorava a umidade do atendimento.
	Grana.adicionar(CompartimentoDeBicosDoAdega.gorjeta_bicos()) # Fatia 3791: O compartimento de bicos da adega guardava os bicos de reposicao das garrafas.
	Grana.adicionar(HigrigrafoDeMesaDoAdega.gorjeta_umidade()) # Fatia 3795: O higrigrafo de mesa da adega monitorava a umidade do ambiente.
	Grana.adicionar(CompartimentoDeValvulasDoAdega.gorjeta_valvulas()) # Fatia 3801: O compartimento de valvulas da adega guardava as valvulas de reposicao.
	Grana.adicionar(HigrigrafoDePortaDoAdega.gorjeta_umidade()) # Fatia 3805: O higrigrafo de porta da adega monitorava a umidade do salao.
	Grana.adicionar(ArmarioDoAdega.gorjeta_armazenagem()) # Fatia 3811: O armario da adega guardava os acessorios de degustacao.
	Grana.adicionar(ClimometroDoAdega.gorjeta_clima()) # Fatia 3815: O climometro da adega monitorava o clima do salao de degustacao.
	Grana.adicionar(ArmarioDeVinhosDoAdega.gorjeta_vinhos()) # Fatia 3821: O armario de vinhos da adega guardava as garrafas da colecao da dona.
	Grana.adicionar(ClimometroDeParedeDoAdega.gorjeta_clima()) # Fatia 3825: O climometro de parede da adega monitorava o clima do salao.
	Grana.adicionar(ArmarioDeGarrafasDoAdega.gorjeta_garrafas()) # Fatia 3831: O armario de garrafas da adega organizava a colecao por tipo.
	Grana.adicionar(ClimometroDeTetoDoAdega.gorjeta_clima()) # Fatia 3835: O climometro de teto da adega monitorava o clima do salao.
	Grana.adicionar(ArmarioDeTampasDoAdega.gorjeta_tampas()) # Fatia 3841: O armario de tampas da adega guardava as tampas de reposicao.
	Grana.adicionar(ClimometroDeChaoDoAdega.gorjeta_clima()) # Fatia 3845: O climometro de chao da adega monitorava o clima do ambiente.
	Grana.adicionar(GuardaChuvaDoAdega.gorjeta_guardachuva()) # Fatia 3851: O guarda-chuva da adega protegia a entrada nos dias de chuva.
	Grana.adicionar(TermometroDeConservacaoDoAdega.gorjeta_conservacao()) # Fatia 3856: O termometro de conservacao da adega monitorava a temperatura dos items.
	Grana.adicionar(DesumidificadorDeArDoAdega.gorjeta_umidade_3861()) # Fatia 3861: O desumidificador de ar da adega controlava a umidade do ambiente.
	Grana.adicionar(GeladeiraDeLaticiniosDoAdega.gorjeta_laticinios()) # Fatia 3866: A geladeira de laticinios da adega conservava os produtos frios.
	Grana.adicionar(AquecedorDeAguaDoAdega.gorjeta_aquecedor()) # Fatia 3871: O aquecedor de agua da adega preparava agua quente para os produtos.
	Grana.adicionar(ClimatizadorDeVinhosDoAdega.gorjeta_vinhos_3876()) # Fatia 3876: O climatizador de vinhos da adega mantinha a temperatura ideal.
	Grana.adicionar(ResfriadorDeAguaDoAdega.gorjeta_resfriador()) # Fatia 3881: O resfriador de agua da adega mantinha a agua fresca para os produtos.
	Grana.adicionar(TermostatoDeCavaDoAdega.gorjeta_cava_3886()) # Fatia 3886: O termostato de cava da adega controlava a climatizacao dos vinhos.
	Grana.adicionar(ResfriadorDeVinhosDoAdega.gorjeta_resfriador_vinhos()) # Fatia 3891: O resfriador de vinhos da adega mantinha as garrafas frias.
	Grana.adicionar(TermostatoDeGarrafasDoAdega.gorjeta_garrafas_3896()) # Fatia 3896: O termostato de garrafas da adega controlava a temperatura dos vinhos.
	Grana.adicionar(ResfriadorDeCervejasDoAdega.gorjeta_cervejas()) # Fatia 3901: O resfriador de cervejas da adega mantinha as garrafas geladas.
	Grana.adicionar(TermostatoDeQueijosDoAdega.gorjeta_queijos()) # Fatia 3906: O termostato de queijos da adega controlava a temperatura da cava.
	Grana.adicionar(ResfriadorDeSucosDoAdega.gorjeta_sucos()) # Fatia 3911: O resfriador de sucos da adega mantinha as bebidas frescas.
	Grana.adicionar(TermostatoDeVinhosDoAdega.gorjeta_termostato_vinhos()) # Fatia 3916: O termostato de vinhos da adega controlava a temperatura da cava.
	Grana.adicionar(ResfriadorDeAguaDoAdegaLote3921.gorjeta_resfriador_agua()) # Fatia 3921: O resfriador de agua da adega mantinha a agua fresca para os produtos.
	Grana.adicionar(TermostatoDeCervejasDoAdega.gorjeta_termostato_cervejas()) # Fatia 3926: O termostato de cervejas da adega controlava a temperatura das garrafas.
	Grana.adicionar(ResfriadorDeLeiteDoAdega.gorjeta_leite_3931()) # Fatia 3931: O resfriador de leite da adega mantinha os produtos frescos.
	Grana.adicionar(TermostatoDeLeiteDoAdega.gorjeta_termostato_leite()) # Fatia 3936: O termostato de leite da adega controlava a temperatura dos produtos.
	Grana.adicionar(ResfriadorDeQueijosDoAdega.gorjeta_queijos_resfriador()) # Fatia 3941: O resfriador de queijos da adega mantinha os produtos frescos.
	Grana.adicionar(TermostatoDeSucosDoAdega.gorjeta_termostato_sucos()) # Fatia 3946: O termostato de sucos da adega controlava a temperatura das bebidas.
	Grana.adicionar(ResfriadorDeManteigaDoAdega.gorjeta_manteiga()) # Fatia 3951: O resfriador de manteiga da adega mantinha os produtos frescos.
	Grana.adicionar(TermostatoDeManteigaDoAdega.gorjeta_termostato_manteiga()) # Fatia 3956: O termostato de manteiga da adega controlava a temperatura dos produtos.
	Grana.adicionar(ResfriadorDeIogurteDoAdega.gorjeta_iogurte()) # Fatia 3961: O resfriador de iogurte da adega mantinha os produtos frescos.
	Grana.adicionar(TermostatoDeIogurteDoAdega.gorjeta_termostato_iogurte()) # Fatia 3966: O termostato de iogurte da adega controlava a temperatura dos produtos.
	Grana.adicionar(ResfriadorDeOvosDoAdega.gorjeta_ovos_3971()) # Fatia 3971: O resfriador de ovos da adega mantinha os produtos frescos.
	Grana.adicionar(TermostatoDeOvosDoAdega.gorjeta_termostato_ovos()) # Fatia 3976: O termostato de ovos da adega controlava a temperatura dos produtos.
	Grana.adicionar(ResfriadorDeCremeDoAdega.gorjeta_creme()) # Fatia 3981: O resfriador de creme da adega mantinha os produtos frescos.
	Grana.adicionar(TermostatoDeCremeDoAdega.gorjeta_termostato_creme()) # Fatia 3986: O termostato de creme da adega controlava a temperatura dos produtos.
	Grana.adicionar(ResfriadorDeRequeijaoDoAdega.gorjeta_requeijao()) # Fatia 3991: O resfriador de requeijao da adega mantinha os produtos frescos.
	Grana.adicionar(TermostatoDeRequeijaoDoAdega.gorjeta_termostato_requeijao()) # Fatia 3996: O termostato de requeijao da adega controlava a temperatura dos produtos.
	Grana.adicionar(ResfriadorDeRicotaDoAdega.gorjeta_ricota()) # Fatia 4001: O resfriador de ricota da adega mantinha os produtos frescos.
	Grana.adicionar(TermostatoDeRicotaDoAdega.gorjeta_termostato_ricota()) # Fatia 4006: O termostato de ricota da adega controlava a temperatura dos produtos.
	Grana.adicionar(ResfriadorDeRicotaDoAdegaLote4011.gorjeta_ricota_resfriador()) # Fatia 4011: O resfriador de ricota da adega mantinha os produtos frescos.
	Grana.adicionar(TermostatoDeRicotaDoAdegaLote4016.gorjeta_termostato_ricota_4016()) # Fatia 4016: O termostato de ricota da adega controlava a temperatura dos produtos.
	Grana.adicionar(ResfriadorDeQueijoDoAdega.gorjeta_queijo_resfriador()) # Fatia 4021: O resfriador de queijo da adega mantinha os produtos frescos.
	Grana.adicionar(TermostatoDeQueijoDoAdega.gorjeta_termostato_queijo()) # Fatia 4026: O termostato de queijo da adega controlava a temperatura dos produtos.
	Grana.adicionar(ResfriadorDeIogurteDoAdegaLote4031.gorjeta_iogurte_resfriador_4031()) # Fatia 4031: O resfriador de iogurte da adega mantinha os produtos frescos.
	Grana.adicionar(TermostatoDeIogurteDoAdegaLote4036.gorjeta_termostato_iogurte_4036()) # Fatia 4036: O termostato de iogurte da adega controlava a temperatura dos produtos.
	Grana.adicionar(ResfriadorDeManteigaDoAdegaLote4041.gorjeta_manteiga_resfriador_4041()) # Fatia 4041: O resfriador de manteiga da adega mantinha os produtos frescos.
	Grana.adicionar(TermostatoDeManteigaDoAdegaLote4046.gorjeta_termostato_manteiga_4046()) # Fatia 4046: O termostato de manteiga da adega controlava a temperatura dos produtos.
	Grana.adicionar(ResfriadorDeQueijoDoAdegaLote4051.gorjeta_queijo_resfriador_4051()) # Fatia 4051: O resfriador de queijo da adega mantinha os produtos frescos.
	Grana.adicionar(TermostatoDeQueijoDoAdegaLote4056.gorjeta_termostato_queijo_4056()) # Fatia 4056: O termostato de queijo da adega controlava a temperatura dos produtos.
	Grana.adicionar(ResfriadorDeQueijoDoAdegaLote4061.gorjeta_queijo_resfriador_4061()) # Fatia 4061: O resfriador de queijo da adega mantinha os produtos frescos.
	Grana.adicionar(TermostatoDeQueijoDoAdegaLote4066.gorjeta_termostato_queijo_4066()) # Fatia 4066: O termostato de queijo da adega controlava a temperatura dos produtos.
	Grana.adicionar(ResfriadorDeQueijoDoAdegaLote4071.gorjeta_queijo_resfriador_4071()) # Fatia 4071: O resfriador de queijo da adega mantinha os produtos frescos.
	Grana.adicionar(TermostatoDeQueijoDoAdegaLote4076.gorjeta_termostato_queijo_4076()) # Fatia 4076: O termostato de queijo da adega controlava a temperatura dos produtos.
	Grana.adicionar(ResfriadorDeQueijoDaAdega.gorjeta_resfriador_de_queijo_da_adega()) # Fatia 4081: O resfriador de queijo da adega foi adicionado ao jogo.
	Grana.adicionar(TermostatoDeQueijoDaAdega.gorjeta_termostato_de_queijo_da_adega()) # Fatia 4086: O termostato de queijo da adega foi adicionado ao jogo.
	Grana.adicionar(ResfriadorDeIogurteDaAdega.gorjeta_resfriador_de_iogurte_da_adega()) # Fatia 4091: O resfriador de iogurte da adega foi adicionado ao jogo.
	Grana.adicionar(TermostatoDeIogurteDaAdega.gorjeta_termostato_de_iogurte_da_adega()) # Fatia 4096: O termostato de iogurte da adega foi adicionado ao jogo.
	Grana.adicionar(ResfriadorDeManteigaDaAdega.gorjeta_resfriador_de_manteiga_da_adega()) # Fatia 4101: O resfriador de manteiga da adega foi adicionado ao jogo.
	Grana.adicionar(TermostatoDeManteigaDaAdega.gorjeta_termostato_de_manteiga_da_adega()) # Fatia 4106: O termostato de manteiga da adega foi adicionado ao jogo.
	Grana.adicionar(ResfriadorDeRicotaDaAdega.gorjeta_resfriador_de_ricota_da_adega()) # Fatia 4111: O resfriador de ricota da adega foi adicionado ao jogo.
	Grana.adicionar(TermostatoDeRicotaDaAdega.gorjeta_termostato_de_ricota_da_adega()) # Fatia 4116: O termostato de ricota da adega foi adicionado ao jogo.
	Grana.adicionar(ResfriadorDeCremeDaAdega.gorjeta_resfriador_de_creme_da_adega()) # Fatia 4121: O resfriador de creme da adega foi adicionado ao jogo.
	Grana.adicionar(TermostatoDeCremeDaAdega.gorjeta_termostato_de_creme_da_adega()) # Fatia 4126: O termostato de creme da adega foi adicionado ao jogo.
	Grana.adicionar(ResfriadorDeQueijoDaAdegaLote4131.gorjeta_resfriador_de_queijo_da_adega_4131()) # Fatia 4131: O resfriador de queijo da adega foi adicionado ao jogo.
	Grana.adicionar(TermostatoDeQueijoDaAdegaLote4136.gorjeta_termostato_de_queijo_da_adega_4136()) # Fatia 4136: O termostato de queijo da adega foi adicionado ao jogo.
	Grana.adicionar(ResfriadorDeIogurteDaAdegaLote4141.gorjeta_resfriador_de_iogurte_da_adega_4141()) # Fatia 4141: O resfriador de iogurte da adega foi adicionado ao jogo.
	Grana.adicionar(TermostatoDeIogurteDaAdegaLote4146.gorjeta_termostato_de_iogurte_da_adega_4146()) # Fatia 4146: O termostato de iogurte da adega foi adicionado ao jogo.
	Grana.adicionar(ResfriadorDeLeiteDaAdegaLote4151.gorjeta_resfriador_de_leite_da_adega()) # Fatia 4151: O resfriador de leite da adega foi adicionado ao jogo.
	Grana.adicionar(TermostatoDeCremeDaAdegaLote4156.gorjeta_termostato_de_creme_da_adega()) # Fatia 4156: O termostato de creme da adega foi adicionado ao jogo.
	Grana.adicionar(ResfriadorDeNataDaAdegaLote4161.gorjeta_resfriador_de_nata_da_adega()) # Fatia 4161: O resfriador de nata da adega foi adicionado ao jogo.
	Grana.adicionar(TermostatoDeManteigaDaAdegaLote4166.gorjeta_termostato_de_manteiga_da_adega()) # Fatia 4166: O termostato de manteiga da adega foi adicionado ao jogo.
	Grana.adicionar(ResfriadorDeRequeijaoDaAdegaLote4171.gorjeta_resfriador_de_requeijao_da_adega()) # Fatia 4171: O resfriador de requeijao da adega foi adicionado ao jogo.
	Grana.adicionar(TermostatoDeCoalhoDaAdegaLote4176.gorjeta_termostato_de_coalho_da_adega()) # Fatia 4176: O termostato de coalho da adega foi adicionado ao jogo.
	return true
