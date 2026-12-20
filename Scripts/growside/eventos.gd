extends Node
class_name Eventos

## Eventos da quebrada: a cidade respira sozinha. De 4 em 4 minutos
## sorteia um de tres acontecimentos que duram 1 minuto:
## - BLITZ: a policia aperta de vez (Calor sobe e vem reforco).
## - CHUVA: a agua lava a rua e o Calor esfria em dobro.
## - RUSH: horario de pico, venda na rua paga 50% a mais.
## Evento e vento: passa, nao entra no save.

const INTERVALO_EVENTOS := 240.0
const DURACAO_EVENTO := 60.0
const CALOR_BLITZ := 15.0
const BONUS_RUSH := 0.5

const NOMES := {
	"blitz": "BLITZ DA POLICIA! Guarda o que ta fazendo e some da esquina.",
	"chuva": "Chuva na quebrada. A agua ta lavando o Calor da rua.",
	"rush": "HORA DO RUSH! Todo mundo na rua querendo fechar negocio.",
}

static var evento_atual := ""
static var tempo_restante := 0.0

static func ativo(nome: String) -> bool:
	return evento_atual == nome and tempo_restante > 0.0

static func fator_esfriamento() -> float:
	return (2.0 if ativo("chuva") else 1.0) * VelaDoAltar.fator_esfriamento() * CalhaDoTelhado.fator_extra()

static func preco_com_rush(preco: int) -> int:
	# Fatia 119 (Grito da Praca): com o pregao, o rush paga 80% a mais.
	return int(preco * (1.0 + GritoDaPraca.bonus_rush())) if ativo("rush") else preco

var _proximo := INTERVALO_EVENTOS
var _aviso: Label
var _ultimo_segundo := -1

func _ready() -> void:
	var hud := CanvasLayer.new()
	hud.layer = 48
	add_child(hud)
	_aviso = Label.new()
	_aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_aviso.add_theme_font_size_override("font_size", 26)
	_aviso.set_anchors_preset(Control.PRESET_CENTER_TOP)
	_aviso.offset_top = 10.0
	_aviso.offset_bottom = 50.0
	_aviso.visible = false
	hud.add_child(_aviso)

func _process(delta: float) -> void:
	if evento_atual != "":
		tempo_restante -= delta
		if tempo_restante <= 0.0:
			_encerrar()
			return
	else:
		_proximo -= delta
		if _proximo <= 0.0:
			_proximo = INTERVALO_EVENTOS
			_sortear()
	_segundo_aviso()

func _segundo_aviso() -> void:
	if evento_atual == "":
		return
	var segundo := int(tempo_restante)
	if segundo == _ultimo_segundo:
		return
	_ultimo_segundo = segundo
	_aviso.text = "%s (%ds)" % [NOMES[evento_atual], segundo]

func _sortear() -> void:
	var chaves := NOMES.keys()
	evento_atual = chaves[randi() % chaves.size()]
	tempo_restante = DURACAO_EVENTO
	_ultimo_segundo = -1
	_aviso.visible = true
	if evento_atual == "blitz":
		Calor.adicionar(CALOR_BLITZ)
		Policial.novo(self)
		EscudoDaBlitz.amortecer() # Fatia 271: o escudo segura parte do sobe-calor da blitz

