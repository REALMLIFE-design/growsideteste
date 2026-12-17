extends Node3D
class_name ClienteVip

## A Casa da Dona Sol: fregues fixo do Smoke Way. Com reputacao 5 na
## rua, a porta abre: entrega ate 3 de brisa na porta, sem minigame,
## pagando caro e sem esquentar a esquina. Fregues de caderneta e
## compromisso: se a brisa acabar, a visita de hoje nao compensou.

const REPUTACAO_PARA_ABRIR := 5
const PRECO_POR_UNIDADE := 30
const MAX_POR_VISITA := 3
const CALOR_POR_ENTREGA := 1.0
const INTERVALO_DO_AVISO := 120.0

static var entregas := 0
static var reputacao_maxima_atingida := 0

var _player_perto := false
var _hud: CanvasLayer
var _prompt: Label
var _botao: Button
var _botao_contrato: Button

static func aberto() -> bool:
	return Clientela.reputacao >= REPUTACAO_PARA_ABRIR

func _ready() -> void:
	var porta := MeshInstance3D.new()
	var caixa := BoxMesh.new()
	caixa.size = Vector3(2.0, 2.5, 0.3)
	porta.mesh = caixa
	porta.position.y = 1.25
	add_child(porta)

	var area := Area3D.new()
	area.monitoring = true
	var forma := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(5.0, 2.5, 5.0)
	forma.shape = shape
	area.add_child(forma)
	area.body_entered.connect(_entrou)
	area.body_exited.connect(_saiu)
	add_child(area)

	var placa := Label3D.new()
	placa.text = "CASA DA DONA SOL"
	placa.font_size = 48
	placa.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	placa.position.y = 3.0
	add_child(placa)

	_montar_hud()

func _montar_hud() -> void:
	_hud = CanvasLayer.new()
	_hud.layer = 42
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
	_botao.text = "ENTREGAR NA PORTA"
	_botao.add_theme_font_size_override("font_size", 28)
	_botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao.offset_top = -110.0
	_botao.offset_bottom = -50.0
	_botao.visible = false
	_botao.pressed.connect(_entregar)
	_hud.add_child(_botao)
	_botao_contrato = Button.new()
	_botao_contrato.text = "ASSINAR CONTRATO (R$ %d)" % ContratoDaDona.PRECO_CONTRATO
	_botao_contrato.add_theme_font_size_override("font_size", 24)
	_botao_contrato.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao_contrato.offset_top = -46.0
	_botao_contrato.offset_bottom = -6.0
	_botao_contrato.visible = false
	_botao_contrato.pressed.connect(_assinar_contrato)
	_hud.add_child(_botao_contrato)

func _entrou(body: Node3D) -> void:
	if not body.is_in_group("Player"):
		return
	_player_perto = true
	_prompt.visible = true
	_botao.visible = true
	_botao_contrato.visible = not ContratoDaDona.assinado
	_atualizar_prompt()

