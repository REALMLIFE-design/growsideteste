extends RefCounted
class_name RifaDoSet

## Rifa do Set: no meio do baile o Levi compra bilhete com o cara da
## rifa. R$20 o bilhete, um por baile. Quando o baile acaba, o set
## sorteia: 25% de chance de levar R$250. Se nao der, o bilhete vira
## papel de enrolar baseado — e o dinheiro ficou na caixinha.

const PRECO_BILHETE := 20
const PREMIO := 250
const CHANCE_GANHAR := 0.25

static var bilhetes := 0
static var premios := 0
static var bilhete_atual := false

static func comprar_bilhete() -> bool:
	if bilhete_atual:
		return false
	if not Grana.gastar(PRECO_BILHETE):
		return false
	bilhete_atual = true
	bilhetes += 1
	return true

static func tem_bilhete() -> bool:
	return bilhete_atual

static func sortear() -> bool:
	bilhete_atual = false
	# Fatia 113 (Bilhete Premiado): com o bilhete de compadre, o sorteio roda 40%.
	if randf() < BilhetePremiado.chance() + EncardedorDoFio.chance_extra():
		premios += 1
		Grana.adicionar(PREMIO)
		Grana.adicionar(BilheteDoCaixa.premio_extra()) # Fatia 202: o canhoto do caixa engorda o prêmio
		Grana.adicionar(PontinhoDaSorte.gorjeta_pontinho()) # Fatia 456: o pontinho vermelho rende a gorjeta da sorte
		Grana.adicionar(CanetaDaRifa.caixinha_caneta()) # Fatia 470: a caneta da rifa rende a caixinha da assinatura
		Grana.adicionar(CartuchoDaRifa.gorjeta_cartucho()) # Fatia 494: o cartucho rende a comissão do bloco que não acaba
		Grana.adicionar(GavetaDaRifa.gorjeta_gaveta()) # Fatia 561: a gaveta rende a comissão dos bilhetes arquivados
		Grana.adicionar(SeloDaRifa.gorjeta_selo()) # Fatia 577: o selo rende a confianca do apostador autenticado
		Grana.adicionar(BolaDeCristalDaRifa.gorjeta_cristal()) # Fatia 590: a bola de cristal rende a fila dos curiosos do futuro
		Grana.adicionar(TamborDaRifa.gorjeta_tambor()) # Fatia 603: o tambor rende o suspense da bolinha que sobe
		Grana.adicionar(BilheteDoPremio.gorjeta_bilhete()) # Fatia 616: o bilhete rende o numero que da sorte
		Grana.adicionar(PrensaDaRifa.gorjeta_prensa()) # Fatia 629: a prensa rende o numero que saia autenticado
		Grana.adicionar(CartelaDaRifa.gorjeta_cartela()) # Fatia 642: a cartela rende a marca que nunca sai do lapis
		Grana.adicionar(BolaDaRifa.gorjeta_bola()) # Fatia 655: a bolinha rende o numero que virou a semana
		Grana.adicionar(GloboDaRifa.gorjeta_globo()) # Fatia 668: o globo rende o sorteio que embaralhou o destino
		Grana.adicionar(BanquinhoDaRifa.gorjeta_banquinho()) # Fatia 681: o banquinho rende o bilhete vendido na calada
		Grana.adicionar(TituloDaRifa.gorjeta_titulo()) # Fatia 694: o titulo rende o premio que so saiu quando deu
		Grana.adicionar(CofrinhoDaRifa.gorjeta_cofrinho()) # Fatia 707: o cofrinho rende o troco que voltava pro premio
		Grana.adicionar(RaspadinhaDaRifa.gorjeta_raspadinha()) # Fatia 720: a raspadinha rende a sorte que raspava com a moeda do troco
		Grana.adicionar(PandeiroDaRifa.gorjeta_pandeiro()) # Fatia 733: o pandeiro rende a roda que tocava ate o bilhete esgotar
		Grana.adicionar(AlmofadinhaDaRifa.gorjeta_almofadinha()) # Fatia 746: a almofadinha rende o premio que todo mundo queria tirar
		Grana.adicionar(RoletaDaRifa.gorjeta_roleta()) # Fatia 759: a roleta rende o giro que a festa inteira acompanha
		Grana.adicionar(CestaDaRifa.gorjeta_cesta()) # Fatia 772: a cesta rende o premio que todo mundo apostava
		Grana.adicionar(CordinhaDaRifa.gorjeta_cordinha()) # Fatia 785: a cordinha rende os numeros que ficaram na vista de todos
		Grana.adicionar(FichinhaDaRifa.gorjeta_ficha()) # Fatia 798: a fichinha rende o numero comprado fiado no caderno
		Grana.adicionar(PatazinhaDaRifa.gorjeta_patazinha()) # Fatia 812: a patazinha rende o numero que a galinha ciscou
		Grana.adicionar(RolinhoDaRifa.gorjeta_rolinho()) # Fatia 825: o rolinho rende o numero a lapis que ninguém apagava
		Grana.adicionar(TombolaDaRifa.gorjeta_tombola()) # Fatia 838: a tombola rende a bolinha que soltava na mesinha da vovó
		Grana.adicionar(PitangaDaRifa.gorjeta_pitanga()) # Fatia 851: a pitanga rende o saquinho que vinha com o bilhete premiado
		Grana.adicionar(MangaRosaDaRifa.gorjeta_manga_rosa()) # Fatia 864: a manga rosa rende o enfeite que chamava fregues na mesa da rifa
		Grana.adicionar(SertanejoDaRifa.gorjeta_sertanejo()) # Fatia 877: o sertanejo rende o violao que enchia a rifa ate o ultimo bilhete
		Grana.adicionar(GalhetaDaRifa.gorjeta_galheta()) # Fatia 890: a galheta rende o giro que decidia o premiado da rifa
		Grana.adicionar(SerenoDaRifa.gorjeta_sereno()) # Fatia 903: o sereno rende a noite fria que juntava a fila da rifa
		Grana.adicionar(JarrinhaDaRifa.gorjeta_jarrinha()) # Fatia 916: o sereno rende a noite fria que juntava a fila da rifa
		Grana.adicionar(CumbaDaRifa.gorjeta_cumba()) # Fatia 929: a cumba rende a arruaça que animava a fila esperando o numero sorteado
		Grana.adicionar(AlgibeiraDaRifa.gorjeta_algibeira()) # Fatia 942: a algibeira rende o bilhete de ouro que dobrou dentro do colete ate a hora do sorteio
		Grana.adicionar(CarretelDaRifa.gorjeta_carretel()) # Fatia 955: o carretel enrolava o fio que puxava o numero sorteado na hora certa
		Grana.adicionar(FoiceDaRifa.gorjeta_foice()) # Fatia 968: a foice ceifava o trigo que virava o premio da rifa no fim da tarde
		Grana.adicionar(TalabarteDaRifa.gorjeta_talabarte()) # Fatia 981: o talabarte segurava a espingarda do vencedor e ele colava na banca pra rifa seguinte
		Grana.adicionar(CuteloDaRifa.gorjeta_cutelo()) # Fatia 994: o cutelo afiava o premio da rifa e cada passe rendia prata
		Grana.adicionar(BoleadoraDaRifa.gorjeta_boleadora()) # Fatia 1007: a boleadora rodava no ar da feira e o premio da rifa nunca mais escapava da banca
		Grana.adicionar(UrnaDaRifa.gorjeta_urna()) # Fatia 1020: a urna de madeira guardava os bilhetes da rifa e cada tirada rendia prata pra banca
		Grana.adicionar(RecoRecoDaRifa.gorjeta_reco_reco()) # Fatia 1033: o reco reco chamava a roda da rifa do outro canto da feira e todo mundo chegava perto e cada chamada rendia prata
		Grana.adicionar(PedraFirmeDaRifa.gorjeta_pedra_firme()) # Fatia 1046: a pedra firme onde a banca assentava aguentava qualquer vento da feira e a rifa nunca tombava e cada sorteio rendia prata
		Grana.adicionar(MinhocaDaRifa.gorjeta_minhoca()) # Fatia 1059: a lata de minhoca do sitio era o premio vivo da rifa que todo pescador queria levar e a fila dobrava a esquina e cada bilhete rendia prata
		Grana.adicionar(GaiolaDaRifa.gorjeta_gaiola()) # Fatia 1071: a gaiola de varas do canario era o premio cantado da rifa e o passaro puxava a roda da feira inteira e cada nota rendia prata
		Grana.adicionar(CantigaDaRifa.gorjeta_cantiga()) # Fatia 1083: a cantiga do rifeiro anunciava o premio rimando de porta em porta e a dona da casa saia pra comprar o numero e cada verso rendia prata
		Grana.adicionar(TabuletaDaRifa.gorjeta_tabuleta()) # Fatia 1096: a tabuleta pendurada no pescoco do rifeiro listava o premio em letra grande e quem lia ja vinha com o tostao na mao e cada leitura rendia prata
		Grana.adicionar(TarraxaDaRifa.gorjeta_tarraxa()) # Fatia 1109: a tarraxa de papel da rifa enrolava o bilhete do premio dentro do rolo e quem comprava desenrolava devagar sentindo a sorte vir e cada desenrolada rendia prata
		Grana.adicionar(GaiolinhaDaRifa.gorjeta_gaiolinha()) # Fatia 1122: a gaiolinha de arame da rifa levava o passarinho do premio preto na esquina e o bilhete era quem soltava a porta e a roda juntava pra ver e cada soltura rendia prata
		Grana.adicionar(PeruinhaDaRifa.gorjeta_peruinha()) # Fatia 1132: a peruinha de pena colorida presa na aba do chapeu do rifeiro tremia quando passava fregues bom e quem via a pena aberta comprava sem perguntar e cada tremida rendia prata
		Grana.adicionar(BalaoMulticoloridoDaRifa.gorjeta_balao_multicolorido()) # Fatia 1142: o balao multicolorido solto no ar do terreiro da rifa subia rajado e a meninada corria atras e quem olhava pra cima comprava bilhete na hora e cada subida rendia prata
		Grana.adicionar(PeneirinhaDeLataDaRifa.gorjeta_peneirinha_de_lata()) # Fatia 1155: a peneirinha de lata da rifa tirava o numero premiado da peneira com a mao fechada e o sortudo levantando o braco e cada sorteio rendia prata
		Grana.adicionar(GalinhoDaRifa.gorjeta_galinho()) # Fatia 1168: o galinho de lata da banca da rifa bicava o bilhete premiado na peneira e a molecada gritava bico nele e a risada puxava comprador e cada bicada rendia prata
		Grana.adicionar(CumbucasDaRifa.gorjeta_rifa()) # Fatia 1179: as cumbucas de barro empilhadas na banca da rifa sorteadas um a um davam o premio pequeno na hora e quem levava a cumbuca voltava comprar bilhete pela pilha inteira e cada sorteio rendia prata
		Grana.adicionar(FunilzinhaDaRifa.gorjeta_rifa()) # Fatia 1205: a funilzinha de lata pendurada no cordao da banca da rifa despejava os numeros sorteados no pote de vidro e a conferencia ficava em volta torcendo junto e cada sorteio rendia prata
		Grana.adicionar(ChapeuDePalhaDaRifa.gorjeta_rifa()) # Fatia 1218: o chapeu de palha virado pra cima no balcao da banca da rifa recolhia os bilhetes do sorteio da tarde e quem jogava o bilhete no chapeu ja ficava esperando o premio e cada sorteio rendia prata
		Grana.adicionar(SarilhoDaRifa.gorjeta_rifa()) # Fatia 1192: o sarilho de corda na bancada da rifa girava o tambor dos bilhetes com o guizo de lata e o barulho do giro chamando a molecada da rua e cada rodada de girar rendia prata
		return true
	return false