func _encerrar() -> void:
	evento_atual = ""
	tempo_restante = 0.0
	_ultimo_segundo = -1
	_aviso.visible = false
	Grana.adicionar(CafeDaGarrafa.gorjeta_evento()) # Fatia 331: no fim de cada evento o Levi vende o café da garrafa
	Grana.adicionar(FlamulaDoBaile.troco_foto()) # Fatia 344: a flâmula do baile rende o troco da foto no fim do evento
	Grana.adicionar(CoxinhaDoEvento.lanche_fim()) # Fatia 356: a caixa de coxinha rende o gorjeta do lanche da saída
	Grana.adicionar(ChocolateDoEvento.doce_saida()) # Fatia 363: a caixa de chocolates rende o troquinho do doce da saída
	Grana.adicionar(PipoqueiraDoEvento.saquinho_quente()) # Fatia 370: a pipoqueira da vó rende a gorjeta do saquinho quente
	Grana.adicionar(CobertorDoEvento.saida_quente()) # Fatia 384: o cobertor da saída rende a gorjeta do cantinho quente
	Grana.adicionar(CopinhoDoEvento.gorjeta_copinho()) # Fatia 465: o copinho do evento rende a gorjeta do refri da saída
	Grana.adicionar(CoximDoEvento.gorjeta_coxim()) # Fatia 490: o coxim do evento rende a gorjeta da cadeira macia
	Grana.adicionar(LuminariaDoEvento.gorjeta_luminaria()) # Fatia 560: a luminaria rende a gorjeta da despedida bem iluminada
	Grana.adicionar(BalaoDoEvento.gorjeta_balao()) # Fatia 576: o balao rende a alegria do convidado lembrancado
	Grana.adicionar(ConfeteDoEvento.gorjeta_confete()) # Fatia 589: o confete rende a chuva de papel no fim da festa
	Grana.adicionar(SerpentinaDoEvento.gorjeta_serpentina()) # Fatia 602: a serpentina rende a trilha colorida no chao
	Grana.adicionar(ConfeteDaFesta.gorjeta_confete()) # Fatia 615: o confete rende o brilho que cai do teto
	Grana.adicionar(SerpentadoEventos.gorjeta_serpentado()) # Fatia 628: o serpentado rende a surpresa que ninguem viu
	Grana.adicionar(FogosEventos.gorjeta_fogos()) # Fatia 641: os fogos rendem o estouro que a rua inteira aplaude
	Grana.adicionar(SomDoEventos.gorjeta_som()) # Fatia 654: o som rende o baile que a rua inteira ouviu
	Grana.adicionar(PalcoDoEventos.gorjeta_palco()) # Fatia 667: o palco rende o palco que subiu em uma tarde
	Grana.adicionar(BandeirinhaDoEventos.gorjeta_bandeirinha()) # Fatia 680: a bandeirinha rende a festa que se via de longe
	Grana.adicionar(FarolDoEventos.gorjeta_farol()) # Fatia 693: o farol rende a esquina que virou endereco da festa
	Grana.adicionar(TendaDoEventos.gorjeta_tenda()) # Fatia 706: a tenda rende a festa que nao parou quando o ceu virou
	Grana.adicionar(EcoDoEventos.gorjeta_eco()) # Fatia 719: o eco rende a musica que ainda morava nas paredes
	Grana.adicionar(HolofoteDoEventos.gorjeta_holofote()) # Fatia 732: o holofote rende a rua que vinha vendo o ceu riscado
	Grana.adicionar(MicrofoneDoEventos.gorjeta_microfone()) # Fatia 745: o microfone rende o anuncio que parava a rua
	Grana.adicionar(MastroDoEventos.gorjeta_mastro()) # Fatia 758: o mastro rende a bandeira da festa vista de longe
	Grana.adicionar(PalanqueDoEventos.gorjeta_palanque()) # Fatia 771: o palanque rende o palco que a festa inteira via
	Grana.adicionar(TochaDoEventos.gorjeta_tocha()) # Fatia 784: a tocha rende a entrada acesa que anunciava a festa
	Grana.adicionar(CotufaDoEventos.gorjeta_cotufa()) # Fatia 797: a cotufa rende a pipoca que o povo petiscava de mao em mao
	Grana.adicionar(PandeirinhoDoEventos.gorjeta_pandeirinho()) # Fatia 811: o pandeirinho rende o forro que o povo dancava colado
	Grana.adicionar(CavacoDoEventos.gorjeta_cavaco()) # Fatia 824: o cavaquinho rende o frete desafinado que ninguém reclamava
	Grana.adicionar(PescariaDoEventos.gorjeta_pescaria()) # Fatia 837: a pescaria rende o peixinho de papel que sempre dava prêmio
	Grana.adicionar(SiriguelaDoToldo.gorjeta_siriguela()) # Fatia 850: a siriguela rende o kilo gelado que o toldo vendia na festa
	Grana.adicionar(CoqueiroDoEventos.gorjeta_coqueiro()) # Fatia 863: o coqueiro rende a sombra que refrescava a festa inteira
	Grana.adicionar(PitaiaDoEventos.gorjeta_pitaia()) # Fatia 876: a pitaia rende a fruta exotica que deixava a mesa do evento comentada
	Grana.adicionar(FogueiraDoEventos.gorjeta_fogueira()) # Fatia 889: a fogueira rende o calor que reunia a rua inteira no evento
	Grana.adicionar(RolamentoDoEventos.gorjeta_rolamento()) # Fatia 902: o rolamento rende a carroca que chegava inteira ao evento
	Grana.adicionar(MoendaDoEventos.gorjeta_moenda()) # Fatia 915: o rolamento rende a carroca que chegava inteira ao evento
	Grana.adicionar(PalhicoDoEventos.gorjeta_palhico()) # Fatia 928: o palhico rende a risada que segurava o publico ate a ultima atracao
	Grana.adicionar(ChilliDoEventos.gorjeta_chilli()) # Fatia 941: o chilli rende a panela de ferro que ferveu a feira inteira numa tarde so
	Grana.adicionar(SanfonaDoEventos.gorjeta_sanfona()) # Fatia 954: a sanfona puxava o forro que fazia a feira inteira dançar até tarde
	Grana.adicionar(CoxoDoEventos.gorjeta_coxo()) # Fatia 967: o coxo de barro com caldo quentinho animava o eventos ate tarde
	Grana.adicionar(TropaDoEventos.gorjeta_tropa()) # Fatia 980: a tropa de burros carregava o palco do eventos de longe e nada ficava pra tras
	Grana.adicionar(TrinchetaDoEventos.gorjeta_trincheta()) # Fatia 993: a trincheta aparava o pano do palco e cada corte rendia prata
	Grana.adicionar(CarretaDoEventos.gorjeta_carreta()) # Fatia 1006: a carreta de madeira trazia o palco armado de longe e cada viagem rendia prata pra festa
	Grana.adicionar(RetretaDoEventos.gorjeta_retreta()) # Fatia 1019: a retreta tocava na frente do palco e a musica fazia a festa durar mais e cada tocada rendia prata
	Grana.adicionar(BastiaoDoEventos.gorjeta_bastiao()) # Fatia 1032: o bastiao de toras segurava o palco firmado no chao e nada balia com o vento da festa e cada noite rendia prata
	Grana.adicionar(FachoDoEventos.gorjeta_facho()) # Fatia 1045: o facho aceso na ponta do palco iluminava a festa ate o alto da noite e ninguem ia embora cedo e cada hora rendia prata
	Grana.adicionar(PalhetaDoEventos.gorjeta_palheta()) # Fatia 1058: a palheta do tropeiro marcava o compasso da danca no centro da festa e os pares seguiam o toque sem errar um passo e cada danca rendia prata
	Grana.adicionar(LampeaoDoEventos.gorjeta_lampeao()) # Fatia 1070: o lampeao pendurado no mastro da festa clareava a rua inteira e a brincadeira seguia ate tarde sem medo do escuro e cada noite rendia prata
	Grana.adicionar(ComeComeDoEventos.gorjeta_come_come()) # Fatia 1082: o come come enrolado no papel de seda era a bala da festa que a menina repartia com o par de danca e a roda crescia a cada doce e cada papelzinho rendia prata
	Grana.adicionar(BexigaDoEventos.gorjeta_bexiga()) # Fatia 1095: a bexiga colorida do eventos estourava no horario combinado e o susto virava risada geral e a festa dobrava de tamanho e cada estouro rendia prata
	Grana.adicionar(MatracaDoEventos.gorjeta_matraca()) # Fatia 1108: a matraca do eventos rodava na mao do animador e o ratata avisava o bairro que a festa comecou e a rua inteira virou pra ca e cada rodada rendia prata
	Grana.adicionar(ZabumbaDoEventos.gorjeta_zabumba()) # Fatia 1121: a zabumba do eventos marcava o passo da quadrilha no terreiro e o couro pesado chamava o par que tava longe e a danca nao parava mais e cada baque rendia prata
	Grana.adicionar(PandeiretaDoEventos.gorjeta_pandeireta()) # Fatia 1131: a pandeireta do eventos batia no compasso da roda e as platinelas tilintavam junto do couro e a danca puxava o par pro centro do terreiro e cada batida rendia prata
	Grana.adicionar(BerimbauzinhoDoEventos.gorjeta_berimbauzinho()) # Fatia 1141: o berimbauzinho do eventos puxava o toque no fio de arame e a cabaça batida na moeda chamava a roda pro terreiro e cada toque rendia prata
	Grana.adicionar(FunaDoEventos.gorjeta_funa()) # Fatia 1154: o funa do eventos puxava a danca de roda com o passo valsado no tapete do salao e o par rodando na ponta do pe arrastava a vizinhanca inteira e cada rodada rendia prata
	Grana.adicionar(FlorzinhaDoEventos.gorjeta_eventos()) # Fatia 1178: a florzinha de papel de seda presa na orelha da dama do salao dos eventos soltava cheiro doce a cada giro da danca e o par que rodava perto pedia uma pra levar e cada flor vendida rendia prata
	Grana.adicionar(PratinhoDoEventos.gorjeta_eventos()) # Fatia 1191: o pratinho de borda dourada empilhado na toalha do salao dos eventos recebia o biscoito da visita junto a porta e quem mordia o biscoito no prato fino se sentia em festa e ficava pro baile e cada pratinho rendia prata
	Grana.adicionar(BandeijinhaDoEventos.gorjeta_eventos()) # Fatia 1204: a bandeijinha de borda rendada girava no bufe do salao dos eventos e a visita servia o bolo na fatia enfeitada e ficava dançando ate o dia clarear e cada bandeijinha rendia prata
	Grana.adicionar(AcucarMascavoDoEventos.gorjeta_eventos()) # Fatia 1217: o acucar mascavo polvilhado na sobremesa do salao dos eventos dava o gosto de rapadura no doce da festa e a visita provando o doce pedia a receita e ficava ate o fim e cada polvilhada rendia prata
	Grana.adicionar(ChinelinhoDoEventos.gorjeta_chinelinho()) # Fatia 1167: o chinelinho de couro do aniversariante do eventos batia no assoalho no passo do samba e o sapateado arrancando risada da roda puxava rodada de bebida e cada sapateado rendia prata
