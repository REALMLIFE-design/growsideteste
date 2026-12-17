extends RefCounted
class_name SeguroDoSet

## O seguro do set: apolice vendida no Banco da Brisa por R$150.
## Coberta a apolice, a proxima zefa da policia devolve metade da
## perda de grana — so que o seguro cobre uma apreensao so: usou,
## acabou, e preciso pagar outra. Contra prisao nao ha apolice.

const PRECO_APOLICE := 150
const REEMBOLSO_POR_PERDA := 0.5

static var cobertura := false
static var apolices := 0

static func comprar() -> bool:
	if cobertura:
		return false
	if not Grana.gastar(PRECO_APOLICE):
		return false
	cobertura = true
	apolices += 1
	return true

static func indenizar(perda: int) -> int:
	if not cobertura or perda <= 0:
		return 0
	cobertura = false
	var reembolso := int(perda * SeloDaApolice.fator_reembolso()) # Fatia 139: o selo carimbado sobe o reembolso
	if reembolso > 0:
		Grana.adicionar(reembolso)
		Grana.adicionar(ChaveiroDaApolice.caixinha_chaveiro()) # Fatia 461: o chaveiro da apólice rende a caixinha do despachante
		Grana.adicionar(CasacoDoDespachante.caixinha_casaco()) # Fatia 486: o casaco do despachante rende a caixinha da papelada terno
		Grana.adicionar(MochilaDaApolice.gorjeta_mochila()) # Fatia 510: a mochila de lona rende a caixinha da papelada inteira
		Grana.adicionar(LanternaDoSeguro.gorjeta_lanterna()) # Fatia 557: a lanterna rende a gorjeta do cliente socorrido a tempo
		Grana.adicionar(GuardaChuvaDoSeguro.gorjeta_guarda_chuva()) # Fatia 573: o guarda-chuva rende a gorjeta do cliente que ficou sequinho
		Grana.adicionar(VistoriaDoSeguro.gorjeta_vistoria()) # Fatia 586: a vistoria rende a gorjeta da papelada aprovada de primeira
		Grana.adicionar(GuinchoDoSeguro.gorjeta_guincho()) # Fatia 599: o guincho rende o reboque sem sufoco na chuva
		Grana.adicionar(ApoliceDoSeguro.gorjeta_apolice()) # Fatia 612: a apolice rende a tranqulidade de assinar sem ler as letras miudas
		Grana.adicionar(FrigideiraDoSeguro.gorjeta_frigideira()) # Fatia 625: a frigideira rende o ovo que sempre vira
		Grana.adicionar(BoletoDoSeguro.gorjeta_boleto()) # Fatia 638: o boleto rende a apolice que nunca deixa a mae na mao
		Grana.adicionar(ChineloDoSeguro.gorjeta_chinelo()) # Fatia 651: o chinelo rende o imprevisto que nunca pegou de surpresa
		Grana.adicionar(TrianguloDoSeguro.gorjeta_triangulo()) # Fatia 664: o triangulo rende o aviso que chegou antes do risco
		Grana.adicionar(StepDoSeguro.gorjeta_step()) # Fatia 677: o step rende a viagem que nunca parou no acostamento
		Grana.adicionar(CintoDoSeguro.gorjeta_cinto()) # Fatia 690: o cinto rende o estalo que veio antes do susto
		Grana.adicionar(ExtintorDoSeguro.gorjeta_extintor()) # Fatia 703: o extintor rende o susto apagado antes de virar historia
		Grana.adicionar(MacacoDoSeguro.gorjeta_macaco()) # Fatia 716: o macaco rende o carro erguido quando o pneu deu o adeus
		Grana.adicionar(CapaceteDoSeguro.gorjeta_capacete()) # Fatia 729: o capacete rende a guinada que ia sem cobrar extra
		Grana.adicionar(AirbagDoSeguro.gorjeta_airbag()) # Fatia 742: o airbag rende a freada que abriu na hora certa
		Grana.adicionar(FranquiaDoSeguro.gorjeta_franquia()) # Fatia 755: a franquia rende o desconto de quem nunca bateu
		Grana.adicionar(ChaveDeRodaDoSeguro.gorjeta_chavederoda()) # Fatia 768: a chave de roda rende o cuidado que virou defesa
		Grana.adicionar(FunilariaDoSeguro.gorjeta_funilaria()) # Fatia 781: a funilaria rende o amassado que sumiu antes da reclamacão
		Grana.adicionar(ParabrisaDoSeguro.gorjeta_parabrisa()) # Fatia 794: o parabrisa rende o vidro novo sem chororo
		Grana.adicionar(BigodeiraDoSeguro.gorjeta_bigodeira()) # Fatia 808: a bigodeira rende o amassado que voltou esticado
		Grana.adicionar(JericocaDoSeguro.gorjeta_jericoca()) # Fatia 821: a jericoca rende o doce que ficou esperando no porta-luas
		Grana.adicionar(SaboneteDoSeguro.gorjeta_sabonete()) # Fatia 834: o sabonete rende a mao limpa que assinou a proxima apolice
		Grana.adicionar(GuardinhaDaEntrada.gorjeta_guardinha()) # Fatia 847: o guardinha rende o oleo de vigiar a porta da seguradora
		Grana.adicionar(SamburaDoSeguro.gorjeta_sambura()) # Fatia 860: o sambura rende o lanche que esperava o cliente na porta da seguradora
		Grana.adicionar(PitangueiraDoSeguro.gorjeta_pitangueira()) # Fatia 873: a pitangueira rende as pitangas doces que adoçavam a espera da apólice
		Grana.adicionar(FerrolhoDoSeguro.gorjeta_ferrolho()) # Fatia 886: o ferrolho rende a tranquilidade que a chave perdida não fechava mais
		Grana.adicionar(TamborilDoSeguro.gorjeta_tamboril()) # Fatia 899: o tamboril rende o pescoço firme que segurava a porta do cofre
		Grana.adicionar(CandeeiroDoSeguro.gorjeta_candeeiro()) # Fatia 912: o candeeiro rende a luz que vigiava o cofre a noite toda
		Grana.adicionar(JaneleiraDoSeguro.gorjeta_janeleira()) # Fatia 938: a janeleira rende a grade que ninguem arrombava nunca
		Grana.adicionar(RezadeiraDoSeguro.gorjeta_rezadeira()) # Fatia 951: a rezadeira benzia o carro e o seguro nunca dava problema
		Grana.adicionar(DoutorDoSeguro.gorjeta_doutor()) # Fatia 964: o doutor rende o atestado que livrava o seguro de qualquer multa sem discussao
		Grana.adicionar(PonchoDoSeguro.gorjeta_poncho()) # Fatia 977: o poncho enxugava o motorista da chuva e o seguro nao pagava um tostao de resfriado
		Grana.adicionar(BuleDoSeguro.gorjeta_bule()) # Fatia 990: o bule do seguro servia o chá quente na guarita e rendia prata a cada sinistro evitado
		Grana.adicionar(BotasDoSeguro.gorjeta_botas()) # Fatia 1003: as botas cruzadas seguravam o peao na lama do pátio e cada sinistro evitado rendia prata
		Grana.adicionar(FraldaDoSeguro.gorjeta_fralda()) # Fatia 1016: a fralda branca na janela da guarita avisava que o seguro vigiava e cada aviso rendia prata
		Grana.adicionar(RebocoDoSeguro.gorjeta_reboco()) # Fatia 1029: o reboco fresco da guarita tapava a rachadura antes que ela virasse sinistro e cada parede rendia prata
		Grana.adicionar(CorrentezaDoSeguro.gorjeta_correnteza()) # Fatia 1042: a correnteza no arroio da guarita levava embora todo perigo que tentava cruzar e nada chegava perto da banca e cada corrente rendia prata
		Grana.adicionar(AvalistaDoSeguro.gorjeta_avalista()) # Fatia 1055: o avalista do seguro assinava de proprio punho a garantia da banca e ninguem duvidava do papel e cada assinatura rendia prata
		Grana.adicionar(FiadorDoSeguro.gorjeta_fiador()) # Fatia 1067: o fiador do seguro firmava a palavra com o nome limpo na feira e o contrato da banca nunca caia por falta de garantia e cada firma rendia prata
		Grana.adicionar(GarantiaRealDoSeguro.gorjeta_garantia_real()) # Fatia 1079: a garantia real do seguro era o galao de prata velha guardado no cofre da guarita e quem via sabia que a banca valia e cada olhada rendia prata
		Grana.adicionar(TestemunhaDoSeguro.gorjeta_testemunha()) # Fatia 1092: a testemunha do seguro assinava na linha de baixo da apolice e o nome dela valia mais que contrato impresso e ninguem discutia a cobertura e cada assinatura rendia prata
		Grana.adicionar(GuardiaoDoSeguro.gorjeta_guardiao()) # Fatia 1105: o guardiao do seguro era o cachorro de rua adotado que dormia na porta da guarita e latia pra quem chegava sem respeito e a banca dormia tranquila e cada latido rendia prata
		Grana.adicionar(PeritoDoSeguro.gorjeta_perito()) # Fatia 1118: o perito do seguro olhava o amassado com lupa e dizia o valor justo na hora e ninguem saia no prejuizo e cada vistoria rendia prata
		Grana.adicionar(AtendenteDoSeguro.gorjeta_atendente()) # Fatia 1128: a atendente da guarita do seguro anotava o pedido no caderno sem enrolar e o papel saia assinado na hora e o fregues voltava contente e cada anotacao rendia prata
		Grana.adicionar(BilhetinhoDePrataDoSeguro.gorjeta_bilhetinho_de_prata()) # Fatia 1138: o bilhetinho de prata da apolice do seguro saia carimbado na hora e o fregues guardava no bolso do camisa e cada bilhete rendia prata
		Grana.adicionar(PescocoDeCisneDoSeguro.gorjeta_pescoco_de_cisne()) # Fatia 1151: o pescoco de cisne da lampada da guarita do seguro apontava a luz pro formulario e a letra do pedido saia reta no risco e cada formulario rendia prata
		Grana.adicionar(LamparinaDoSeguro.gorjeta_seguro()) # Fatia 1175: a lamparina de querosene no pe da mesa da guarita do seguro dava luz que nao tremia e a firma que assinava de noite via a propria letra clara no papel e cada firma ficava
		Grana.adicionar(SeladoraDoSeguro.gorjeta_seguro()) # Fatia 1188: a seladora de lacre da guarita do seguro fechava a apolice no envelope com o selo quente e o papel que chegava lacrado na firma nao abria antes da data e cada lacre rendia prata
		Grana.adicionar(AzaradoDoSeguro.gorjeta_seguro()) # Fatia 1214: o azarado da guarita do seguro contava a historia do dia de sorte que deu errado na fila e o fregues rindo da azaracao assinava a apolice na hora e cada historia rendia prata
		Grana.adicionar(TarjaDoSeguro.gorjeta_seguro()) # Fatia 1201: a tarja preta de papel na borda do formulario da guarita do seguro marcava o documento urgente que saltava da pilha e a firma que recebia o papel com tarja resolvia no mesmo dia e cada tarja rendia prata
		Grana.adicionar(SelinhoDoSeguro.gorjeta_selinho()) # Fatia 1164: o selinho de cera da guarita do seguro fechava a apolice dobrada no lacre vermelho e quem recebia guardava no bolso do peito e cada lacre rendia prata
		Grana.adicionar(TrigalDoSeguro.gorjeta_trigal()) # Fatia 925: o trigal rendia a farinha que sustentava a sede do seguro
	return reembolso