func _saiu(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = false
		_prompt.visible = false
		_botao.visible = false
		_botao_contrato.visible = false

func _atualizar_prompt() -> void:
	if not aberto():
		_prompt.text = "Dona Sol: \"So negocio com quem a rua respeita.\" (reputacao %d/%d)" % [
			Clientela.reputacao, REPUTACAO_PARA_ABRIR]
		_botao.disabled = true
		return
	_botao.disabled = Grana.brisa <= 0
	if ContratoDaDona.assinado:
		_prompt.text = "Contrato assinado: Dona Sol paga R$ %d a unidade. Estoque: %d" % [ContratoDaDona.preco_unidade(), Grana.brisa]
	else:
		_prompt.text = "Dona Sol paga R$ %d a unidade. Contrato de exclusividade: R$ %d sobe pra R$ %d. Estoque: %d" % [
			PRECO_POR_UNIDADE, ContratoDaDona.PRECO_CONTRATO, ContratoDaDona.PRECO_POR_UNIDADE_CONTRATO, Grana.brisa]
	_botao_contrato.disabled = ContratoDaDona.assinado or Grana.grana < ContratoDaDona.PRECO_CONTRATO

func _assinar_contrato() -> void:
	if not _player_perto or not aberto() or ContratoDaDona.assinado:
		return
	if ContratoDaDona.assinar():
		_botao_contrato.visible = false
	_atualizar_prompt()

func _entregar() -> void:
	if not _player_perto or not aberto() or Grana.brisa <= 0:
		return
	# Fatia 130 (Sobremesa da Vo): com a sobremesa, a visita leva pacote maior.
	var quantidade := mini(Grana.brisa, SobremesaDaVo.max_por_visita())
	Grana.adicionar(quantidade * ContratoDaDona.preco_unidade())
	Grana.adicionar(BoloDonaSol.gorjeta_extra())
	Grana.adicionar(ChaleiraDaDonaSol.cha_servido()) # Fatia 248: o chá da chaleira entra na conta
	Grana.adicionar(CopaDaDona.brindinho()) # Fatia 262: a copa de cristal rende o brindinho
	Grana.adicionar(TarifaDaPortaria.gorjeta()) # Fatia 274: a portaria do prédio cobra a gorjeta
	Grana.adicionar(FloresDaDonaSol.caixinha()) # Fatia 292: as violetas da varanda rendem a caixinha das flores
	Grana.adicionar(BandeijaDaDona.gorjeta_prataria()) # Fatia 310: a bandeja de prata rende a gorjeta da prataria
	Grana.adicionar(MaquinaDeSuco.copo_suco()) # Fatia 322: a maquininha da copa rende o copo de suco
	Grana.adicionar(CafeteiraDaSala.generosidade()) # Fatia 338: a cafeteira da sala rende a generosidade da xícara
	Grana.adicionar(BolinhoDaDona.caixinha_quitute()) # Fatia 347: a bandeja de bolinhos rende a caixinha do quitute
	Grana.adicionar(GuardanapoDaDona.gorjeta_capricho()) # Fatia 379: o guardanapo de pano rende a gorjeta do capricho
	Grana.adicionar(GeleiaDaDona.caixinha_colheita()) # Fatia 392: o pote de geleia rende a caixinha da colheita
	Grana.adicionar(TapeteDaSala.caixinha_tear()) # Fatia 415: o tapete de tear rende a caixinha da sala arrumada
	Grana.adicionar(EspelhoDaSala.caixinha_espelho()) # Fatia 426: o espelho do bazar rende a caixinha da sala vistosa
	Grana.adicionar(ToalhinhaDaDona.caixinha_toalhinha()) # Fatia 443: a toalhinha bordada rende a caixinha da bandeja caprichada
	Grana.adicionar(FlorinteDaSala.caixinha_florinte()) # Fatia 475: o florinte da sala rende a caixinha do perfume da sala
	Grana.adicionar(PortaRetratoDaSala.gorjeta_porta_retrato()) # Fatia 504: o porta-retrato rende a bênção da moldura dourada
	Grana.adicionar(AlmofadaDaSala.gorjeta_almofada()) # Fatia 559: a almofada rende a caixinha do sofá convidativo
	Grana.adicionar(CortinaDaSala.gorjeta_cortina()) # Fatia 575: a cortina rende a caixinha da conversa na penumbra
	Grana.adicionar(LustreDoVip.gorjeta_lustre()) # Fatia 588: o lustre rende a caixinha do brilho de festa no teto
	Grana.adicionar(ToalhaDoVip.gorjeta_toalha()) # Fatia 601: a toalha rende o punho do fregues na mesa de veludo
	Grana.adicionar(CordaoDoVip.gorjeta_cordao()) # Fatia 614: o cordao rende o prestigio que pesa no pescoco
	Grana.adicionar(SanduicheDoVip.gorjeta_sanduiche()) # Fatia 627: o sanduiche rende o combo que chegava inteiro
	Grana.adicionar(RefriDoVip.gorjeta_refri()) # Fatia 640: o refri rende o copo que suava na mesa do VIP
	Grana.adicionar(GeloDoVip.gorjeta_gelo()) # Fatia 653: o gelo rende a taça que nunca esquentava
	Grana.adicionar(CanudoDoVip.gorjeta_canudo()) # Fatia 666: o canudo rende a jogada que dobrava a aposta
	Grana.adicionar(PratoDoVip.gorjeta_prato()) # Fatia 679: o prato rende o pedido que chegou adivinhado
	Grana.adicionar(SobremesaDoVip.gorjeta_sobremesa()) # Fatia 692: a sobremesa rende o brinde que ninguem esperava
	Grana.adicionar(PoltronaDoVip.gorjeta_poltrona()) # Fatia 705: a poltrona rende a noite que cabia inteira no camarote
	Grana.adicionar(CristaleiraDoVip.gorjeta_cristaleira()) # Fatia 718: a cristaleira rende os trofeus que brilhavam no camarote
	Grana.adicionar(AlcapaDoVip.gorjeta_alcapa()) # Fatia 731: a alcapa rende o casaco da Dona Sol que o camarote guardava
	Grana.adicionar(XicaraDoVip.gorjeta_xicara()) # Fatia 744: a xicara rende o cafe de porcelana servido sem pedir
	Grana.adicionar(SalgadinhoDoVip.gorjeta_salgadinho()) # Fatia 757: o salgadinho rende a travessa que chegava quente sem ninguem pedir
	Grana.adicionar(CoquetelDoVip.gorjeta_coquetel()) # Fatia 770: o coquetel rende o brinde que so o camarote oferecia
	Grana.adicionar(TorradinhaDoVip.gorjeta_torradinha()) # Fatia 783: a torradinha rende o aperitivo que arredondava a cortesia
	Grana.adicionar(SorvetinhoDoVip.gorjeta_sorvetinho()) # Fatia 796: o sorvetinho rende a frescura que agradava no calor
	Grana.adicionar(CoquinhoDoVip.gorjeta_coquinho()) # Fatia 810: o coquinho rende a sede que o sofá aplacava
	Grana.adicionar(GuaranaDoVip.gorjeta_guarana()) # Fatia 823: o guaraná rende o gole gelado que só o vip da cadeira boa recebia
	Grana.adicionar(AbanicoDoVip.gorjeta_abanico()) # Fatia 836: o abanico rende o vento que o vip fazia pra si mesmo
	Grana.adicionar(LitrinhaDoCadeirao.gorjeta_litrinha()) # Fatia 849: a litrinha rende o refresco que so o cadeirao tomava
	Grana.adicionar(CotoneteDoVip.gorjeta_cotonete()) # Fatia 862: o cotonete rende o acabamento que deixava o vip impecavel
	Grana.adicionar(MelanciaDoVip.gorjeta_melancia()) # Fatia 875: a melancia rende a fatia gelada que abria o sorriso do fregues vip
	Grana.adicionar(LunetaDoVip.gorjeta_luneta()) # Fatia 888: a luneta rende o aviso que garantia a fatia antes de qualquer outro
	Grana.adicionar(TorradeiraDoVip.gorjeta_torradeira()) # Fatia 901: a torradeira rende o pao quentinho que so vip prova na sala
	Grana.adicionar(GergelimDoVip.gorjeta_gergelim()) # Fatia 914: a torradeira rende o pao quentinho que so vip prova na sala
	Grana.adicionar(AndorDoVip.gorjeta_andor()) # Fatia 940: o andor rende o colchao de seda que atravessava a sala no ombro da criacao
	Grana.adicionar(CoxiaDoVip.gorjeta_coxia()) # Fatia 953: a coxia rendia o tapete estendido que levava o fregues vip ate a poltrona
	Grana.adicionar(DoceiraDoVip.gorjeta_doceira()) # Fatia 966: a doceira rendia a bandeja de lata que levava o doce ate a poltrona do vip
	Grana.adicionar(PalenqueDoVip.gorjeta_palenque()) # Fatia 979: o palenque amarrava o cavalo do vip na porta e ele ficava comprando ate o sol se pôr
	Grana.adicionar(GuampaDoVip.gorjeta_guampa()) # Fatia 992: a guampa anunciava o vip na porta do clube e cada toque rendia prata
	Grana.adicionar(SombreroDoVip.gorjeta_sombrero()) # Fatia 1005: o sombrero do vip tapava o sol da sacada e ele ficava na poltrona comprando ate o canto do galo
	Grana.adicionar(LacacaDoVip.gorjeta_lacaca()) # Fatia 1018: a lacaca de prata do vip cintilava na porta do clube e cada chegada rendia prata
	Grana.adicionar(FaiscaDoVip.gorjeta_faisca()) # Fatia 1031: o faisca do anel do vip refletia o lampiao do clube e o brilho chamava a clienta mais rica e cada chegada rendia prata
	Grana.adicionar(LuaDePrataDoVip.gorjeta_lua_de_prata()) # Fatia 1044: a lua de prata fincada na sacada do clube brilhava na noite da festa e o vip ficava ate o dia clarear e cada noite rendia prata
	Grana.adicionar(CadeiraDePausaDoVip.gorjeta_cadeira_de_pausa()) # Fatia 1057: a cadeira de pausa do clube era o encosto reservado onde o vip descansava entre uma jogada e outra e ninguem tomava o lugar e cada pausa rendia prata
	Grana.adicionar(CopoDePrataDoVip.gorjeta_copo_de_prata()) # Fatia 1069: o copo de prata do vip brilhava na mesa do clube e ninguem mais ousava sentar na cadeira vazia e cada rodada rendia prata
	Grana.adicionar(FumaceiroDoVip.gorjeta_fumaceiro()) # Fatia 1081: o fumaceiro do cachimo do vip subia em espiral pela sala do clube e o cheiro forte avisava quem mandava na mesa e cada baforada rendia prata
	Grana.adicionar(PaliteiroDoVip.gorjeta_paliteiro()) # Fatia 1094: o paliteiro de prata do vip girava no centro da mesa e cada palito tirado de la era licenca de quem paga a conta e cada palito rendia prata
	Grana.adicionar(CharuteiraDoVip.gorjeta_charuteira()) # Fatia 1107: a charuteira de couro do vip pendurava no bolso do colete e o caramelo apontado pra mesa dizia que ali se discutia negocio grande e cada reunião rendia prata
	Grana.adicionar(PortaCigarrosDoVip.gorjeta_porta_cigarros()) # Fatia 1120: a caixa porta cigarros de metal gravado sobre a mesa do vip oferecia o cigarro da casa ao fregues de respeito e o convite vinha antes do cafe e cada oferta rendia prata
	Grana.adicionar(CinzeiroDePrataDoVip.gorjeta_cinzeiro_de_prata()) # Fatia 1130: o cinzeiro de prata do vip brilhava no canto da mesa e a cinza batida no aro anunciava que a conversa tava longa e o negocio tava grande e cada espera rendia prata
	Grana.adicionar(FerroDeSalaDoVip.gorjeta_ferro_de_sala()) # Fatia 1140: o ferro de sala em brasa do vip passava devagar no tecido da calca e a marca reta dizia que o fregues tava pronto pra reuniao grande e cada passada rendia prata
	Grana.adicionar(IctericiaDoVip.gorjeta_ictericia()) # Fatia 1153: a ictericia do cagado do vip era a cor do ouro velho no olho do papagaio da sala e o bicho imitando a voz do dono avisava chegada de fregues fino e cada imitacao rendia prata
	Grana.adicionar(LencinhoDoVip.gorjeta_vip()) # Fatia 1177: o lencinho de renda dobrado no braco da poltrona do vip enxugava o copo fino antes do brinde e a visita que recebia o copo limpo brindava de novo e cada brinde rendia prata
	Grana.adicionar(LustrinhaDoVip.gorjeta_vip()) # Fatia 1190: a lustrinha de flanela guardada na gaveta da mesinha do vip limpava o brilho do porta retrato de prata antes da visita chegar e a moldura espelhando a luz da sala dizia que o dono cuidava e cada lustro rendia prata
	Grana.adicionar(TapecinhaDoVip.gorjeta_vip()) # Fatia 1203: a tapecinha tecida na maquina de caixa da casa da sogra pendurada na parede da sala do vip cobria o risquinho do reboco e a visita que sentava diante do tear enfeitado puxava assunto sobre tecido e cada tapecinha rendia prata
	Grana.adicionar(CipoDeArrastaoDoVip.gorjeta_vip()) # Fatia 1216: o cipo de arrastao trançado na moldura da janela da sala do vip segurava o vaso de samambaia do Alves e a visita chegando diante da janela enfeitada ja puxava assunto sobre planta e cada trança rendia prata
	Grana.adicionar(CacetinhoDoVip.gorjeta_cacetinho()) # Fatia 1166: o cacetinho quente da padaria da esquina chegava na sala do vip embrulhado em papel pardo e o cheiro de miga puxava a conversa comprida e cada fornada rendia prata
	Grana.adicionar(LapeleiraDoVip.gorjeta_lapeleira()) # Fatia 927: a lapeleira rendia a casaco que o vip deixava no encosto da poltrona
	Grana.brisa -= quantidade
	Calor.adicionar(CALOR_POR_ENTREGA)
	entregas += 1
	if Clientela.reputacao > reputacao_maxima_atingida:
		reputacao_maxima_atingida = Clientela.reputacao
	_prompt.text = "Dona Sol: \"Traz sempre, menino.\" +%s na carteira." % Grana.formatar()
	_atualizar_prompt()
