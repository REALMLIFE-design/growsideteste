extends RefCounted
class_name BarDoPixote

## O Bar do Pixote: comprador de oleo fora do baile. Aporta qualquer
## hora do dia, mas paga menos: R$55 a unidade contra os R$75 do baile.
## Conveniencia custa caro — e o Calor do aperto de mao continua o mesmo.

const PRECO_OLEO_DO_BAR := 55

static var compras_no_bar := 0

static func comprar_oleo() -> int:
	if OleoDoSet.oleo <= 0:
		return -1
	OleoDoSet.oleo -= 1
	OleoDoSet.oleos_vendidos += 1
	Calor.adicionar(OleoDoSet.CALOR_VENDA_OLEO)
	Grana.adicionar(PRECO_OLEO_DO_BAR)
	Grana.adicionar(CanecaDoPixote.gorjeta_bar()) # Fatia 305: a caneca do balcao deixa a gorjeta de rodada
	Grana.adicionar(CortinaDoBar.gorjeta_freguesia()) # Fatia 314: a cortina xadrez rende a gorjeta da freguesia
	Grana.adicionar(SinucaDoBar.aposta_tacada()) # Fatia 321: a sinuca do canto rende a aposta da tacada
	Grana.adicionar(DadoDaMesa.aposta_girando()) # Fatia 334: o dado do balcao rende a aposta girando
	Grana.adicionar(PetiscoDaCasa.porcao_casa()) # Fatia 350: a tabua da casa rende o gorjeta do petisco
	Grana.adicionar(TacoDaSinuca.mesa_limpa()) # Fatia 378: o taco encerado rende a gorjeta da mesa limpa
	Grana.adicionar(PortaCoposDoBar.gorjeta_cortica()) # Fatia 400: o porta-copos de cortiça rende a gorjeta da mesa sem marquinha
	Grana.adicionar(GuardanapoDoBar.gorjeta_mesinha()) # Fatia 410: o guardanapo de papel grosso rende a gorjeta da mesinha limpa
	Grana.adicionar(PalitoDoBar.gorjeta_palito()) # Fatia 427: o potinho de palitos rende a gorjeta do freguês ruminando
	Grana.adicionar(CardápioDoBar.gorjeta_cardapio()) # Fatia 441: o cardápio plastificado rende a gorjeta do pedido rápido
	Grana.adicionar(AmpulhetaDoBar.gorjeta_tempo()) # Fatia 482: a ampulheta do balcão rende a gorjeta do tempo bem dado
	Grana.adicionar(LuminosoDoBar.gorjeta_luminoso()) # Fatia 505: o luminoso de neon rende a gorjeta de quem entra pelo brilho
	Grana.adicionar(PizarraDoBar.gorjeta_pizarra()) # Fatia 529: a pizarra rende a gorjeta de quem confere o preço no quadro
	Grana.adicionar(CasquinhaDoBar.gorjeta_casquinha()) # Fatia 543: a casquinha rende a gorjeta de quem croque antes do primeiro gole
	Grana.adicionar(AmendoimDoBar.gorjeta_amendoim()) # Fatia 1228: o potinho de amendoim no balcao do bar salgava a boca e o fregues que salgava pedia outra rodada e cada punhado rendia prata
	Grana.adicionar(PlacaDeNeonDoBar.gorjeta_neon()) # Fatia 1234: a placa de neon amarela na janela do bar acendia quando escurecia e o fregues de longe ja sabia onde era o ponto e cada visita rendia prata
	Grana.adicionar(CavaquinhoDoBar.gorjeta_cavaco()) # Fatia 1239: o cavaquinho encostado no balcao do bar puxava roda de samba no fim de tarde e a visita que sabia o refrao ficava ate fechar e cada visita rendia prata
	Grana.adicionar(FliperamaDoBar.gorjeta_fliperama()) # Fatia 1244: o fliperama no canto do bar puxava fila de quem queria bater o recorde do galo e a visita ficava jogando ate tarde e cada visita rendia prata
	Grana.adicionar(GeladeiraDoBar.gorjeta_geladeira()) # Fatia 1249: a geladeira branca do bar mantinha a gelada no ponto certo e a visita abria a porta e ja sentia o ar gelado e ficava mais uma e cada visita rendia prata
	Grana.adicionar(ToalhaVermelhaDoBar.gorjeta_toalha()) # Fatia 1258: a toalha vermelha xadrez no balcão do bar dava cara de casa pro boteco e a visita sentava como se fosse na mesa da mãe e cada visita rendia prata e cada visita rendia prata
	Grana.adicionar(JukeboxDoBar.gorjeta_juke()) # Fatia 1263: a jukebox no fundo do bar tocava a escolha da visita por uma moeda e a roda de música no meio da noite puxava dança e cada visita rendia prata e cada visita rendia prata
	Grana.adicionar(PortaChavesDoBar.gorjeta_chaves()) # Fatia 1268: o porta-chaves de couro atrás do balcão do bar guardava a chave do boteco com fita vermelha e a visita que esquecia a chave dormia na calçada segura e cada visita rendia prata
	Grana.adicionar(PlacaDeSaidaDoBar.gorjeta_saida()) # Fatia 1273: a placa de SAIDA luminosa acima da porta do bar mostrava o caminho pro fregues bêbado e a visita saia pela porta certa sem derrubar o copo e cada visita rendia prata
	Grana.adicionar(EspelhoDoBar.gorjeta_espelho()) # Fatia 1278: o espelho grande atrás do balcão do bar devolvia o sorriso de quem tomava a primeira e a visita se olhava arrumava o cabelo e pedia mais uma e cada visita rendia prata
	Grana.adicionar(AbridorDeParedeDoBar.gorjeta_abridor()) # Fatia 1283: o abridor parafusado na porta do bar abria a gelada com um estalo e o som do estalo chamava o próximo da fila e cada visita rendia prata
	Grana.adicionar(PalpiteiroDoBar.gorjeta_palpite()) # Fatia 1288: o caderninho de palpite no balcão do bar guardava o placar que cada um chutava pro jogo de domingo e quem acertava ganhava a gelada da casa e cada visita rendia prata
	Grana.adicionar(CortininhaDoBar.gorjeta_cortininha()) # Fatia 1293: a cortininha de renda na janela do bar deixava entrar a luz da tarde em pedaços e a visita sentava no feixe de luz e pedia a última e cada visita rendia prata
	Grana.adicionar(QuadroDeRecordeDoBar.gorjeta_recorde()) # Fatia 1298: o quadro de giz com os recordes do fliperama do bar despertava rivalidade boa e a visita jogava mais uma ficha pra subir no quadro e cada visita rendia prata
	Grana.adicionar(PortaDentesDoBar.gorjeta_dentes()) # Fatia 1303: o porta-dentes de porcelana atrás do balcão do bar guardava o dente de ouro do seu Zé e a história do dente rendia uma rodada inteira de conversa e cada visita rendia prata
	Grana.adicionar(CestoDeLataDoBar.gorjeta_cesto()) # Fatia 1308: o cesto de lata galvanizado no canto do bar recolhia as tampinhas de gelada e a visita que acertava a tampinha no cesto ganhava aplauso da roda e cada visita rendia prata
	Grana.adicionar(BolaDeBilharDoBar.gorjeta_bola()) # Fatia 1313: a bola oito encostada no balcão do bar era o trofeu da mesa de sinuca da noite e a visita que embolsava oito chamava a rodada e cada visita rendia prata
	Grana.adicionar(PortaGuardanapoDoBar.gorjeta_guardanapo()) # Fatia 1318: o porta-guardanapo de lata no balcão do bar segurava o guardanapo contra o vento da porta e a visita anotava o recado da rodada nele e cada visita rendia prata
	Grana.adicionar(SinucaDeLataDoBar.gorjeta_sinuca()) # Fatia 1328: a sinuca de lata no canto do bar era o passatempo da espera e a visita que fazia a cobra subir ganhava a vez na mesa de sinuca de verdade e cada visita rendia prata
	Grana.adicionar(CofreDeTampinhaDoBar.gorjeta_cofre()) # Fatia 1338: o cofre de lata embaixo do balcão do bar guardava as tampinhas da semana e a visita que quebrava o cofre no sábado pagava a rodada com a troca e cada visita rendia prata
	Grana.adicionar(PortaLimonadaDoBar.gorjeta_limonada()) # Fatia 1348: o porta-limonada de vidro no balcão do bar guardava o refresco do domingo e a visita que servia a própria limonada virava da família da casa e cada visita rendia prata
	Grana.adicionar(GavetaDeNaipesDoBar.gorjeta_naipes()) # Fatia 1358: a gaveta de naipes no canto do bar guardava o baralho de todas as rodadas e a visita que embaralhava o baralho na mão chamava a mesa pro truco e cada visita rendia prata
	Grana.adicionar(MesinhaDeDominóDoBar.gorjeta_domino()) # Fatia 1368: a mesinha de dominó na varanda do bar era o arrasto da tarde e a visita que batia o dominó na mesa chamava atenção da rua inteira pra partida e cada visita rendia prata
	Grana.adicionar(ApitoDaRodadaDoBar.gorjeta_apito()) # Fatia 1373: o apito pendurado no pescoço do dono do bar anunciava a rodada grátis da noite e a visita que ouvia o apito corria pro balcão antes do colega e cada visita rendia prata
	Grana.adicionar(SifaoDeCervejaDoBar.gorjeta_sifao()) # Fatia 1378: o sifão de cerveja atrás do balcão do bar enche a caneca da roda sem espuma demais e a visita que puxava o sifão ganhava respeito da fila e cada visita rendia prata
	Grana.adicionar(EscadinhaDeBarDoBar.gorjeta_escadinha()) # Fatia 1383: a escadinha de dois degraus na porta do bar era o assento do observador da rua e a visita que sentava na escadinha contava os carros e a fofoca da tarde e cada visita rendia prata
	Grana.adicionar(TampaDeBarrilDoBar.gorjeta_tampabarril()) # Fatia 1388: a tampa de barril pendurada na parede do bar servia de bandeja da rodada e a visita que carregava a tampa cheia não derrubava uma gota e cada visita rendia prata
	Grana.adicionar(QuadroDeClassificaçãoDoBar.gorjeta_classificacao()) # Fatia 1393: o quadro de classificação na parede do bar anotava o campeão do dominó do mês e a visita que subia no quadro ganhava a foto pendurada emoldurada e cada visita rendia prata
	Grana.adicionar(GeloDeLataDoBar.gorjeta_gelo()) # Fatia 1398: a lata de gelo embaixo do balcão do bar gelava a gelada da tarde e a visita que pescava o gelo com a mão ganhava a fama de dono da caneca mais fria e cada visita rendia prata
	Grana.adicionar(CaixaDeMusicaDoBar.gorjeta_musica()) # Fatia 1403: a caixa de música antiga no canto do bar tocava o lambari da moda antiga e a visita que pedia a música dançava com a cadeira na cozinha e cada visita rendia prata
	Grana.adicionar(CanecoDeAluminioDoBar.gorjeta_caneco()) # Fatia 1408: o caneco de alumínio congelado no freezer do bar estalava de frio e a visita que ouvia o estalo do caneco já pedia a gelada antes de sentar e cada visita rendia prata
	Grana.adicionar(MuralDeRecadosDoBar.gorjeta_muralrecado()) # Fatia 1413: o mural de recados na porta do bar pendurava o bilhete da rodada de sábado e a visita que deixava o recado voltava no dia marcado sem falta e cada visita rendia prata
	Grana.adicionar(GeladeiraDePortaAbertaDoBar.gorjeta_geladeirabar()) # Fatia 1418: a geladeira de porta aberta com cortina de plástico no bar mostrava o estoque da noite e a visita que abria a geladeira sentia o frio escorrer pelo braço e escolhia a gelada na hora e cada visita rendia prata
	Grana.adicionar(PortaTrecoDaCozinhaDoBar.gorjeta_portatreco()) # Fatia 1423: o porta-treco atrás da cozinha do bar guardava o abridor, o ralador e o palito da rodada e a visita que pedia qualquer treco ouvia o dono achar no escuro de olho fechado e cada visita rendia prata
	Grana.adicionar(TabuletaDeNeonDoBar.gorjeta_tabuletaneon()) # Fatia 1428: a tabuleta de neon vermelho na parede do bar piscava o nome da casa e a visita que vinha de longe guiava pelo brilho e chegava na rodada e cada visita rendia prata
	Grana.adicionar(SinoDaPortaDoBar.gorjeta_sinoporta()) # Fatia 1433: o sino de bronze na porta do bar anunciava cada entrada e a visita que entrava ouvia o ding-dong e a mesa do fundo já gritava senta aqui e cada visita rendia prata
	Grana.adicionar(CoolerDaCervejaDoBar.gorjeta_cooler()) # Fatia 1438: o cooler branco atrás do balcão do bar guardava a gelada de trás e a visita que pedia a de trás sabia que era a mais gelada do dia e cada visita rendia prata
	Grana.adicionar(MesaDeSinucaDoBar.gorjeta_sinuca()) # Fatia 1443: a mesa de sinuca no salão do bar sediava o campeonato da vila e a visita que encaçapava a oito pagava a rodada inteira da mesa e cada visita rendia prata
	Grana.adicionar(RádioDoBalcãoDoBar.gorjeta_radio()) # Fatia 1448: o rádio de pilha no balcão do bar tocava a moda de viola e a visita que ouvia o sanfona puxava o dedo no ritmo da garrafa e cada visita rendia prata
	Grana.adicionar(ToalhaDaMesaDoBar.gorjeta_toalhamesa()) # Fatia 1453: a toalha xadrez da mesa do bar era lavada todo sábado e a visita que sentava na mesa enxuta pedia a gelada e a conversa ia até o meio-dia e cada visita rendia prata
	Grana.adicionar(CinzeiroDaMesaDoBar.gorjeta_cinzeiro()) # Fatia 1458: o cinzeiro de vidro da mesa do bar marcava a rodada dos antigos e a visita que sentava no acento de sempre batia a brisa no cinzeiro antes de falar e cada visita rendia prata
	Grana.adicionar(CofreDoBar.gorjeta_cofre()) # Fatia 1463: o cofre de lata embaixo do balcão do bar guardava o troco da semana e a visita que ouvia o cofre rangendo sabia que a conta do freguês tava paga e cada visita rendia prata
	Grana.adicionar(PortaGuardaChuvaDoBar.gorjeta_portagchuva()) # Fatia 1468: o porta-guarda-chuva de lata na porta do bar juntava os guarda-chuva da chuva e a visita que esquecia o guarda-chuva voltava na outra tarde buscar e tomava outra gelada e cada visita rendia prata
	Grana.adicionar(CabideiroDoBar.gorjeta_cabideiro()) # Fatia 1473: o cabideiro de madeira atrás da porta do bar guardava o chapéu do freguês e a visita que pendurava o chapéu no cabideiro já sabia que ia demorar na conversa e cada visita rendia prata
	Grana.adicionar(CaveDoBar.gorjeta_cave()) # Fatia 1478: a cave embaixo do bar guardava a garrafa rara da casa e a visita que descia a escada da cave voltava com a história da garrafa que ninguém abriu e cada visita rendia prata
	Grana.adicionar(BandejaDoBar.gorjeta_bandeja()) # Fatia 1483: a bandeja de flanela no braço do garçom do bar equilibrava a rodada inteira e a visita que via a bandeja chegar já arrumava o espaço na mesa e cada visita rendia prata
	Grana.adicionar(TachoDoBar.gorjeta_tacho()) # Fatia 1488: o tacho de cobre no fogão do bar fritava o torresmo da rodada e a visita que ouvia o torresmo chiando no tacho pedia a gelada logo pra acompanhar e cada visita rendia prata
	Grana.adicionar(TábuaDeFriosDoBar.gorjeta_tabuafrios()) # Fatia 1493: a tábua de frios no balcão do bar apresentava o queijo e a salame da semana e a visita que provava a tábua pedia o vinho da casa pra fechar e cada visita rendia prata
	Grana.adicionar(EsterilizadorDoBar.gorjeta_esterilizador()) # Fatia 1498: o esterilizador de copo no balcão do bar lavava o copo na hora e a visita que via o copo fervendo no esterilizador pedia a gelada com confiança dobrada e cada visita rendia prata
	Grana.adicionar(ApitoDoBar.gorjeta_apito()) # Fatia 1503: o apito pendurado no balcão do bar apitava a chegada da rodada e a visita que ouvia o apito levantava a mão pedindo a sua junto e cada visita rendia prata
	Grana.adicionar(RegistroDoBar.gorjeta_registro()) # Fatia 1508: o registro de bronze no chão do bar virava o valvula da história e a visita que girava o registro ouvia o cano da casa responder num baque seco e cada visita rendia prata
	Grana.adicionar(CoadorDoBar.gorjeta_coador()) # Fatia 1513: o coador de pano pendurado no balcão do bar passava o café da madrugada e a visita que chegava de madrugada tomava o café do coador com o dono e cada visita rendia prata
	Grana.adicionar(RolhaDoBar.gorjeta_rolha()) # Fatia 1518: a rolha de cortiça no balcão do bar guardava a garrafa aberta da casa e a visita que pedia um dedo de vinho elogiava a rolha que conservava e cada visita rendia prata
	Grana.adicionar(CanecaDeEstanhoDoBar.gorjeta_canecaestanho()) # Fatia 1523: a caneca de estanho do bar passava de mão em mão na mesa do fundo e a visita que bebia da caneca virava compadre do dono e cada visita rendia prata
	Grana.adicionar(VitrolaDoBar.gorjeta_vitrola()) # Fatia 1528: a vitrola de disco no canto do bar tocava o saudade da noite e a visita que pedia a música ficava até o disco acabar e cada visita rendia prata
	Grana.adicionar(TorneiraDeChoppDoBar.gorjeta_torneirachopp()) # Fatia 1533: a torneira de chopp do bar corria o colarinho da rodada e a visita que cantava o brinde esperava a espuma assentar e cada visita rendia prata
	Grana.adicionar(QuadroDeFotosDoBar.gorjeta_quadrofotos()) # Fatia 1538: o quadro de fotos do bar guardava as turmas de todas as décadas e a visita que se achava no quadro pedia a foto pra levar e cada visita rendia prata
	Grana.adicionar(GarrafaTérmicaDoBar.gorjeta_termica()) # Fatia 1543: a garrafa térmica do bar guardava o café da mesa de dominó e a visita que servia o cafezinho dos amigos ficava mais uma rodada e cada visita rendia prata
	Grana.adicionar(LousaDoBar.gorjeta_lousa()) # Fatia 1548: a lousa de giz do bar anunciava o prato do dia e a visita que lia o prato na lousa já sentava pra experimentar e cada visita rendia prata
	Grana.adicionar(PaliteiroDoBar.gorjeta_paliteiro()) # Fatia 1553: o paliteiro de madeira do bar fechava o almoço da turma e a visita que pegava o palito começava a conversa da tarde e cada visita rendia prata
	Grana.adicionar(CofreDoTrocoDoBar.gorjeta_cofre()) # Fatia 1558: o cofre do troco do bar guardava a moeda da rodada do fim de semana e a visita que ouvia o tilintar do cofre já pedia a conta fiada e cada visita rendia prata
	Grana.adicionar(SuporteDeGuardanapoDoBar.gorjeta_guardanapo()) # Fatia 1563: o suporte de guardanapo do bar segurava o guardanapo da refeição de pressa e a visita que pegava o guardanapo enrolava o sanduíche da viagem e cada visita rendia prata
	Grana.adicionar(BaldeDeGeloDoBar.gorjeta_balde()) # Fatia 1568: o balde de gelo do bar refrescava a garrafa da mesa do fundo e a visita que servia a gelada do balde esticava a conversa da tarde e cada visita rendia prata
	Grana.adicionar(JarrinhaDeSucoDoBar.gorjeta_suco()) # Fatia 1573: a jarrinha de suco do bar servia o suco de graviola da manhã e a visita que tomava o suco da jarrinha pedia o copo cheio até a borda e cada visita rendia prata
	Grana.adicionar(TripéDeViolãoDoBar.gorjeta_violao()) # Fatia 1578: o tripé de violão do bar esperava a roda de samba da sexta e a visita que pegava o violão do tripé virava a noite em serenata e cada visita rendia prata
	Grana.adicionar(PipoqueiraDoBar.gorjeta_pipoca()) # Fatia 1583: a pipoqueira do bar estourava a pipoca do jogo de domingo e a visita que roubava a punhada da pipoqueira ficava pro segundo tempo e cada visita rendia prata
	Grana.adicionar(CopoAmericanoDoBar.gorjeta_copo()) # Fatia 1588: o copo americano do bar media a rodada da mesa de baralho e a visita que brinda no copo americano pedia a segunda rodada da casa e cada visita rendia prata
	Grana.adicionar(SuporteDeChavesDoBar.gorjeta_chaves()) # Fatia 1593: o suporte de chaves do bar guardava a chave do depósito da cerveja e a visita que pedia a chave do freezer virava o sócio do estoque e cada visita rendia prata
	Grana.adicionar(AventalDoBar.gorjeta_avental()) # Fatia 1598: o avental do bar carregava a mancha da dose derramada do balcão e o fregues que via o avental sujo sabia que a noite foi boa e cada visita rendia prata
	Grana.adicionar(QuadroDeRecadosDoBar.gorjeta_quadro()) # Fatia 1603: o quadro de recados do bar guardava o bilhete do fregues que devia a dose de ontem e a visita que lia o quadro ria do recado antigo e cada visita rendia prata
	Grana.adicionar(ToalhaDeMesaDoBar.gorjeta_toalha()) # Fatia 1608: a toalha de mesa do bar cobria a mesa do baralho da noite e a visita que jogava sobre a toalha respeitava a regra da casa e cada visita rendia prata
	Grana.adicionar(SinetaDoBar.gorjeta_sineta()) # Fatia 1613: a sineta do bar anunciava a última dose da madrugada e a visita que ouvia a sineta pedia a dose da despedida e cada visita rendia prata
	Grana.adicionar(PortaCopoDoBar.gorjeta_portacopo()) # Fatia 1618: o porta-copo do bar enfileirava o copo limpo de cabeça pra baixo no balcão e o fregues que pegava o copo do porta-copo sabia que a rodada era servida na hora e cada visita rendia prata
	Grana.adicionar(FósforoDoBar.gorjeta_fosforo()) # Fatia 1623: o fósforo do bar acendia o cigarro da prosa no balcão e o fregues que riscava o fósforo da casa oferecia a primeira brasa da conversa e cada visita rendia prata
	Grana.adicionar(BandejaDeAmendoimDoBar.gorjeta_amendoim()) # Fatia 1628: a bandeja de amendoim do bar abria a roda da mesa do meio-dia e a visita que descascava o amendoim da bandeja demorava a tarde inteira e cada visita rendia prata
	Grana.adicionar(AbajurDoBar.gorjeta_abajur()) # Fatia 1633: o abajur do bar iluminava a mesa da última roda da noite e o fregues que sentava no canto do abajur pedia a dose da mesa iluminada e cada visita rendia prata
	Grana.adicionar(GuardanapoDePanoDoBar.gorjeta_pano()) # Fatia 1638: o guardanapo de pano do bar embrulhava a fatia da torta da tarde e a visita que recebia o guardanapo de pano sabia que era freguês da casa e cada visita rendia prata
	Grana.adicionar(PalhinhaDoBar.gorjeta_palhinha()) # Fatia 1643: a palhinha do bar tocava a valsa do provérbio do copo do refresco e o fregues que misturava a dose com a palhinha bebia devagar a tarde e cada visita rendia prata
	Grana.adicionar(PrateleiraDoBar.gorjeta_prateleira()) # Fatia 1648: a prateleira do bar enfileirava a garrafa do rótulo antigo no fundo iluminado do balcão e o fregues que apontava na prateleira pedia a dose rara e cada visita rendia prata
	Grana.adicionar(AbridorDeGarrafaDoBar.gorjeta_abridor()) # Fatia 1653: o abridor de garrafa do bar pendurava na corda do balcão e o fregues que estalava a tampa no abridor pedia a primeira gelada da roda e cada visita rendia prata
	Grana.adicionar(MesinhaDoBar.gorjeta_mesinha()) # Fatia 1658: a mesinha do bar pousava o copo da conversa na calçada em frente ao balcão e a visita que ocupava a mesinha virava o dono da calçada e cada visita rendia prata
	Grana.adicionar(GeloDoBar.gorjeta_gelo()) # Fatia 1663: o gelo do bar estalava no copo da dose da tarde e o fregues que pedia o gelo da casa garantia a rodada mais fria da rua e cada visita rendia prata
	Grana.adicionar(AperitivoDoBar.gorjeta_aperitivo()) # Fatia 1668: o aperitivo do bar abria a conversa na tirinha da casa e o fregues que aceitava o aperitivo do bar ficava pra rodada inteira e cada visita rendia prata
	Grana.adicionar(EscumadeiraDoBar.gorjeta_escumadeira()) # Fatia 1673: a escumadeira do bar tirava a espuma da fritura do balcão e o fregues que via a escumadeira do bar em ação pedia a porção de novo e cada visita rendia prata
	Grana.adicionar(TremocoDoBar.gorjeta_tremoco()) # Fatia 1678: o tremoço do bar temperava a tigela da mesa de bar e o fregues que descascava o tremoço do bar esticava a prosa da rodada e cada visita rendia prata
	Grana.adicionar(PetiscoDoBar.gorjeta_petisco()) # Fatia 1683: o petisco do bar chegava de graça com a primeira rodada e o fregues que provava o petisco do bar ficava pra segunda e cada visita rendia prata
	Grana.adicionar(DedoDuroDoBar.gorjeta_dedoduro()) # Fatia 1688: o dedo-duro do bar apontava a fofoca da rua do balcão e o fregues que comprava o dedo-duro do bar sabia a novidade antes de todos e cada visita rendia prata
	Grana.adicionar(SambaDoBar.gorjeta_samba()) # Fatia 1693: o samba do bar arrebentava na caixa de som da calçada e o fregues que entrava no samba do bar puxava a roda até de madrugada e cada visita rendia prata
	Grana.adicionar(ChopeDoBar.gorjeta_chope()) # Fatia 1698: o chope do bar descia gelado da torneira da parede e o fregues que pedia o chope do bar levantava a rodada da noite e cada visita rendia prata
	Grana.adicionar(CanecaDoBar.gorjeta_caneca()) # Fatia 1703: a caneca do bar tinha o nome do fregues gravado no cabo e o dono da caneca do bar tinha a mesa garantida e cada visita rendia prata
	Grana.adicionar(DadoDoBar.gorjeta_dado()) # Fatia 1708: o dado do bar decidia quem pagava a rodada no balcão de madeira e a visita que jogava o dado do bar apostava a vez da mesa e cada visita rendia prata
	Grana.adicionar(FosqueiroDoBar.gorjeta_fosqueiro()) # Fatia 1713: o fósqueiro do bar acendia o cigarro da prosa no balcão e o fregues que pedia o fogo do fósqueiro do bar puxava o assunto da noite e cada visita rendia prata
	Grana.adicionar(DoseDiaDoBar.gorjeta_dosedia()) # Fatia 1718: a dose do dia do bar saía em promoção no lousa do balcão e o fregues que caçava a dose do dia do bar chegava antes do meio-dia e cada visita rendia prata
	Grana.adicionar(CopoLongoDoBar.gorjeta_copolongo()) # Fatia 1723: o copo longo do bar servia o refresco da tarde com duas rodadas de gelo e o fregues que pedia o copo longo do bar ficava até o sol se pôr e cada visita rendia prata
	Grana.adicionar(ChinelinhoDoBar.gorjeta_chinelinho()) # Fatia 1728: o chinelinho do bar esperava o fregues da casa na porta da cozinha e quem calçava o chinelinho do bar tinha cadeira cativa no balcão e cada visita rendia prata
	Grana.adicionar(GuardaSolDoBar.gorjeta_guardasol()) # Fatia 1733: o guarda-sol do bar sombreava a mesa da calçada no calor da tarde e o fregues que ocupava o guarda-sol do bar virava cliente da sombra e cada visita rendia prata
	Grana.adicionar(FosforinhoDoBar.gorjeta_fosforinho()) # Fatia 1738: o fosforinho do bar acendia de graça no pote do balcão e o fregues que pegava o fosforinho do bar devolvia o pote cheio no outro dia e cada visita rendia prata
	Grana.adicionar(AzulejoDoBar.gorjeta_azulejo()) # Fatia 1743: o azulejo do bar brilhava na parede do balcão com a cena da cidade antiga e o fregues que olhava o azulejo do bar via a rua de trinta anos atrás e cada visita rendia prata
	Grana.adicionar(ComandaDoBar.gorjeta_comanda()) # Fatia 1748: a comanda do bar anotava o pedido do fregues no papel picado do balcão e o fregues que assinava a comanda do bar voltava pra zerar a dívida na sexta e cada visita rendia prata
	Grana.adicionar(CervejeiraDoBar.gorjeta_cervejeira()) # Fatia 1753: a cervejeira do bar guardava a cerveja trincando atrás do balcão e o fregues que pescava na cervejeira do bar voltava com a turma inteira no dia de calor e cada visita rendia prata
	Grana.adicionar(CoqueteleiraDoBar.gorjeta_coqueteleira()) # Fatia 1758: a coqueteleira do bar girava o drinque da casa no balcão e o fregues que pedia a coqueteleira do bar brindava com o drinque da noite e cada visita rendia prata
	Grana.adicionar(ChoppeiraDoBar.gorjeta_choppeira()) # Fatia 1763: a choppeira do bar puxava o colarinho perfeito no balcão e o fregues que provava da choppeira do bar pedia a segunda antes de acabar a primeira e cada visita rendia prata
	Grana.adicionar(AcarajeDoBar.gorjeta_acaraje()) # Fatia 1768: o acarajé do bar chegava quentinho da frigideira no balcão e o fregues que provava o acarajé do bar pedia o segundo com pimenta e cada visita rendia prata
	Grana.adicionar(LuminariaDoBar.gorjeta_luminaria()) # Fatia 1773: a luminária do bar baixava a luz na mesa do canto e o fregues que escolhia a luminária do bar ficava a noite toda conversando e cada visita rendia prata
	Grana.adicionar(PastelDoBar.gorjeta_pastel()) # Fatia 1778: o pastel do bar fritava crocante na hora no fundo do balcão e o fregues que mordia o pastel do bar pedia logo o par e cada visita rendia prata
	Grana.adicionar(CanudoDoBar.gorjeta_canudo()) # Fatia 1783: o canudo do bar sorteava a frase da semana dentro do copo e o fregues que puxava o canudo do bar mostrava a frase pra mesa e cada visita rendia prata
	Grana.adicionar(BatataDoBar.gorjeta_batata()) # Fatia 1788: a batata do bar saía fumaçando na cumbuca do centro e o fregues que beliscava a batata do bar pedia outra cumbuca pra mesa e cada visita rendia prata
	Grana.adicionar(GuaranaDoBar.gorjeta_guarana()) # Fatia 1793: o guaraná do bar estourava o bib no balcão da tarde e a molecada que pedia o guaraná do bar voltava da escola com a turma toda e cada visita rendia prata
	Grana.adicionar(IscaDoBar.gorjeta_isca()) # Fatia 1798: a isca do bar chegava crocante no palito da tábua e o fregues que pinicava a isca do bar pedia a dose gelada pra acompanhar e cada visita rendia prata
	Grana.adicionar(PorcaoDoBar.gorjeta_porcao()) # Fatia 1803: a porção do bar chegava grande na travessa do centro e o fregues que dividia a porção do bar pedia a outra pra mesa dividir de novo e cada visita rendia prata
	Grana.adicionar(SucoDoBar.gorjeta_suco()) # Fatia 1808: o suco do bar batia a laranja na hora na coifa do balcão e o fregues que pedia o suco do bar esperava vendo a fruta ser cortada e cada visita rendia prata
	Grana.adicionar(RefriDoBar.gorjeta_refri()) # Fatia 1813: o refri do bar gelava na casinha de isopor atrás do balcão e a molecada que pedia o refri do bar juntava as tampinhas pra coleção e cada visita rendia prata
	Grana.adicionar(EscondidinhoDoBar.gorjeta_escondidinho()) # Fatia 1818: o escondidinho do bar saía gratinado na travessa de barro e o fregues que provava o escondidinho do bar pedia a receita pro dono e cada visita rendia prata
	Grana.adicionar(CaldoDoBar.gorjeta_caldo()) # Fatia 1823: o caldo do bar esquentava a noite fria no bule do balcão e o fregues que tomava o caldo do bar pedia o pão da casa pra mergulhar e cada visita rendia prata
	Grana.adicionar(MilhoDoBar.gorjeta_milho()) # Fatia 1828: o milho do bar estourava na panela com manteiga da casa e o fregues que dividia o milho do bar pedia o segundo com o mesmo par de garfos e cada visita rendia prata
	Grana.adicionar(CuscuzDoBar.gorjeta_cuscuz()) # Fatia 1838: o cuscuz do bar vaporizava na panela do amanhecer e o fregues que abria o cuscuz do bar pedia o ovo frito em cima pra começar o dia e cada visita rendia prata
	Grana.adicionar(SucoDaFarinhaDoBar.gorjeta_sucofarinha()) # Fatia 1848: o suco da farinha do bar misturava a fruta na hora no liquidificador velho e o fregues que pedia o suco da farinha do bar tomava dois copos sem pensar e cada visita rendia prata
	Grana.adicionar(ChinelaoDoBar.gorjeta_chinelao()) # Fatia 1858: o chinela do bar ficava no canto pra quem quisesse tirar o sapato no fim da noite e o fregues que calçava o chinela do bar virava meia hora contando caso e cada visita rendia prata
	Grana.adicionar(AguaDeCocoDoBar.gorjeta_aguacoco()) # Fatia 1868: a água de coco do bar chegava verde no isopor da entrada e o fregues que pedia a água de coco do bar mandava cortar o topo na hora com o facão e cada visita rendia prata
	Grana.adicionar(CafeCoadoDoBar.gorjeta_cafecoado()) # Fatia 1878: o café coado do bar pingava devagar no coador de pano do balcão e o fregues que esperava o café coado do bar já pedia o pão na chapa junto e cada visita rendia prata
	Grana.adicionar(CaldoDeCanaDoBar.gorjeta_caldocana()) # Fatia 1883: o caldo de cana do bar escorria da moenda na esquina do balcão e o fregues que tomava o caldo de cana do bar pedia gelo e limão pra gelar a tarde e cada visita rendia prata
	Grana.adicionar(PastelDeFeiraDoBar.gorjeta_pastelfeira()) # Fatia 1888: o pastel de feira do bar chegava quente no saco de papel da feira de domingo e o fregues que mordia o pastel de feira do bar queimava a língua sem se importar e cada visita rendia prata
	Grana.adicionar(FogaoDoBar.gorjeta_fogao()) # Fatia 1893: o fogão do bar assobiava na boca do fundo da cozinha antes do almoço e o fregues que ouvia o fogão do bar acender já pedia a reserva da mesa da janela e cada visita rendia prata
	Grana.adicionar(XerezDaCasaDoBar.gorjeta_xerez()) # Fatia 1898: o xerez da casa do bar ficava na garrafa de vidro escuro da prateleira alta e o fregues que pedia o xerez da casa do bar brindava no copo pequeno da dose da casa e cada visita rendia prata
	Grana.adicionar(ChucaDeTrelicaDoBar.gorjeta_chucatrelica()) # Fatia 1908: a chuca de treliça do bar mantinha o copo gelado na água corrente da pia e o fregues que bebia do copo da chuca de treliça do bar elogiava o gelo que não faltava e cada visita rendia prata
	Grana.adicionar(PaoNaChapaDoBar.gorjeta_paonachapa()) # Fatia 1913: o pão na chapa do bar estalava na manteiga da chapa quente do balcão e o fregues que pedia o pão na chapa do bar levava o café junto sem esperar e cada visita rendia prata
	Grana.adicionar(SaquinhoDeAlgodaoDoBar.gorjeta_saquinhoalgodao()) # Fatia 1918: o saquinho de algodão do bar limpava o copo na dúvida da rodada e o fregues que recebia o saquinho de algodão do bar brindava na confiança da casa e cada visita rendia prata
	Grana.adicionar(TacaDeSucoDoBar.gorjeta_tacasuco()) # Fatia 1928: a taça de suco do bar servia o limonada com casca na borda do copo longo e o fregues que pedia a taça de suco do bar jurava que a casa tinha o limão mais amargo do bairro e cada visita rendia prata
	Grana.adicionar(ColherDePauDoBar.gorjeta_colherpau()) # Fatia 1933: a colher de pau do bar mexia o feijão da marmita no fogão do fundo e o fregues que provava da colher de pau do bar aprovava o tempero da casa sem farejar e cada visita rendia prata
	Grana.adicionar(EspelhoDaPortaDoBar.gorjeta_espelhoporta()) # Fatia 1938: o espelho da porta do bar devolvia o peixe antes de entrar e o fregues que conferia o espelho da porta do bar arrumava a gola da camisa pra rodada da noite e cada visita rendia prata
	Grana.adicionar(AbridorDoBolsoDoBar.gorjeta_abridorbolso()) # Fatia 1943: o abridor do bolso do bar estalava a tampa no caixo do avental do dono e o fregues que ouvia o abridor do bolso do bar já erguia a caneca no meio da conversa e cada visita rendia prata
	Grana.adicionar(CinzeiroDeLataDoBar.gorjeta_cinzeirolata()) # Fatia 1948: o cinzeiro de lata do bar colecionava as pontas da rodada da noite no balcão do canto e o fregues que apagava no cinzeiro de lata do bar pedia a última antes de ir e cada visita rendia prata
	Grana.adicionar(ToalhaDePanoDoBar.gorjeta_toalhapano()) # Fatia 1953: a toalha de pano do bar enxugava o balcão entre as rodadas com o gesto de quem conhece cada mancha e o fregues que via a toalha de pano do bar sabia que o balcão era limpo de verdade e cada visita rendia prata
	Grana.adicionar(PortaTrecoDoBar.gorjeta_portatreco()) # Fatia 1958: o porta treco do bar juntava os palitos e as fichas do balcao no canto de sempre e o fregues que garfava do porta treco do bar achava um petisco perdido que ainda prestava e cada visita rendia prata
	Grana.adicionar(LampadaDoBalcaoDoBar.gorjeta_lampadabalcao()) # Fatia 1963: a lampada do balcao do bar acendia o vidro do fim de tarde com o brilho amarelo do costume e o fregues que encostava na lampada do balcao do bar pedia mais uma rodada na luz e cada visita rendia prata
	Grana.adicionar(PrensaDeAlfaceDoBar.gorjeta_prensaalface()) # Fatia 1968: a prensa de alface do bar esmagava o folhas do sanduiche da madrugada com o peso do costume e o fregues que mordeu o sanduiche da prensa de alface do bar almoou o lanche inteiro sem resmungo e cada visita rendia prata
	Grana.adicionar(BiomboDoBar.gorjeta_biombo()) # Fatia 1973: o biombo do bar separava a mesa do fundo do corre do balcao com a madeira riscada de sempre e o fregues que sentava no biombo do bar contava a vida sem plateia e cada visita rendia prata
	Grana.adicionar(JogoDeCoposDoBar.gorjeta_jogocopos()) # Fatia 1978: o jogo de copos do bar brilhou na prateleira com o toque da garrafa e o fregues que brindou no jogo de copos do bar cantou a rodada inteira com a turma e cada visita rendia prata
	Grana.adicionar(PilaoDoBar.gorjeta_pilao()) # Fatia 1983: o pilao do bar socava o alho do tempero com o batida do custo e o fregues que ouviu o pilao do bar sabia que o tempero era feito na hora e cada visita rendia prata
	Grana.adicionar(TampeDeBaralhoDoBar.gorjeta_tampebaralho()) # Fatia 1988: o tampe de baralho do bar estalava na mesa do canto com a caixa gasta de sempre e a dupla que jogou no tampe de baralho do bar levou a madrugada no truque e cada visita rendia prata
	Grana.adicionar(GeladeiraDeCervejaDoBar.gorjeta_geladeiracerveja()) # Fatia 1993: a geladeira de cerveja do bar zumbia no canto do balcão com o vidro embaçado de sempre e o fregues que abriu a geladeira de cerveja do bar achou a última garrafa gelada e cada visita rendia prata
	Grana.adicionar(ToalhaDeRetalhoDoBar.gorjeta_toalharetalho()) # Fatia 1998: a toalha de retalho do bar cobria a mesa do domingo com o remendo colorido da costureira e a turma que almoçou sobre a toalha de retalho do bar fez a festa do almoço em casa e cada visita rendia prata
	Grana.adicionar(BandejaDeDomingoDoBar.gorjeta_bandejadomingo()) # Fatia 2003: a bandeja de domingo do bar circulou entre as mesas da feira com o petisco da casa e o fregues que pegou na bandeja de domingo do bar provou o torresmo crocante e cada visita rendia prata
	Grana.adicionar(CoadorDePanoDoBar.gorjeta_coadorpano()) # Fatia 2008: o coador de pano do bar peneirou o café da tarde com o gotejar devagar de sempre e o fregues que esperou o coador de pano do bar bebeu o cafezinho na temperatura certa e cada visita rendia prata
	Grana.adicionar(CinzeiroDeChaoDoBar.gorjeta_cinzeirochao()) # Fatia 2013: o cinzeiro de chao do bar recebeu a ponta da conversa demorada com o calor da lata e o fregues que apagou no cinzeiro de chao do bar voltou pra mesa da prosa e cada visita rendia prata
	Grana.adicionar(CardapioAMaoDoBar.gorjeta_cardapioamao()) # Fatia 2018: o cardapio a mao do bar circulou entre as mesas com as paginas amassadas de sempre e o fregues que escolheu no cardapio a mao do bar e cada visita rendia prata
	Grana.adicionar(PetiscoDePalitoDoBar.gorjeta_petiscopalito()) # Fatia 2023: o petisco de palito do bar rodou na mesa da rodada com o palito atravesado de sempre e o fregues que beliscou o petisco de palito do bar e cada visita rendia prata
	Grana.adicionar(BilharDeTampoDoBar.gorjeta_bilhartampo()) # Fatia 2028: o bilhar de tampo do bar decidiu a rodada da noite com o tacos roídos de sempre e o fregues que tabelou no bilhar de tampo do bar e cada visita rendia prata
	Grana.adicionar(LancheDeTrabalhoDoBar.gorjeta_lanchetrabalho()) # Fatia 2033: o lanche de trabalho do bar sustentou o pessoal da obra com o pão generoso de sempre e o pedreiro que devorou o lanche de trabalho do bar e cada visita rendia prata
	Grana.adicionar(TabuaDeFrios2DoBar.gorjeta_tabuafrios2()) # Fatia 2038: a segunda tabua de frios do bar distribuiu as porções da casa cheia com os palitos enfileirados de sempre e o fregues que serviu a segunda tabua de frios do bar e cada visita rendia prata
	Grana.adicionar(CoifaDaFogaoDoBar.gorjeta_coifafogao()) # Fatia 2043: a coifa do fogao do bar sumiu com a fumaça do refresco da cozinha com o metal engordurado de sempre e o cozinheiro que ligou a coifa do fogao do bar e cada visita rendia prata
	Grana.adicionar(CaldeiraoDoDiaDoBar.gorjeta_caldeiraodia()) # Fatia 2048: o caldeirao do dia do bar apitou na hora do almoço com o fundo escurecido de sempre e o fregues que repetiu o caldeirao do dia do bar e cada visita rendia prata
	Grana.adicionar(JanelaDeVitrineDoBar.gorjeta_janelavitrine()) # Fatia 2053: a janela de vitrine do bar exibiu as bebidas da casa com o vidro polido de sempre e o fregues que escolheu olhando a janela de vitrine do bar e cada visita rendia prata
	Grana.adicionar(CaixaDeIsoporDoBar.gorjeta_caixaisopor()) # Fatia 2058: a caixa de isopor do bar gelou os frangos da tarde com o gelo derretendo de sempre e o fregues que esperou o pedido na caixa de isopor do bar e cada visita rendia prata
	Grana.adicionar(CampainhaDeCordaDoBar.gorjeta_ampainhacorda()) # Fatia 2063: a campainha de corda do bar avisou a chegada da rodada com o sino trêmulo de sempre e o fregues que puxou a campainha de corda do bar e cada visita rendia prata
	GarrafaDeGasosoDoBar.gorjeta_gasoso()
	PratoDePetiscoDoBar.gorjeta_pratopetisco()
	AbridorDeTampaDoBar.gorjeta_abridortampa()
	GuardanapoDePapelDoBar.gorjeta_guadapapel()
	SaleiroDeMesaDoBar.gorjeta_saleromesa()
	PalheiroDeCoquetelDoBar.gorjeta_palcoq()
	SifaoDeSodaDoBar.gorjeta_sifaosoda()
	GarrafaoDeAguaDoBar.gorjeta_garrafaagua()
	LataDeOleoDoBar.gorjeta_lataoleo()
	BombaDeChoppDoBar.gorjeta_bombachopp()
	TampaDePanelaDoBar.gorjeta_tampapanela()
	LousaDeCardapioDoBar.gorjeta_lousacard()
	PrateleiraDeCachacaDoBar.gorjeta_pratcachaca()
	CinzeiroDoBar.gorjeta_cinzeiro()
	PisaoDoBar.gorjeta_pisao()
	MuretaDoBar.gorjeta_muretabar()
	CanecaDaCasaDoBar.gorjeta_canecacasa()
	JogoDeBolaoDoBar.gorjeta_jogobolao()
	CochoDeGeloDoBar.gorjeta_cochogelo()
	PapeleiraDoBar.gorjeta_papeleira()
	QuadroDoBar.gorjeta_quadro()
	MorsaDeBancadaDoBar.gorjeta_morsa()
	CamisaDoTimeDoBar.gorjeta_camisa()
	CepoDeCarneDoBar.gorjeta_cepo()
	TachoDeDoceDoBar.gorjeta_tachodoce()
	CascoDeCocoDoBar.gorjeta_cascococo()
	PortaCanetaDoBar.gorjeta_portacan()
	SuporteDeCopoDoBar.gorjeta_supcopo()
	BrigadeiroDePanelaDoBar.gorjeta_brigapane()
	BandejaDePrataDoBar.gorjeta_bandejapra()
	PipocaDoBar.gorjeta_popcabar()
	PetisqueiraDoBar.gorjeta_petisq()
	CoadorDeBarroDoBar.gorjeta_coadbarro()
	VentiladorDeTetoDoBar.gorjeta_ventiteto()
	ToalhaDePapelDoBar.gorjeta_toalpapel()
	TabuaDePassarDoBar.gorjeta_tabpassar()
	GarfoDeServirDoBar.gorjeta_garfoservir()
	TamboreteDoBar.gorjeta_tamborete()
	CanudoDePapelDoBar.gorjeta_canudo()
	GarrafaDeTermicaDoBar.gorjeta_garrafterm()
	CinzeiroDeMesaDoBar.gorjeta_cinzeiro()
	PuxadorDeGeladeiraDoBar.gorjeta_puxgelad()
	CoxinhoDoBar.gorjeta_coxinho()
	GarrafeiraDoBar.gorjeta_garrafeira()
	GeladeiraCervejeiraDoBar.gorjeta_gelcervej()
	PrateleiraDeDoseDoBar.gorjeta_pratedose()
	PranchaDeChurrascoDoBar.gorjeta_pranchurr()
	GavetaDeDoseDoBar.gorjeta_gavadose()
	MesinhaDeDoseDoBar.gorjeta_mesdose()
	MaquinaDeTrancaDoBar.gorjeta_maqtranca()
	CofreDeFerrolhoDoBar.gorjeta_cofferrolho()
	GarrafaDeCachacaDoBar.gorjeta_garrcacha()
	PiaDeLoucaDoBar.gorjeta_pialouca()
	BandejaDeCopoDoBar.gorjeta_bandcopo()
	IsqueiroDeMesaDoBar.gorjeta_isqmesa()
	EspelhoDeBarbeiroDoBar.gorjeta_espbarbeiro()
	CopoDeConhaqueDoBar.gorjeta_copconhaque()
	MaletaDeMedicoDoBar.gorjeta_malmedico()
	QuadroDeCobrancaDoBar.gorjeta_quadcobranca()
	CadeiraDeVimeDoBar.gorjeta_cadvime()
	ToalhaDeCoposDoBar.gorjeta_toalcopos()
	PortaDosFundosDoBar.gorjeta_portfundos()
	BalcaoDeMarmoreDoBar.gorjeta_balmarmore()
	PortachavesDoBar.gorjeta_portchaves()
	GuardaChuvaDoBar.gorjeta_guardchuva()
	QuadroDeTimesDoBar.gorjeta_quadtimes()
	ChaveiroDeParedeDoBar.gorjeta_chavparede()
	TincoDeAguaDoBar.gorjeta_tinagua()
	JogoDeVelhaDoBar.gorjeta_jvelha()
	CopoDouradoDoBar.gorjeta_copouro()
	AbreGarrafaDoBar.gorjeta_abregar()
	BandejaDeEspumaDoBar.gorjeta_bandespuma()
	LixeiraDeCaraDoBar.gorjeta_lixeiracara()
	PoteDeFumoDoBar.gorjeta_potedeumo()
	CinzeiroDoPeDoBar.gorjeta_cinzpe()
	TampaDaPanelaDoBar.gorjeta_tampapanela()
	PortaDetergenteDoBar.gorjeta_portadet()
	PrateleiraDeCopoDoBar.gorjeta_pratcopo()
	PaninhoDePiaDoBar.gorjeta_paninho()
	CanecaDeAluminioDoBar.gorjeta_canecaalu()
	CestoDePaoDoBar.gorjeta_cestopao()
	EscorredorDoBar.gorjeta_escorredor()
	ToalhaDePraiaDoBar.gorjeta_toalhapraia()
	PalitoDeDenteDoBar.gorjeta_palito()
	PaninhoDeMesaDoBar.gorjeta_paninhomesa()
	BolachaDoBar.gorjeta_bolacha()
	VentiladorDoBar.gorjeta_ventilador()
	ChopeiraDoBar.gorjeta_chopeira()
	CestinhaDoBar.gorjeta_cestinha()
	MartelinhoDoBar.gorjeta_martelinho()
	CardapioDaLousaDoBar.gorjeta_cardapio()
	PaninhoDaBancadaDoBar.gorjeta_paninho()
	RolhaDaGarrafaDoBar.gorjeta_rolha()
	PetisqueiraDeMadeiraDoBar.gorjeta_petisqueira()
	GarrafaDeCafeDoBar.gorjeta_garrafacafe()
	CestaDePaoDoBar.gorjeta_cestapao()
	CopoDoDoseDoBar.gorjeta_copodose()
	XaleDoBolsoDoBar.gorjeta_xale()
	LousinhaDoBar.gorjeta_lousinha()
	PratoDoDiaDoBar.gorjeta_pratodia()
	JarrinhaDeAguaDoBar.gorjeta_jarrinha()
	PanoDePratoDoBar.gorjeta_panoprato()
	PaninhoDoBalcaoDoBar.gorjeta_panobalcao()
	CanecoDoBar.gorjeta_caneco()
	CanecoDeEstanhoDoBar.gorjeta_canecoestanho()
	XicaraDeCafeDoBar.gorjeta_xicaracafe()
	BalancaDoMilhoDaEsquina.gorjeta_balancamilho()
	PanelaDoFeijaoDoBar.gorjeta_panelafeijao()
	PortaPalitoDoBar.gorjeta_portapalito()
	PalhinhaDaGeladaDoBar.gorjeta_palhinhagelada()
	CasquinhaDeCajuDoBar.gorjeta_casquinhacaju()
	BandejinhaDeAmendoimDoBar.gorjeta_bandejinhamendoim()
	PortaDoseDoBar.gorjeta_portadose()
	CopoDosDedosDoBar.gorjeta_copodedos()
	PrateleiraDoDoseDoBar.gorjeta_prateleiradose()
	CasquinhaDoBoloDoBar.gorjeta_casquinhobolo()
	JarraDaGeladaDoBar.gorjeta_jarragelada()
	CumbucaDoCaldoDoBar.gorjeta_cumbucacaldo()
	LataDoGeloDoBar.gorjeta_latagelo()
	PratinhoDoTiraGostoDoBar.gorjeta_pratinhotiragosto()
	TampaDoCaldoDoBar.gorjeta_tampacaldo()
	TigelaDaSopaDoBar.gorjeta_tigelasopa()
	GuardanapoDoCaldoDoBar.gorjeta_guardanapocaldo()
	ColherDoCaldoDoBar.gorjeta_colhercaldo()
	CestoDoPaoDoBar.gorjeta_cestopao()
	PiresDoPaoDeQueijoDoBar.gorjeta_pirespaodequeijo()
	PortaTalherDoBar.gorjeta_portatalher()
	TalherDoPaoDeQueijoDoBar.gorjeta_talherpaodequeijo()
	GarrafaDoLeiteDoBar.gorjeta_garrafleite()
	PeneiraDoPaoDeQueijoDoBar.gorjeta_peneirapaodequeijo()
	AssadeiraDoBoloDoBar.gorjeta_assadeirabolo()
	CumbucaDoArrozDoBar.gorjeta_cumbucaarroz()
	PratinhoDoBoloDoBar.gorjeta_pratinhobolo()
	TabuaDoArrozDoBar.gorjeta_tabuaarroz()
	TampaDaTabuaDoBar.gorjeta_tampatabua()
	TampaDaGeladaDoBar.gorjeta_tampagelada()
	ColherDoFeijaoDoBar.gorjeta_colherfeijao()
	GuardanapoDoArrozDoBar.gorjeta_guardanapoarroz()
	PortinhaDoDoseDoBar.gorjeta_portinhadose()
	TabuaDoCaldoDoBar.gorjeta_tabuacaldo()
	CopoDoCaldoDoBar.gorjeta_copocaldo()
	GuardanapoDoDoseDoBar.gorjeta_guardanapodose()
	BandejinhaDoTiraGostoDoBar.gorjeta_bandejinhatiragosto()
	PratoDoCaldoDoBar.gorjeta_pratocaldo()
	ColherDoTiraGostoDoBar.gorjeta_colhertiragosto()
	PortinhaDoCaldoDoBar.gorjeta_portinhacaldo()
	EspetoDoCaldoDoBar.gorjeta_espetocaldo()
	TampaDoDiaDoBar.gorjeta_tampadia()
	PortinhaDoTiraGostoDoBar.gorjeta_portinhatiragosto()
	SuporteDoDoseDoBar.gorjeta_suportedose()
	PiresDoCaldoDoBar.gorjeta_pirescaldo()
	TigelinhaDoCaldoDoBar.gorjeta_tigelinhacaldo()
	PanelinhaDoCaldoDoBar.gorjeta_panelinhacaldo()
	PratinhoDoCaldoDoBar.gorjeta_pratinhocaldo()
	PimentinhaDoCaldoDoBar.gorjeta_pimentinhacaldo()
	LouroDoCaldoDoBar.gorjeta_lourocaldo()
	CoadorDoCaldoDoBar.gorjeta_coadorcaldo()
	ManteigaDoCaldoDoBar.gorjeta_manteigacaldo()
	ColorauDoCaldoDoBar.gorjeta_coloraucaldo()
	PimentaDoReinoDoCaldoDoBar.gorjeta_pimentareinocaldo()
	TorresmoDoCaldoDoBar.gorjeta_gorjeta_torresmocaldo()
	CevadaDoCaldoDoBar.gorjeta_cevadacaldo()
	BaconDoCaldoDoBar.gorjeta_baconcaldo()
	AlecrimDoCaldoDoBar.gorjeta_alecrimcaldo()
	CanelaDoCaldoDoBar.gorjeta_canelacaldo()
	NaboDoCaldoDoBar.gorjeta_nabocaldo()
	CheiroVerdeDoCaldoDoBar.gorjeta_cheiroverdecaldo()
	BatataDoCaldoDoBar.gorjeta_batatacaldo()
	ChuchuDoCaldoDoBar.gorjeta_chuchucaldo()
	ErvilhaDoCaldoDoBar.gorjeta_ervilhacaldo()
	SalsichaDoCaldoDoBar.gorjeta_salsichacaldo()
	MilhoDoCaldoDoBar.gorjeta_milhocaldo()
	LinguicaDoCaldoDoBar.gorjeta_linguicacaldo()
	PimentaDoCaldoDoBar.gorjeta_pimentacaldo()
	MandiocaDoCaldoDoBar.gorjeta_mandiocacaldo()
	CenouraDoCaldoDoBar.gorjeta_cenouracaldo()
	LimaoDoCaldoDoBar.gorjeta_limaocaldo()
	PaoDoCaldoDoBar.gorjeta_paocaldo()
	AzeiteDoCaldoDoBar.gorjeta_azeitecaldo()
	HortelaDoCaldoDoBar.gorjeta_hortalacaldo()
	SalsaDoCaldoDoBar.gorjeta_salsacaldo()
	AipimDoCaldoDoBar.gorjeta_aipimcaldo()
	CebolaDoCaldoDoBar.gorjeta_cebolacaldo()
	QueijoDoCaldoDoBar.gorjeta_gorjeta_queijocaldo()
	PingaDoCaldoDoBar.gorjeta_pingacaldo()
	VinagreDoCaldoDoBar.gorjeta_vinagrecaldo()
	SalDoCaldoDoBar.gorjeta_salcaldo()
	SacheDoCaldoDoBar.gorjeta_sachecaldo()
	AlhoDoCaldoDoBar.gorjeta_alhocaldo()
	CebolinhaDoCaldoDoBar.gorjeta_cebolinhacaldo()
	MolhoDoCaldoDoBar.gorjeta_molhocaldo()
	CanelinhaDoCaldoDoBar.gorjeta_canelinhacaldo()
	ColherinhoDoCaldoDoBar.gorjeta_colherinhocaldo()
	PoteDoCaldoDoBar.gorjeta_potecaldo()
	PeneiraDoCaldoDoBar.gorjeta_peneiracaldo()
	ColherDoDiaDoBar.gorjeta_colherdia()
	CumbucaDoDiaDoBar.gorjeta_cumbucadia()
	TigelaDoDiaDoBar.gorjeta_tigeladia()
	CumbucaDoTiraGostoDoBar.gorjeta_cumbucatiragosto()
	TampaDoTiraGostoDoBar.gorjeta_tampatiragosto()
	TigelaDoTiraGostoDoBar.gorjeta_tigelatiragosto()
	TampaDoArrozDoBar.gorjeta_tampaarroz()
	TigelaDoCaldoDoBar.gorjeta_tigelacaldo()
	TigelaDoPaoDoBar.gorjeta_tigelapao()
	CumbucaDoFeijaoDoBar.gorjeta_cumbucafeijao()
	EspetinhoDoCaldoDoBar.gorjeta_espetinhocaldo()
	TampaDoFeijaoDoBar.gorjeta_tampafeijao()
	TigelaDoFeijaoDoBar.gorjeta_tigelafeijao()
	TigelaDoArrozDoBar.gorjeta_tigelaarroz()
	ColherDoArrozDoBar.gorjeta_colherarroz()
	ConchaDoCaldoDoBar.gorjeta_concha()
	AventalDoBalcaoDoBar.gorjeta_avental()
	LousaDoPrecoDoBar.gorjeta_lousapreco()
	FrigideiraDoBar.gorjeta_frigideira()
	EspetoDeChurrascoDoBar.gorjeta_espeto()
	PalitoDeFosforoDoBar.gorjeta_palitofosforo()
	CaniveteDoBolsoDoBar.gorjeta_canivete()
	TampaDaCervejaDoBar.gorjeta_tampacerveja()
	QuadroDeCopaDoBar.gorjeta_quadrocopa()
	PortaBirutaDoBar.gorjeta_portabiruta()
	CasquinhaDeAmendoimDoBar.gorjeta_casquinha()
	PinguimDaCervejaDoBar.gorjeta_pinguim()
	PortaToalhaDoBar.gorjeta_portatoalha()
	PortaGuardachuvaDoBar.gorjeta_portaguardachuva()
	GarrafaDeVinhoDoBar.gorjeta_garrafavinho()
	BandejaDeGeloDoBar.gorjeta_bandejagelo()
	LampadaDoBar.gorjeta_lampada()
	CopoDeRequeijaoDoBar.gorjeta_coporequeijao()
	TorneiraDoBar.gorjeta_torneira()
	GeladeiraExpositoraDoBar.gorjeta_gelexpo()
	QuadroDeAvisoDoBar.gorjeta_quadroaviso()
	EspremedorDeAlhoDoBar.gorjeta_espremedealho()
	TomadaDaCozinhaDoBar.gorjeta_tomadacoz()
	PortaTrecosDoBar.gorjeta_portatrecos()
	CampainhaDeTocaDoBar.gorjeta_campatoca()
	TabuaDeCorteDoBar.gorjeta_tabuacorte()
	CadeiraDePlasticoDoBar.gorjeta_cadplast()
	CadernoDeContaDoBar.gorjeta_cadconta()
	AbreLatasDoBar.gorjeta_abrelatas()
	EspelhoDoFundoDoBar.gorjeta_espfundo()
	BilhaDoBar.gorjeta_bilha()
	SaleiroDoBar.gorjeta_saleiro()
	CopoAmedidaDoBar.gorjeta_copoam()
	GarrafaDeFumoDoBar.gorjeta_garrafumo()
	MilhoCozidoDoBar.gorjeta_milhocozido()
	DosadorDoBar.gorjeta_dosador()
	MoedorDeGeloDoBar.gorjeta_moedorgelo()
	CristaleiraDoBar.gorjeta_cristal()
	AguadeiraDoBar.gorjeta_aguadeira()
	GarrafaoDoBar.gorjeta_garrafao()
	CortadorDeGeloDoBar.gorjeta_cortgelo()
	PiaDoBar.gorjeta_piabar()
	LegumeDaCestaDoBar.gorjeta_legumesta()
	TapeteDoBar.gorjeta_tapete()
	PortaDoFornoDoBar.gorjeta_portaforno()
	TabuaDeCortarDoBar.gorjeta_tabua()
	BandejaDeLanchesDoBar.gorjeta_bandlanches()
	SuporteDeToalhaDoBar.gorjeta_suporttoalha()
	CinzeiroDeBarroDoBar.gorjeta_cinzbarro()
	PipeDeCachacaDoBar.gorjeta_pipecach()
	PassaCopoDoBar.gorjeta_pascopo()
	EscorredorDeGeloDoBar.gorjeta_escgelo()
	GamelaDeGeloDoBar.gorjeta_gamgelo()
	CanudoDeRefriDoBar.gorjeta_canudorefri()
	PeneiraDeFarinhaDoBar.gorjeta_peneirafarinha()
	CoadorDeCafeDoBar.gorjeta_coadorcafe()
	DadoDeOssoDoBar.gorjeta_dadosso()
	LuminariaDoBalcao.gorjeta_lumbalcao()
	Grana.adicionar(CasquinhaDeSiriDoBar.gorjeta_casquinhasiri()) # Fatia 1923: a casquinha de siri do bar saía da panela de barro com cheiro de dendê e o fregues que raspa a casquinha de siri do bar no pão pedia a rodada pra celebrar e cada visita rendia prata
	Grana.adicionar(TorradaDoBar.gorjeta_torrada()) # Fatia 1903: a torrada do bar estalava na chapa do café da manhã e o fregues que mordia a torrada do bar pedia a manteiga derretida por cima sem pedintes e cada visita rendia prata
	Grana.adicionar(TorresmoDoBar.gorjeta_torresmo()) # Fatia 1873: o torresmo do bar estalava no saquinho de papel da bancada e o fregues que pedia o torresmo do bar nunca deixava o último pedaço na mesa e cada visita rendia prata
	Grana.adicionar(CadernoDeDebitoDoBar.gorjeta_debito()) # Fatia 1863: o caderno de débito do bar anotava a confiança na letra apressada do dono e o fregues que assava o caderno de débito do bar quitava a página no dia do pagamento e cada visita rendia prata
	Grana.adicionar(SorveteDoBar.gorjeta_sorvete()) # Fatia 1853: o sorvete do bar ficava no freezer da porta com gosto de coco e o fregues que pedia o sorvete do bar sempre dividia a casquinha com o vizinho e cada visita rendia prata
	Grana.adicionar(PetiscadaDoBar.gorjeta_petiscada()) # Fatia 1843: a petiscada do bar juntava a turma na mesa comprida de sexta e o fregues que chamava a petiscada do bar nunca pagava a conta sozinho e cada visita rendia prata
	Grana.adicionar(TiraGostoDoBar.gorjeta_tiragosto()) # Fatia 1833: o tira-gosto do bar mudava com a feira da quinta no balcão e o fregues que provava o tira-gosto do bar pedia a rodada da casa pra acompanhar e cada visita rendia prata
	Grana.adicionar(AparelhoDeVaporDoBar.gorjeta_vapor()) # Fatia 1363: o aparelho de vapor na cozinha do bar morno mantinha o pastel da noite crocante e a visita que esperava a rodada com o vapor no nariz não segurava a fome e cada visita rendia prata
	Grana.adicionar(EspelhoDaRodadaDoBar.gorjeta_espelhorodada()) # Fatia 1353: o espelho atrasado atrás do balcão do bar devolvia a cara da rodada inteira e a visita que se olhava nele somava mais um na conta da alegria e cada visita rendia prata
	Grana.adicionar(CinzeiroDeCocoDoBar.gorjeta_cinzeiro()) # Fatia 1343: o cinzeiro de casca de coco no balcão do bar colhia as cinzas da conversa longa e a visita que puxava a cadeira pra roda ficava até a última cinza e cada visita rendia prata
	Grana.adicionar(LousaDeGizDoBar.gorjeta_lousa()) # Fatia 1333: a lousa de giz na parede do bar anotava a conta da roda e a visita que riscava o próprio nome na lousa virava parte do grupo e cada visita rendia prata
	Grana.adicionar(PortaCanudosDoBar.gorjeta_canudos()) # Fatia 1323: o porta-canudos de latinha no balcão do bar tinha canudo pra toda gelada e a visita que pedia dois levava pro colega da mesa do fundo e cada visita rendia prata
	Grana.adicionar(TampaDoPoteDoBar.gorjeta_tampapote()) # Fatia 3407: a tampa de rosca do pote de azeitona que fecha o petisco da roda e rende conversa de bar
	Grana.adicionar(TalherDoQueijoDoBar.gorjeta_talherqueijo()) # Fatia 3412: o talher de queijo coalho no bar derretia no carvão e abria conversa de mesa
	Grana.adicionar(FacaDoQueijoDoBar.gorjeta_facaqueijo()) # Fatia 3417: a faca de queijo coalho no bar fatiava o petisco da roda e abria conversa de mesa
	Grana.adicionar(PoteDeRequeijaoDoBar.gorjeta_poterequeijao()) # Fatia 3422: o pote de requeijao no bar espalmava no pao fresco e fecho o lanche da roda
	Grana.adicionar(FrascosDeTemperoDoBar.gorjeta_frascostempero()) # Fatia 3427: os frascos de tempero no bar deixavam a roda com cheiro de cozinha de vovo
	Grana.adicionar(PortaroloDePapelDoBar.gorjeta_portarolo()) # Fatia 3432: o portarolo de papel no bar guardava guardanapo limpo para a mesa da roda
	Grana.adicionar(GarrafaDeOleoDoBar.gorjeta_oleo()) # Fatia 3440: a garrafa de oleo no bar fritava o petisco da noite e cheirava cozinha de boteco
	Grana.adicionar(RadioVelhoDoBar.gorjeta_radio()) # Fatia 3443: o radio velho no bar tocava a musica da roda e marcava o horario da saudade
	Grana.adicionar(PanelinhaDoChaDoBar.gorjeta_cha()) # Fatia 3450: a panelinha de cha no bar esquentava o cha da roda e alongava a conversa
	Grana.adicionar(CanecaDoCafeDoBar.gorjeta_caneca()) # Fatia 3452: a caneca de cafe no bar esquentava as mao da roda e pedia mais um cafe
	Grana.adicionar(TesouraDoCabeleireiroDoBar.gorjeta_tesoura()) # Fatia 3457: a tesoura do cabeleireiro no bar cortava o cabelo da roda e abria conversa de pente
	Grana.adicionar(PanelaDeArrozDoBar.gorjeta_arroz()) # Fatia 3465: a panela de arroz no bar cozinhava o arroz da roda e cheirava almoco de domingo
	Grana.adicionar(GanchoDoOleoDoBar.gorjeta_gancholeo()) # Fatia 3468: o gancho do oleo no bar pendurava a garrafa na altura certa e evitava derramar
	Grana.adicionar(TanqueDeDetergenteDoBar.gorjeta_detergente()) # Fatia 3475: o tanque de detergente no bar limpava o balcao e deixava o balcao brilhando
	Grana.adicionar(BaldeDeDetergenteDoBar.gorjeta_detergente()) # Fatia 3484: o balde de detergente no bar limpava o balcao e deixava a roda com cheiro de limpo
	Grana.adicionar(PoteDeOleoDoBar.gorjeta_pote()) # Fatia 3490: o pote de oleo no bar guardava o oleo da fritura e nao deixava faltar na roda
	Grana.adicionar(BaldeDeAguaDoBar.gorjeta_aguabar()) # Fatia 3496: o balde de agua no bar enchia o copo d'agua da roda e refrescava a conversa
	Grana.adicionar(CopoDeVinhoDoBar.gorjeta_vinho()) # Fatia 3498: o copo de vinho no bar servia o gole da roda e alongava a conversa
	Grana.adicionar(TabuaDePicadaDoBar.gorjeta_picada()) # Fatia 3505: a tabua de picada no bar servia os petiscos da roda e chamava conversa de balcao
	Grana.adicionar(SaboneteiraDoBalcaoDoBar.gorjeta_saboneteira()) # Fatia 3511: a saboneteira do balcao no bar guardava o sabonete da mao e cheirava bar limpo
	Grana.adicionar(BaldeDeLimpezaDoBar.gorjeta_limpeza()) # Fatia 3514: o balde de limpeza no bar lavava o balcao e deixava o piso brilhando
	Grana.adicionar(GarrafaDeAguardenteDoBar.gorjeta_aguardente()) # Fatia 3518: a garrafa de aguardente no bar guardava a bebida da roda e aquecia a conversa
	Grana.adicionar(SaboneteiraDoLavaboDoBar.gorjeta_lavabo()) # Fatia 3521: a saboneteira do lavabo no bar guardava o sabonete seco e cheirava bar limpo
	Grana.adicionar(CestariaDeDocesDoBar.gorjeta_doces()) # Fatia 3526: a cestaria de doces no bar guardava o docinho da roda e chamava a crianca para o lanche
	Grana.adicionar(GarrafaDeAguaDoBar.gorjeta_agua()) # Fatia 3528: a garrafa de agua no bar guardava a agua fresca da roda
	Grana.adicionar(SaboneteDeChoaoDoBar.gorjeta_sabonete()) # Fatia 3531: o sabonete de choao no bar lavava as mao da roda e cheirava bar limpo
	Grana.adicionar(FrascosDeErvasDoBar.gorjeta_ervas()) # Fatia 3533: os frascos de ervas no bar guardavam as ervas do cha e perfumavam a roda
	Grana.adicionar(RadioDoBar.gorjeta_radio()) # Fatia 3535: o radio do bar tocava a musica da roda e animava a visita
	Grana.adicionar(PoteDeGeladoDoBar.gorjeta_gelado()) # Fatia 3547: o pote de gelado no bar guardava o sorvete da roda e refrescava a visita
	Grana.adicionar(VentosaDoAvisoDoBar.gorjeta_aviso()) # Fatia 3551: a ventosa do aviso no bar segurava o recado na parede e resistia a chuva
	Grana.adicionar(TabuletaDePrecosDoBar.gorjeta_precos()) # Fatia 3553: a tabuleta de precos no bar anotava os precos da roda e evitava discussao na conta
	Grana.adicionar(RadioDaCozinhaDoBar.gorjeta_radio()) # Fatia 3556: o radio da cozinha do bar tocava a musica do almoco e animava a roda
	Grana.adicionar(CestoDeFrutasDoBar.gorjeta_frutas()) # Fatia 3558: o cesto de frutas no bar guardava as frutas da roda e enchia a mesa de cor
	Grana.adicionar(MapaDoTesouroDoBar.gorjeta_tesouro()) # Fatia 3559: o mapa do tesouro no bar guardava o tesouro da roda e chamava pirata de visita
	Grana.adicionar(CadeadoDoBaileDoBar.gorjeta_baile()) # Fatia 3560: o cadeado do baile no bar trancava a porta do salao e guardava a festa
	Grana.adicionar(PoteDeErvasDoBar.gorjeta_ervas()) # Fatia 3564: o pote de ervas no bar guardava as ervas do cha e perfumava a roda
	Grana.adicionar(CestoDeLimpezaDoBar.gorjeta_limpeza()) # Fatia 3565: o cesto de limpeza no bar guardava os panos de limpa e deixava o balcao limpo
	Grana.adicionar(BandejaDeDocesDoBar.gorjeta_doces()) # Fatia 3577: A bandeja de doces do bar começo a noite com doces quentinhos para a visita.
	Grana.adicionar(TacaDeChopeDoBar.gorjeta_chope()) # Fatia 3581: A taca de chope do bar tirava a espuma na medida exata da visita.
	Grana.adicionar(PanelaDePressaoDoBar.gorjeta_panela()) # Fatia 3588: A panela de pressao do bar preparava a feijoada do sabado em minutos.
	Grana.adicionar(PanoDeBocaDoBar.gorjeta_boca()) # Fatia 3592: O pano de boca do bar limpava a visita entre um gole e outro.
	Grana.adicionar(TabuaDeFriasDoBar.gorjeta_frias()) # Fatia 3597: A tabua de frias do bar montava a combinacao certa de queijos e embutidos.
	Grana.adicionar(MoedorDePimentaDoBar.gorjeta_pimenta()) # Fatia 3598: O moedor de pimenta do bar moia a pimenta na hora sobre o prato da visita.
	Grana.adicionar(JarroDeSumoDoBar.gorjeta_sumo()) # Fatia 3605: O jarro de sumo do bar gelava a bebida natural da visita no balcao.
	Grana.adicionar(AbajurDoCantoDoBar.gorjeta_luz()) # Fatia 3607: O abajur do canto do bar criava uma luz acolhedora para a conversa da visita.
	Grana.adicionar(GuardanapoDeLinhoDoBar.gorjeta_linho()) # Fatia 3614: O guardanapo de linho do bar acompanhava o prato da visita com elegancia.
	Grana.adicionar(CopoDeVidroDoBar.gorjeta_vidro()) # Fatia 3617: O copo de vidro do bar gelava o chope da visita no balcao.
	Grana.adicionar(PastelheiraDoBar.gorjeta_pastel()) # Fatia 3620: A pastelheira do bar fritava o pastel na hora para a visita.
	Grana.adicionar(RelogioDeParedeDoBar.gorjeta_tempo()) # Fatia 3625: O relogio de parede do bar marcava a hora do ultimo pedido da noite.
	Grana.adicionar(LousaDePrecosDoBar.gorjeta_lousa()) # Fatia 3628: A lousa de precos do bar anotava as promocoes do dia com giz colorido.
	Grana.adicionar(EstanteDeLivrosDoBar.gorjeta_livros()) # Fatia 3633: A estante de livros do bar entretetinha a visita enquanto esperava o pedido.
	Grana.adicionar(BarrilDeChopeDoBar.gorjeta_barril()) # Fatia 3635: O barril de chope do bar manteve a espuma perfeita ate o ultimo copo.
	Grana.adicionar(TigelaDeSorveteDoBar.gorjeta_sorvete()) # Fatia 3637: A tigela de sorvete do bar sobremesa gelada para a visita no fim da noite.
	Grana.adicionar(AbridorDeGarrafasDoBar.gorjeta_abre()) # Fatia 3643: O abridor de garrafas do bar abria a bebida da visita sem esforco.
	Grana.adicionar(EscorredorDePratosDoBar.gorjeta_pratos()) # Fatia 3648: O escorredor de pratos do bar mantinha a louca seca para o proximo pedido.
	Grana.adicionar(ToalhaDeBocaDoBar.gorjeta_boca()) # Fatia 3653: A toalha de boca do bar acompañava o prato da visita com capricho.
	Grana.adicionar(TabuleiroDeDocesDoBar.gorjeta_doces()) # Fatia 3658: O tabuleiro de doces do bar trazia a sobremesa da casa para a visita.
	Grana.adicionar(PanoDeCozinhaDoBar.gorjeta_cozinha()) # Fatia 3663: O pano de cozinha do bar secava os utensilios entre um pedido e outro.
	Grana.adicionar(SacaRolhasDoBar.gorjeta_rolha()) # Fatia 3667: O saca rolhas do bar abria a garrafa da visita com desenvoltura.
	Grana.adicionar(EscovaDeRoupasDoBar.gorjeta_roupas()) # Fatia 3673: A escova de roupas do bar tirava a poeira da roupa da visita antes de sentar.
	Grana.adicionar(AbrelatasDoBar.gorjeta_lata()) # Fatia 3677: O abrelatas do bar abria a lata do petisco da visita na hora.
	Grana.adicionar(DetergenteDoBar.gorjeta_limpeza()) # Fatia 3683: O detergente do bar limpava os copos e talheres entre um pedido e outro.
	Grana.adicionar(DestampadorDoBar.gorjeta_garrafa()) # Fatia 3687: O destampador do bar abria a garrafa da visita com rapidez.
	Grana.adicionar(EsponjaDoBar.gorjeta_limpeza()) # Fatia 3693: A esponja do bar limpava a mesa da visita entre um pedido e outro.
	Grana.adicionar(ChaveDeFendaDoBar.gorjeta_ferramenta()) # Fatia 3697: A chave de fenda do bar consertava os pequenos aparelhos da casa.
	Grana.adicionar(PalhaDeAcoDoBar.gorjeta_limpeza()) # Fatia 3703: A palha de aero do bar removia a gordura dos panelas e frigideiras.
	Grana.adicionar(ChaveInglesaDoBar.gorjeta_ferramenta()) # Fatia 3707: A chave inglesa do bar ajustava os equipamentos da casa com facilidade.
	Grana.adicionar(PanosDeLimpezaDoBar.gorjeta_limpeza()) # Fatia 3713: Os panos de limpeza do bar mantinham a area sempre arrumada.
	Grana.adicionar(ChaveDeEstrelaDoBar.gorjeta_ferramenta()) # Fatia 3717: A chave de estrela do bar apertava os parafusos dos equipamentos.
	Grana.adicionar(PanosDePratoDoBar.gorjeta_pratos()) # Fatia 3723: Os panos de prato do bar secavam as pecas apos a lavagem.
	Grana.adicionar(ChavePhillipsDoBar.gorjeta_ferramenta()) # Fatia 3727: A chave Phillips do bar apertava os parafusos dos aparelhos da casa.
	Grana.adicionar(PanosDeCozinhaDoBar.gorjeta_cozinha()) # Fatia 3733: Os panos de cozinha do bar secavam os utensilios apos o preparo.
	Grana.adicionar(ChaveDeBocaDoBar.gorjeta_ferramenta()) # Fatia 3737: A chave de boca do bar apertava as porcas dos equipamentos da casa.
	Grana.adicionar(PanosDeMesaDoBar.gorjeta_mesa()) # Fatia 3743: Os panos de mesa do bar limpavam a area da visita entre um pedido e outro.
	Grana.adicionar(ChaveAllenDoBar.gorjeta_ferramenta()) # Fatia 3747: A chave Allen do bar ajustava os parafusos internos dos aparelhos.
	Grana.adicionar(PanosDeBocaDoBar.gorjeta_boca()) # Fatia 3753: Os panos de boca do bar acompanhava o prato da visita com capricho.
	Grana.adicionar(ChaveDePorcaDoBar.gorjeta_ferramenta()) # Fatia 3757: A chave de porca do bar apertava as porcas dos equipamentos da casa.
	Grana.adicionar(EscovaDeLimpezaDoBar.gorjeta_limpeza()) # Fatia 3763: A escova de limpeza do bar removia a sujeira dos cantinhos da casa.
	Grana.adicionar(ChaveTorxDoBar.gorjeta_ferramenta()) # Fatia 3767: A chave Torx do bar apertava os parafusos estrelados dos aparelhos.
	Grana.adicionar(EsponjaDeAcoDoBar.gorjeta_limpeza()) # Fatia 3773: A esponja de aco do bar removia a gordura das panelas e frigideiras.
	Grana.adicionar(ChaveDeTorxDoBar.gorjeta_ferramenta()) # Fatia 3777: A chave de Torx do bar apertava os parafusos estrelados dos equipamentos.
	Grana.adicionar(EsponjaDeLimpezaDoBar.gorjeta_limpeza()) # Fatia 3783: A esponja de limpeza do bar removia a sujeira das mesas da visita.
	Grana.adicionar(ChaveSextavadaDoBar.gorjeta_ferramenta()) # Fatia 3787: A chave sextavada do bar apertava as porcas hexagonais dos equipamentos.
	Grana.adicionar(BuchaDeAcoDoBar.gorjeta_limpeza()) # Fatia 3793: A bucha de aco do bar removia a sujeira incrustada dos utensilios.
	Grana.adicionar(ChavePhilipsDoBar.gorjeta_ferramenta()) # Fatia 3797: A chave Philips do bar apertava os parafusos cruzados dos equipamentos.
	Grana.adicionar(BuchaDeLimpezaDoBar.gorjeta_limpeza()) # Fatia 3803: A bucha de limpeza do bar removia a sujeira dos cantinhos da casa.
	Grana.adicionar(AlicateDeBicoDoBar.gorjeta_ferramenta()) # Fatia 3807: O alicate de bico do bar apertava os pequenos parafusos dos equipamentos.
	Grana.adicionar(SaboneteDeLimpezaDoBar.gorjeta_limpeza()) # Fatia 3813: O sabonete de limpeza do bar limpava as maos da visita antes do prato.
	Grana.adicionar(AbridorDeLatasDoBar.gorjeta_lata()) # Fatia 3817: O abridor de latas do bar abria a lata do petisco da visita na hora.
	Grana.adicionar(SaboneteLiquidoDoBar.gorjeta_limpeza()) # Fatia 3823: O sabonete liquido do bar limpava as maos da visita antes do prato.
	Grana.adicionar(SacaLatasDoBar.gorjeta_lata()) # Fatia 3827: O saca latas do bar abria a lata do petisco da visita com facilidade.
	Grana.adicionar(SaboneteEmBarraDoBar.gorjeta_limpeza()) # Fatia 3833: O sabonete em barra do bar limpava as maos da visita antes do prato.
	Grana.adicionar(TiraRolhasDoBar.gorjeta_rolha()) # Fatia 3837: O tira rolhas do bar abria a garrafa da visita com desenvoltura.
	Grana.adicionar(SaboneteDeGlicerinaDoBar.gorjeta_limpeza()) # Fatia 3843: O sabonete de glicerina do bar limpava as maos da visita com suavidade.
	Grana.adicionar(BalcaoDeAtendimentoDoBar.gorjeta_atendimento()) # Fatia 3847: O balcao de atendimento do bar organizava a fila da visita.
	Grana.adicionar(OrganizadorDeCabosDoBar.gorjeta_cabos()) # Fatia 3852: O organizador de cabos do bar mantinha os equipamentos em ordem.
	Grana.adicionar(TorneiraDeLimaoDoBar.gorjeta_limao_bar()) # Fatia 3857: A torneira de limao do bar preparava suco para a visita.
	Grana.adicionar(MoedorDeCanelaDoBar.gorjeta_canela_3862()) # Fatia 3862: O moedor de canela do bar moia a especiaria para as bebidas.
	Grana.adicionar(EspremedorDeLaranjasDoBar.gorjeta_laranjas_bar()) # Fatia 3867: O espremedor de laranjas do bar espremia suco para a visita.
	Grana.adicionar(MoinhoDeCafeDoBar.gorjeta_moedor_cafe()) # Fatia 3872: O moinho de cafe do bar moia os graos para as bebidas.
	Grana.adicionar(CoadorDePapelDoBar.gorjeta_coador_bar()) # Fatia 3877: O coador de papel do bar filtrava o cha da visita.
	Grana.adicionar(MoinhoDePimentadoDoBar.gorjeta_pimentado()) # Fatia 3882: A especiaria era moida para os pratos do bar.
	Grana.adicionar(FiltroDeChaDoBar.gorjeta_cha_bar()) # Fatia 3887: O filtro de cha do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeNozMoscadaDoBar.gorjeta_noz_moscada()) # Fatia 3892: A noz moscada era moida para as bebidas do bar.
	Grana.adicionar(CoadorDeErvasDoBar.gorjeta_ervas_bar()) # Fatia 3897: O coador de ervas do bar preparava infusoes para a visita.
	Grana.adicionar(MoedorDeCravoDoBar.gorjeta_cravo_3902()) # Fatia 3902: A cravo era moido para as bebidas do bar.
	Grana.adicionar(CoadorDeFrutasDoBar.gorjeta_frutas_bar()) # Fatia 3907: O coador de frutas do bar preparava sucos para a visita.
	Grana.adicionar(MoedorDePimentaDoBarLote3912.gorjeta_pimenta_3912()) # Fatia 3912: A pimenta era moida para os pratos do bar.
	Grana.adicionar(CoadorDeChaDoBar.gorjeta_cha_coador()) # Fatia 3917: O coador de cha do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeErvasDoBar.gorjeta_ervas_moedor()) # Fatia 3922: As ervas eram moidas para as bebidas do bar.
	Grana.adicionar(CoadorDeLimaoDoBar.gorjeta_coador_limao()) # Fatia 3927: O coador de limao do bar preparava suco para a visita.
	Grana.adicionar(MoedorDeGengibreDoBar.gorjeta_gengibre()) # Fatia 3932: O gengibre era moido para as bebidas do bar.
	Grana.adicionar(CoadorDeGengibreDoBar.gorjeta_coador_gengibre()) # Fatia 3937: O coador de gengibre do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeLimaoDoBar.gorjeta_limao_moedor()) # Fatia 3942: O limao era moido para as bebidas do bar.
	Grana.adicionar(CoadorDeCravoDoBar.gorjeta_coador_cravo()) # Fatia 3947: O coador de cravo do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeNozDoBar.gorjeta_noz_moedor()) # Fatia 3952: A noz era moida para as bebidas do bar.
	Grana.adicionar(CoadorDeNozDoBar.gorjeta_coador_noz()) # Fatia 3957: O coador de noz do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeCascasDoBar.gorjeta_cascas_moedor()) # Fatia 3962: As cascas eram moidas para as bebidas do bar.
	Grana.adicionar(CoadorDeCascasDoBar.gorjeta_coador_cascas()) # Fatia 3967: O coador de cascas do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeSementesDoBar.gorjeta_sementes_moedor()) # Fatia 3972: As sementes eram moidas para as bebidas do bar.
	Grana.adicionar(CoadorDeSementesDoBar.gorjeta_coador_sementes()) # Fatia 3977: O coador de sementes do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeFibrasDoBar.gorjeta_fibras_moedor()) # Fatia 3982: As fibras eram moidas para as bebidas do bar.
	Grana.adicionar(CoadorDeFibrasDoBar.gorjeta_coador_fibras()) # Fatia 3987: O coador de fibras do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeGraosDoBar.gorjeta_graos()) # Fatia 3992: Os graos eram moidos para as bebidas do bar.
	Grana.adicionar(CoadorDeGraosDoBar.gorjeta_coador_graos()) # Fatia 3997: O coador de graos do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeCafeDoBar.gorjeta_cafe_moedor()) # Fatia 4002: O cafe era moido para as bebidas do bar.
	Grana.adicionar(CoadorDeArrozDoBar.gorjeta_arroz_coador()) # Fatia 4007: O coador de arroz do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeArrozDoBar.gorjeta_arroz_moedor()) # Fatia 4012: O arroz era moido para as bebidas do bar.
	Grana.adicionar(CoadorDeFeijaoDoBar.gorjeta_feijao_coador()) # Fatia 4017: O coador de feijao do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeFeijaoDoBar.gorjeta_feijao_moedor()) # Fatia 4022: O feijao era moido para as bebidas do bar.
	Grana.adicionar(CoadorDeTrigoDoBar.gorjeta_trigo_coador()) # Fatia 4027: O coador de trigo do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeTrigoDoBar.gorjeta_trigo_moedor()) # Fatia 4032: O trigo era moido para as bebidas do bar.
	Grana.adicionar(CoadorDeMilhoDoBar.gorjeta_milho_coador()) # Fatia 4037: O coador de milho do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeMilhoDoBar.gorjeta_milho_moedor()) # Fatia 4042: O milho era moido para as bebidas do bar.
	Grana.adicionar(CoadorDeAveiaDoBar.gorjeta_aveia_coador()) # Fatia 4047: O coador de aveia do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeAveiaDoBar.gorjeta_aveia_moedor()) # Fatia 4052: A aveia era moida para as bebidas do bar.
	Grana.adicionar(CoadorDeQuinoaDoBar.gorjeta_quinoa_coador()) # Fatia 4057: O coador de quinoa do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeQuinoaDoBar.gorjeta_quinoa_moedor()) # Fatia 4062: A quinoa era moida para as bebidas do bar.
	Grana.adicionar(CoadorDeChiaDoBar.gorjeta_chia_coador()) # Fatia 4067: O coador de chia do bar preparava a bebida da visita.
	Grana.adicionar(MoedorDeChiaDoBar.gorjeta_chia_moedor()) # Fatia 4072: A chia era moida para as bebidas do bar.
	Grana.adicionar(CoadorDeArrozDoBarLote4077.gorjeta_coador_de_arroz_do_bar()) # Fatia 4077: O coador de arroz do bar foi adicionado ao jogo.
	Grana.adicionar(MoedorDeCevadaDoBar.gorjeta_moedor_de_cevada_do_bar()) # Fatia 4082: O moedor de cevada do bar foi adicionado ao jogo.
	Grana.adicionar(CoadorDeFeijaoDoBarLote4087.gorjeta_coador_de_feijao_do_bar()) # Fatia 4087: O coador de feijao do bar foi adicionado ao jogo.
	Grana.adicionar(MoedorDeQuinoaDoBarLote4092.gorjeta_moedor_de_quinoa_do_bar()) # Fatia 4092: O moedor de quinoa do bar foi adicionado ao jogo.
	Grana.adicionar(CoadorDeTrigoDoBarLote4097.gorjeta_coador_de_trigo_do_bar()) # Fatia 4097: O coador de trigo do bar foi adicionado ao jogo.
	Grana.adicionar(MoedorDeLinhoDoBar.gorjeta_moedor_de_linho_do_bar()) # Fatia 4102: O moedor de linho do bar foi adicionado ao jogo.
	Grana.adicionar(CoadorDeMilhoDoBarLote4107.gorjeta_coador_de_milho_do_bar()) # Fatia 4107: O coador de milho do bar foi adicionado ao jogo.
	Grana.adicionar(MoedorDeChiaDoBarLote4112.gorjeta_moedor_de_chia_do_bar()) # Fatia 4112: O moedor de chia do bar foi adicionado ao jogo.
	Grana.adicionar(CoadorDeAveiaDoBarLote4117.gorjeta_coador_de_aveia_do_bar()) # Fatia 4117: O coador de aveia do bar foi adicionado ao jogo.
	Grana.adicionar(MoedorDeMilhoDoBarLote4122.gorjeta_moedor_de_milho_do_bar()) # Fatia 4122: O moedor de milho do bar foi adicionado ao jogo.
	Grana.adicionar(CoadorDeCevadaDoBar.gorjeta_coador_de_cevada_do_bar()) # Fatia 4127: O coador de cevada do bar foi adicionado ao jogo.
	Grana.adicionar(MoedorDeArrozDoBarLote4132.gorjeta_moedor_de_arroz_do_bar()) # Fatia 4132: O moedor de arroz do bar foi adicionado ao jogo.
	Grana.adicionar(CoadorDeQuinoaDoBarLote4137.gorjeta_coador_de_quinoa_do_bar()) # Fatia 4137: O coador de quinoa do bar foi adicionado ao jogo.
	Grana.adicionar(MoedorDeFeijaoDoBarLote4142.gorjeta_moedor_de_feijao_do_bar()) # Fatia 4142: O moedor de feijao do bar foi adicionado ao jogo.
	Grana.adicionar(CoadorDeCanelaDoBarLote4147.gorjeta_coador_de_canela_do_bar()) # Fatia 4147: O coador de canela do bar foi adicionado ao jogo.
	Grana.adicionar(MoedorDeFavaDoBarLote4152.gorjeta_moedor_de_fava_do_bar()) # Fatia 4152: O moedor de fava do bar foi adicionado ao jogo.
	Grana.adicionar(CoadorDeCenteioDoBarLote4157.gorjeta_coador_de_centeio_do_bar()) # Fatia 4157: O coador de centeio do bar foi adicionado ao jogo.
	Grana.adicionar(MoedorDeSorgoDoBarLote4162.gorjeta_moedor_de_sorgo_do_bar()) # Fatia 4162: O moedor de sorgo do bar foi adicionado ao jogo.
	Grana.adicionar(CoadorDeAmarantoDoBarLote4167.gorjeta_coador_de_amaranto_do_bar()) # Fatia 4167: O coador de amaranto do bar foi adicionado ao jogo.
	Grana.adicionar(MoedorDeCanjicaDoBarLote4172.gorjeta_moedor_de_canjica_do_bar()) # Fatia 4172: O moedor de canjica do bar foi adicionado ao jogo.
	compras_no_bar += 1
	return PRECO_OLEO_DO_BAR
