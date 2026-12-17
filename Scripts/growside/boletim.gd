extends RefCounted
class_name BoletimDoSet

## O boletim do set: fechou a temporada, a contabilidade do Smoke Way
## acerta as conta com quem trabalhou. Cada venda feita na quadra e
## cada ponto de respeito com o Comendador vira premio na hora do
## reset — a brisa nao se perde, ela vira salário de fim de ciclo.

const PREMIO_POR_VENDA := 15
const PREMIO_POR_RESPEITO := 50

static var boletins_fechados := 0

static func premio_previsto() -> int:
	return Clientela.vendas_na_rua * PREMIO_POR_VENDA + Comendador.respeito * PREMIO_POR_RESPEITO

static func fechar() -> int:
	var premio := premio_previsto()
	if premio > 0:
		Grana.adicionar(premio)
		Grana.adicionar(GrapadoDoBoletim.gorjeta_grapado()) # Fatia 458: o grampo metálico rende a gorjeta da conta acertada
		Grana.adicionar(CanetinhaDoBoletim.gorjeta_canetinha()) # Fatia 500: a canetinha fluorescente rende a gorjeta da conta marcada
		Grana.adicionar(ReguaDaMargem.gorjeta_regua()) # Fatia 527: a regua rende a gorjeta da conta tracada linha reta
		Grana.adicionar(ApontadorDoBoletim.gorjeta_apontador()) # Fatia 540: o apontador rende a gorjeta da conferencia afiada
		Grana.adicionar(FicharioDoBoletim.gorjeta_fichario()) # Fatia 553: o fichario rende a gorjeta da papelada que nunca se perde
		Grana.adicionar(CanetaDoBoletim.gorjeta_caneta()) # Fatia 569: a caneta rende a gorjeta da letra que não rabiscou
		Grana.adicionar(LapiseiraDoBoletim.gorjeta_lapiseira()) # Fatia 582: a lapiseira rende a nota do marcador sem rasura
		Grana.adicionar(GrafiteDoBoletim.gorjeta_grafite()) # Fatia 595: o pote de grafite rende a risada do rascunho
		Grana.adicionar(BorrachaDoBoletim.gorjeta_borracha()) # Fatia 608: a borracha rende a segunda chance que salva a prova
		Grana.adicionar(CorretivoDoBoletim.gorjeta_corretivo()) # Fatia 621: o corretivo rende a nota que volta limpa
		Grana.adicionar(GizDoBoletim.gorjeta_giz()) # Fatia 634: o giz rende o quadro que ganha vida de novo
		Grana.adicionar(LancheiraDoBoletim.gorjeta_lancheira()) # Fatia 647: a lancheira rende o lanche que sumia no primeiro recreio
		Grana.adicionar(EstojoDoBoletim.gorjeta_estojo()) # Fatia 660: o estojo rende o emprestimo que nunca voltou
		Grana.adicionar(CapaDoBoletim.gorjeta_capa()) # Fatia 673: a capa rende a semana que a nota ficou escondida
		Grana.adicionar(MochilaDoBoletim.gorjeta_mochila()) # Fatia 686: a mochila rende o peso que virou rotina de costume
		Grana.adicionar(TinteiroDoBoletim.gorjeta_tinteiro()) # Fatia 699: o tinteiro rende a assinatura que firmava a nota
		Grana.adicionar(LousaDoBoletim.gorjeta_lousa()) # Fatia 712: a lousa rende a nota que aparecia antes de virar papel
		Grana.adicionar(PautaDoBoletim.gorjeta_pauta()) # Fatia 725: a pauta rende a linha que nao deixava a conta fugir
		Grana.adicionar(ClampoDoBoletim.gorjeta_clampo()) # Fatia 738: o clampo rende as notas que nao podiam se perder
		Grana.adicionar(AgendaDoBoletim.gorjeta_agenda()) # Fatia 751: a agenda rende a pagina de quem voltava pagar
		Grana.adicionar(BorraoDoBoletim.gorjeta_borrao()) # Fatia 764: o borrão rende o risco que fechava o fiado pago
		Grana.adicionar(CarimboDoBoletim.gorjeta_carimbo()) # Fatia 777: o carimbo rende o selo que ninguem discutia mais
		Grana.adicionar(DuplicataDoBoletim.gorjeta_duplicata()) # Fatia 790: a duplicata rende as duas vias que acabaram com a discussao
		Grana.adicionar(EtiquetinhaDoBoletim.gorjeta_etiqueta()) # Fatia 803: a etiquetinha rende a via que ninguem confundia
		Grana.adicionar(CartazzinhoDoBoletim.gorjeta_cartazzinho()) # Fatia 817: o cartazzinho rende o aviso que anunciava na porta
		Grana.adicionar(EditalDoBoletim.gorjeta_edital()) # Fatia 830: o edital rende o recado datilografado que todo mundo parava pra ler
		Grana.adicionar(DiarioDoBoletim.gorjeta_diario()) # Fatia 843: o diario rende a assinatura que chegava antes da bronca
		Grana.adicionar(CorujaDoBoletim.gorjeta_coruja()) # Fatia 856: a coruja rende o olho que vigiava as notas no canto do boletim
		Grana.adicionar(ColinhaDoBoletim.gorjeta_colinha()) # Fatia 869: a colinha rende o socorro dobrado que salvava a media no fim do bimestre
		Grana.adicionar(TangerinaDoBoletim.gorjeta_tangerina()) # Fatia 882: a tangerina descascada no recreio doia mais do que a nota no boletim
		Grana.adicionar(PifanoDoBoletim.gorjeta_pifano()) # Fatia 895: o pifano tocava na porta da escola e fazia ate nota ruim virar festa
		Grana.adicionar(GaleaoDoBoletim.gorjeta_galeao()) # Fatia 908: o galeao de papel navegava a prova ate a ultima pagina
		Grana.adicionar(BrigadeiroDoBoletim.gorjeta_brigadeiro()) # Fatia 921: o galeao de papel navegava a prova ate a ultima pagina
		Grana.adicionar(BibliotecaDoBoletim.gorjeta_biblioteca()) # Fatia 934: a biblioteca rende a estante que guardava a prova recolhida de todo mundo
		Grana.adicionar(ApliqueDoBoletim.gorjeta_aplique()) # Fatia 947: o aplique rende o monograma costurado no boletim que a feira inteira reconheceu de longe
		Grana.adicionar(RolimaDoBoletim.gorjeta_rolima()) # Fatia 960: o rolima rende a ladeira que o boletim descia de graca so com o vento a favor
		Grana.adicionar(VargueiroDoBoletim.gorjeta_vargueiro()) # Fatia 973: o vargueiro rendia a trilha que o boletim conhecia de cor e nunca se perdia
		Grana.adicionar(SurraoDoBoletim.gorjeta_surrao()) # Fatia 999: o surrao guardava o couro do recado e cada chegada rendia prata
		Grana.adicionar(MoscaDoBoletim.gorjeta_mosca()) # Fatia 1012: a mosca era a fatia boa do churrasco que o escriturador guardava pro fim do expediente
		Grana.adicionar(LacreDoBoletim.gorjeta_lacre()) # Fatia 1025: o lacre vedava o envelope do recado e ninguem olhava o que o boletim levava e cada carta rendia prata
		Grana.adicionar(CapaDeCouroDoBoletim.gorjeta_capa_de_couro()) # Fatia 1038: a capa de couro protegendo o caderno do boletim da chuva da estrada e nenhuma pagina se perdia e cada entrega rendia prata
		Grana.adicionar(BicoDePenaDoBoletim.gorjeta_bico_de_pena()) # Fatia 1051: o bico de pena do boletim escrevia a letra fina que ninguem falsificava e o recado chegava sempre valendo e cada linha rendia prata
		Grana.adicionar(EstileteDoBoletim.gorjeta_estilete()) # Fatia 1064: o estilete do boletim afiava a ponta do giz e a anotacao da banca saia limpa sem borrao e ninguem pedia de novo e cada risco rendia prata
		Grana.adicionar(RubricaDoBoletim.gorjeta_rubrica()) # Fatia 1076: a rubrica do boletim fechava cada pagina escrita com o risco autorizado da banca e ninguem alterava linha nenhuma depois e cada pagina rendia prata
		Grana.adicionar(SmaltoDoBoletim.gorjeta_smalto()) # Fatia 1088: o pote de smalto do boletim coloria as placas de aviso da banca e o vermelho chamava o fregues de longe e cada placa pintada rendia prata
		Grana.adicionar(EstampaDoBoletim.gorjeta_estampa()) # Fatia 1101: a estampa carimbada no rodape do boletim era o selo de nota dez da banca e o caderno com estampa valia mais na feira e cada carimbo rendia prata
		Grana.adicionar(ClampinhoDoBoletim.gorjeta_clampinho()) # Fatia 1114: o clampinho de lata prendia as folhas soltas do boletim da banca e nenhum pedido se perdia mais no vento e cada folha presa rendia prata
		Grana.adicionar(ColunaDeLataDoBoletim.gorjeta_coluna_de_lata()) # Fatia 1147: a coluna de lata do boletim empilhava os avisos do mes no canto do balcao e quem chegava lia a fila de cima pra baixo sem perguntar nada e cada aviso lido rendia prata
		Grana.adicionar(TachaoDoBoletim.gorjeta_tachao()) # Fatia 1160: o tachao de doce do boletim borbulhava no fogao da banca e o cheiro de goiabada queimada anunciava freguesia de longe e cada colherada rendia prata
		Grana.adicionar(CabideDoBoletim.gorjeta_boletim()) # Fatia 1184: o cabide de gancho torto atraz da porta da banca do boletim guardava o sapato do domingo engraxado e quem chegava de pe sujo trocava de sapato ali mesmo e ficava comprando e cada troca rendia prata
		Grana.adicionar(PedraDeAmolarDoBoletim.gorjeta_boletim()) # Fatia 1210: a pedra de amolar molhada na bacia da banca do boletim afiava a faca do fregues enquanto ele olhava o preco da banca e a faca saindo cortante puxava a compra do dia e cada afiada rendia prata
		Grana.adicionar(GamelaoDoBoletim.gorjeta_boletim()) # Fatia 1223: o gamelao de madeira no canto da banca do boletim recebia a agua da chuva que escorria do telhado de zinco e a agua guardada servia pra molhar a verdura do dia e cada balde rendia prata
		Grana.adicionar(PebeteDoBoletim.gorjeta_boletim()) # Fatia 1197: o pebete quentinho na chapa da banca do boletim soltava o cheiro de pao com linguiça que puxava o fregues da fila do guiche e quem mordia o pebete esperando a vez ficava mais uma hora e cada pebete rendia prata
		Grana.adicionar(AbanoDoBoletim.gorjeta_abano()) # Fatia 986: o abano do boletim era o leque que espantava o calor e rendia prata a cada leitura do dia
	boletins_fechados += 1
	return premio
