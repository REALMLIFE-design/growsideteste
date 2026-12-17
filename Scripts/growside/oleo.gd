extends Node
class_name OleoDoSet

## Oleo do Set: refinamento do produto. Com a(panela) certa, 3 de brisa
## viram 1 oleo no quintal (pelo celular, na aba Inicio). O oleo so tem
## comprador no Baile do Set: unidade vende por R$75 fixo, sem
## desconfianca de cliente novo. Produto de quem ja tem nome.

const BRISA_POR_OLEO := 3
const PRECO_OLEO := 75
const CALOR_VENDA_OLEO := 7.0

static var oleo := 0
static var oleos_vendidos := 0

static func converter() -> bool:
	# Fatia 116 (Peneira de Tela): com a peneira, 2 de brisa bastam pro oleo.
	if Grana.brisa < PeneiraDeTela.brisa_por_oleo():
		return false
	Grana.brisa -= PeneiraDeTela.brisa_por_oleo()
	oleo += 1
	return true

static func vender_no_baile() -> int:
	if oleo <= 0:
		return -1
	oleo -= 1
	oleos_vendidos += 1
	Calor.adicionar(CALOR_VENDA_OLEO)
	Grana.adicionar(PanelaDePressao.preco_oleo())
	Grana.adicionar(CaixaDeFosforo.palito_aceso()) # Fatia 329: a caixinha de fosforo rende o palito do agradecimento
	Grana.adicionar(GalaoDoOleo.gorjeta_galao()) # Fatia 464: o galão do óleo rende a gorjeta do galão cheio
	Grana.adicionar(FunilDeZinco.gorjeta_funil()) # Fatia 489: o funil de zinco rende a gorjeta da troca sem poça
	Grana.adicionar(BicoDaTinta.gorjeta_bico()) # Fatia 513: o bico de tinta rende a gorjeta do cliente que voltou pelo rótulo
	Grana.adicionar(FiltroDoOleo.gorjeta_filtro()) # Fatia 556: o filtro rende a gorjeta do motor que ronrona
	Grana.adicionar(VaretaDoOleo.gorjeta_vareta()) # Fatia 572: a vareta rende a gorjeta do óleo na medida certa
	Grana.adicionar(FunilDoOleo.gorjeta_funil()) # Fatia 585: o funil rende a gorjeta do oleo sem desperdicio
	Grana.adicionar(PeneiraDoOleo.gorjeta_peneira()) # Fatia 598: a peneira rende a reciclagem limpa do oleo coado
	Grana.adicionar(CoadorDoOleo.gorjeta_coador()) # Fatia 611: o coador rende a troca que ninguem percebe que foi feita
	Grana.adicionar(BaldeDoOleo.gorjeta_balde()) # Fatia 624: o balde rende o motor que nunca trava
	Grana.adicionar(BorraDoOleo.gorjeta_borra()) # Fatia 637: a borra rende o motor que fica liso como seda
	Grana.adicionar(BicoDoOleo.gorjeta_bico()) # Fatia 650: o bico rende a gota que nunca caiu fora
	Grana.adicionar(PanoDoOleo.gorjeta_pano()) # Fatia 663: o pano rende a mao limpa antes do lanche
	Grana.adicionar(TampaDoOleo.gorjeta_tampa()) # Fatia 676: a tampa rende o motor que ficou novo por dentro
	Grana.adicionar(SifaoDoOleo.gorjeta_sifao()) # Fatia 689: o sifao rende a obra que ninguem percebeu
	Grana.adicionar(AlicateDoOleo.gorjeta_alicate()) # Fatia 702: o alicate rende o aperto que ninguem conseguia dar
	Grana.adicionar(JuntaDoOleo.gorjeta_junta()) # Fatia 715: a junta rende o oleo que ficou no lugar dele
	Grana.adicionar(DosadorDoOleo.gorjeta_dosador()) # Fatia 728: o dosador rende a gota que ninguem desperdicava mais
	Grana.adicionar(CarterDoOleo.gorjeta_carter()) # Fatia 741: o carter rende o oleo que nao vazava na garagem
	Grana.adicionar(VedacaoDoOleo.gorjeta_vedacao()) # Fatia 754: a vedacao rende o motor que ficava limpo
	Grana.adicionar(EspatulaDoOleo.gorjeta_espatula()) # Fatia 767: a espatula rende a troca que saia limpa e rapida
	Grana.adicionar(GaxetaDoOleo.gorjeta_gaxeta()) # Fatia 780: a gaxeta rende o motor que parou de sujar o piso
	Grana.adicionar(GraxaDoOleo.gorjeta_graxa()) # Fatia 793: a graxa rende o motor girando macio ate de madrugada
	Grana.adicionar(BisnagaDoOleo.gorjeta_bisnaga()) # Fatia 806: a bisnaga rende a graxa no dente da engrenagem
	Grana.adicionar(BotijaDoOleo.gorjeta_botija()) # Fatia 820: a botija rende o oleo guardado atras da porta
	Grana.adicionar(MeguinhaDoOleo.gorjeta_meguinha()) # Fatia 833: a meguinha rende a última gota que nunca ficava no saquinho
	Grana.adicionar(EsponjinhaDoOleo.gorjeta_esponjinha()) # Fatia 846: a esponjinha rende a pingadeira que nunca manchava o chão
	Grana.adicionar(GolesinhoDoOleo.gorjeta_golesinho()) # Fatia 859: o golesinho rende o gole que refrescava a oficina entre uma troca e outra
	Grana.adicionar(MentirinhaDoOleo.gorjeta_mentirinha()) # Fatia 872: a mentirinha rende o troco que o fregues deixava acreditando no milagre do motor
	Grana.adicionar(BujaoDoOleo.gorjeta_bujao()) # Fatia 885: o bujao rende o troco que ficava embaixo do banco de lata da oficina
	Grana.adicionar(RosetaDoOleo.gorjeta_roseta()) # Fatia 898: a roseta que fechava a tampa do oleo e nao deixava vazar nada
	Grana.adicionar(CanoaDoOleo.gorjeta_canoa()) # Fatia 911: a canoa que atravessava a poça de oleo sem emborcar
	Grana.adicionar(PipetaDoOleo.gorjeta_pipeta()) # Fatia 937: a pipeta que media a gota certinha sem derramar nada
	Grana.adicionar(CantimploraDoOleo.gorjeta_cantimplora()) # Fatia 950: a cantimplora guardava a agua limpa pro dia inteiro de trabalho no oleo
	Grana.adicionar(ChiqueiroDoOleo.gorjeta_chiqueiro()) # Fatia 963: o chiqueiro rende a cerca que o porco respeitava e o oleo nunca mais derramou
	Grana.adicionar(TarroDoOleo.gorjeta_tarro()) # Fatia 976: o tarro recolhia o oleo velho da bandeja e virava grana no fim do dia
	Grana.adicionar(BorralheiraDoOleo.gorjeta_borralheira()) # Fatia 989: a borralheira acendia o fogo da forja e o oleo quente rendia prata a cada peça temperada
	Grana.adicionar(FrascoDoOleo.gorjeta_frasco()) # Fatia 1002: o frasco de vidro guardava o oleo fino da macumba e a cada conta rendia prata pra forja
	Grana.adicionar(CadimbaDoOleo.gorjeta_cadimba()) # Fatia 1015: a cadimba de barro guardava a gordura do oleo e a panela nunca faltava na cozinha do barracao
	Grana.adicionar(BagaceiraDoOleo.gorjeta_bagaceira()) # Fatia 1028: a bagaceira do olho prensava o resto do bagaco e cada gota que sobrava rendia prata pra forja
	Grana.adicionar(BicaDoOleo.gorjeta_bica()) # Fatia 1041: a bica de cobre da forja despejava o oleo quente em fio fino e nada se perdia e cada pinga rendia prata
	Grana.adicionar(MancalDoOleo.gorjeta_mancal()) # Fatia 1054: o mancal do oleo deixava a roda girar lisa sem engasgo nenhum e a maquina nao perdia nem uma gota e cada volta rendia prata
	Grana.adicionar(VirolaDoOleo.gorjeta_virola()) # Fatia 1066: a virola de bronze travava o cano do oleo sem folga nenhuma e a juncao nao pingava nunca e a maquina rodava limpa e cada volta rendia prata
	Grana.adicionar(AlmotoliaDoOleo.gorjeta_almotolia()) # Fatia 1078: a almotolia de bico fino aplicava o oleo no ponto certo da engrenagem sem desperdicar uma gota e a maquina nunca rangia e cada gota rendia prata
	Grana.adicionar(PistaoDoOleo.gorjeta_pistao()) # Fatia 1091: o pistao da bomba de oleo medido a golpe subia e descia no ritmo do pe do fregues e a medida nunca mentia e cada golpe rendia prata
	Grana.adicionar(ManometroDoOleo.gorjeta_manometro()) # Fatia 1104: o manometro do oleo de vidro redondo apontava a pressao certa da bomba e o fregues via o ponteiro e confiava na dose e cada leitura rendia prata
	Grana.adicionar(GotejadorDoOleo.gorjeta_gotejador()) # Fatia 1117: o gotejador de vidro na bica do oleo contava a dose gota a gota e nenhum fregues reclamava de falta ou excesso e cada gota rendia prata
	Grana.adicionar(MedidorDoOleo.gorjeta_medidor()) # Fatia 1127: o medidor de latão riscado no balde do oleo media o litro certinho sem balança e a conta fechava de olho e cada litro rendia prata
	Grana.adicionar(BorbulhadorDoOleo.gorjeta_borbulhador()) # Fatia 1137: o borbulhador de pedra porosa no fundo do tanque do oleo lavava a borra em fio de ar e o produto saia limpo de primeira e cada limpeza rendia prata
	Grana.adicionar(ViscosimetroDoOleo.gorjeta_viscosimetro()) # Fatia 1150: o viscosimetro de vidro do oleo media a queda da bolinha no tubo e a visura certeira garantia lote aprovado na porta do comprador e cada medida rendia prata
	Grana.adicionar(ColherDePauDoOleo.gorjeta_colher_de_pau()) # Fatia 1163: a colher de pau do oleo mexia a panela da borra no fogo brando e a escuma amarela subindo na borda dizia ponto de engarrafar e cada mexida rendia prata
	Grana.adicionar(BorboletinhaDoOleo.gorjeta_oleo()) # Fatia 1174: a borboletinha amarela que pousava na borda da panela de borra do oleo dizia que o ponto tava certo e a visita que via a asa aberta no vapor puxava caso e cada pouso rendia prata
	Grana.adicionar(SeringaDoOleo.gorjeta_oleo()) # Fatia 1187: a seringa de metal do oleo medindo a dose certa na linha do vidro enchia a garrafinha ate o risco sem transbordar e a medida certinha deixava o fregues satisfeito e cada dose rendia prata
	Grana.adicionar(CopoDeRedeDoOleo.gorjeta_oleo()) # Fatia 1213: o copo de rede pendurado no balcao do oleo escorria a ultima gota da garrafa velha sem desperdicar nada e o fregues vendo a economia voltava na semana seguinte e cada copo rendia prata
	Grana.adicionar(VidroDeRelogioDoOleo.gorjeta_oleo()) # Fatia 1200: o vidro de relogio velho na bancada do oleo servia de lente pra olhar a cor da borra contra a luz do dia e quem via o vidro amarelado certo comprava confiado e cada olhada rendia prata
	Grana.adicionar(SireteDoOleo.gorjeta_sirete()) # Fatia 924: a sirete que anunciava a chegada do fregues antes mesmo do motor ouvir
	return PanelaDePressao.preco_oleo()
