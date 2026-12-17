extends Node3D
class_name SedeDaFacao

## Sede Smoke Way: o QG da faccao. So abre depois de dominar a quadra
## (a Da Mare derruba). Compra caro, rende devagar: R$5 limpando por
## minuto, pra sempre — a fachada do negocio. Quem tem sede na quadra
## nao e vendedor, e instituicao.

const PRECO_SEDE := 1200
const RENDA_POR_MINUTO := 5
const SEGUNDOS_POR_RENDA := 60.0

static var comprada := false
static var rendas_coletadas := 0

var _player_perto := false
var _tick := 0.0
var _hud: CanvasLayer
var _prompt: Label
var _botao: Button
var _botao_andar: Button

func _ready() -> void:
	var fachada := MeshInstance3D.new()
	var caixa := BoxMesh.new()
	caixa.size = Vector3(6.0, 3.0, 4.0)
	fachada.mesh = caixa
	fachada.position.y = 1.5
	add_child(fachada)

	var area := Area3D.new()
	area.monitoring = true
	var forma := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(8.0, 3.0, 6.0)
	forma.shape = shape
	area.add_child(forma)
	area.body_entered.connect(_entrou)
	area.body_exited.connect(_saiu)
	add_child(area)

	var totem := Label3D.new()
	totem.text = "SEDE SMOKE WAY"
	totem.font_size = 56
	totem.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	totem.position.y = 3.6
	add_child(totem)

	_montar_hud()

func _montar_hud() -> void:
	_hud = CanvasLayer.new()
	_hud.layer = 45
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
	_botao.text = "COMPRAR A SEDE"
	_botao.add_theme_font_size_override("font_size", 28)
	_botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao.offset_top = -110.0
	_botao.offset_bottom = -50.0
	_botao.visible = false
	_botao.pressed.connect(_comprar)
	_hud.add_child(_botao)
	_botao_andar = Button.new()
	_botao_andar.text = "CONSTRUIR SEGUNDO ANDAR (R$ %d)" % SegundoAndar.PRECO_ANDAR
	_botao_andar.add_theme_font_size_override("font_size", 24)
	_botao_andar.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao_andar.offset_top = -46.0
	_botao_andar.offset_bottom = -6.0
	_botao_andar.visible = false
	_botao_andar.pressed.connect(_construir_andar)
	_hud.add_child(_botao_andar)

func _entrou(body: Node3D) -> void:
	if not body.is_in_group("Player"):
		return
	_player_perto = true
	_prompt.visible = true
	_botao.visible = true
	_botao_andar.visible = comprada and not SegundoAndar.construido
	_atualizar_prompt()

func _saiu(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = false
		_prompt.visible = false
		_botao.visible = false
		_botao_andar.visible = false

func _atualizar_prompt() -> void:
	if not DaMare.dominada:
		_prompt.text = "A Da Mare ainda tem patrimônio aqui. Domina a quadra primeiro."
		_botao.disabled = true
		return
	if comprada:
		var renda := RENDA_POR_MINUTO + SegundoAndar.renda_extra() + QuadroDoFundador.renda_extra()
		if SegundoAndar.construido:
			_prompt.text = "SEDE SMOKE WAY (2 andares)\nRenda: %s por minuto. A quadra e sua de papel assinado." % ("R$ %d" % renda)
			_botao.disabled = true
			return
		_prompt.text = "SEDE SMOKE WAY\nRenda: %s por minuto. Segundo andar: R$ %d sobe pra R$ %d." % [
			"R$ %d" % RENDA_POR_MINUTO, SegundoAndar.PRECO_ANDAR, renda]
		_botao.disabled = true
		_botao_andar.visible = true
		_botao_andar.disabled = Grana.grana < SegundoAndar.PRECO_ANDAR
		return
	_prompt.text = "A sede da faccao custa R$ %d. E rende %s limpos por minuto." % [
		PRECO_SEDE, "R$ %d" % RENDA_POR_MINUTO]
	_botao.disabled = Grana.grana < PRECO_SEDE

func _comprar() -> void:
	if not _player_perto or comprada or not DaMare.dominada:
		return
	if not Grana.gastar(PRECO_SEDE):
		return
	comprada = true
	_atualizar_prompt()

func _construir_andar() -> void:
	if not _player_perto or not comprada or SegundoAndar.construido:
		return
	SegundoAndar.construir()
	_botao_andar.visible = false
	_atualizar_prompt()

func _process(delta: float) -> void:
	if not comprada:
		return
	_tick += delta
	if _tick < SEGUNDOS_POR_RENDA:
		return
	_tick = 0.0
	Grana.adicionar(RENDA_POR_MINUTO + SegundoAndar.renda_extra())
	# Fatia 151: o quadro do fundador soma +R$3 limpos por minuto.
	Grana.adicionar(QuadroDoFundador.renda_extra())
	Grana.adicionar(SofaDaSede.cofinho_sofa()) # Fatia 459: o sofá da sede rende o cofinho do encosto
	Grana.adicionar(FiltroDeBarro.cofinho_filtro()) # Fatia 485: o filtro de barro rende o cofinho do copo bem servido
	Grana.adicionar(GuardanapoDaSede.gorjeta_guardanapo()) # Fatia 503: o guardanapo rende o mimo da mesa posta com capricho
	Grana.adicionar(PoteDeBiscoitoDaSede.gorjeta_biscoito()) # Fatia 519: o pote de biscoito rende a gorjeta do cafe com biscoito
	Grana.adicionar(BandejaDaSede.gorjeta_bandeja()) # Fatia 531: a bandeja rende a gorjeta do pedido completo
	Grana.adicionar(PortaCoposDaSede.gorjeta_porta_copos()) # Fatia 542: os porta-copos rendem a gorjeta do copo que nao marca a mesa
	Grana.adicionar(CoadorDaSede.gorjeta_coador()) # Fatia 568: o coador rende a gorjeta do cafe sem po na xicara
	Grana.adicionar(TorneiraDaSede.gorjeta_torneira()) # Fatia 581: a torneira rende o alivio da agua fresquinha
	Grana.adicionar(BebedouroDaSede.gorjeta_bebedouro()) # Fatia 594: o bebedouro rende a fila do copo gelado
	Grana.adicionar(CantilDaSede.gorjeta_cantil()) # Fatia 607: o cantil rende o gole que salva o servico parado
	Grana.adicionar(JarraDaSede.gorjeta_jarra()) # Fatia 620: a jarra rende a agua que nunca acaba
	Grana.adicionar(GeladeiraDaSede.gorjeta_geladeira()) # Fatia 633: a geladeira rende o copo que chega estalando
	Grana.adicionar(CopoDaSede.gorjeta_copo()) # Fatia 646: o copo rende o brinde que ia ate o fim
	Grana.adicionar(ToalhaDaSede.gorjeta_toalha()) # Fatia 659: a toalha rende o dia que virou festa
	Grana.adicionar(CardapioDaSede.gorjeta_cardapio()) # Fatia 672: o cardapio rende o prato que todo mundo sabia de cor
	Grana.adicionar(BalcaoDaSede.gorjeta_balcao_sede()) # Fatia 685: o balcao rende a conversa que rendia mais que a TV
	Grana.adicionar(GamelaDaSede.gorjeta_gamela()) # Fatia 698: a gamela rende a agua fresca da roda
	Grana.adicionar(MoringaDaSede.gorjeta_moringa()) # Fatia 711: a moringa rende a agua que o barro refrescava
	Grana.adicionar(GarrafaoDaSede.gorjeta_garrafao()) # Fatia 724: o garrafao rende a mesa que aguentava o calor da tarde
	Grana.adicionar(QuartinhaDaSede.gorjeta_quartinha()) # Fatia 737: a quartinha rende a agua no ponto pro fregues
	Grana.adicionar(MateiraDaSede.gorjeta_mateira()) # Fatia 750: a mateira rende o chimarrao que a roda passava
	Grana.adicionar(SuqueiraDaSede.gorjeta_suqueira()) # Fatia 763: a suqueira rende o gole que ninguem recusava
	Grana.adicionar(CervejeiraDaSede.gorjeta_cervejeira()) # Fatia 776: a cervejeira rende a loira gelada que fechava o dia
	Grana.adicionar(PipoquinhaDaSede.gorjeta_pipoquinha()) # Fatia 789: a pipoquinha rende a panela que estourava e segurava a roda
	Grana.adicionar(TrempeDaSede.gorjeta_trempe()) # Fatia 802: o trempe rende a panela grande firme no fogo
	Grana.adicionar(CangoteDaSede.gorjeta_cangote()) # Fatia 816: o cangote rende o pano molhado que esfriava a nuca
	Grana.adicionar(GeladinhoDaSede.gorjeta_geladinho()) # Fatia 829: o geladinho rende o gole congelado que matava a sede do meio-dia
	Grana.adicionar(CajuzinhoDaSede.gorjeta_cajuzinho()) # Fatia 842: o cajuzinho rende o doce que segurava a sede até a tarde
	Grana.adicionar(MangabaDaSede.gorjeta_mangaba()) # Fatia 855: a mangaba rende o pote amarelo que esperava quem chegasse com sede
	Grana.adicionar(GoiabaDaSede.gorjeta_goiaba()) # Fatia 868: a goiaba rende a fruta doce que refrescava a volta da praca
	Grana.adicionar(UrsinhoDaSede.gorjeta_ursinho()) # Fatia 881: o ursinho rende o abraço que segurava quem esperava sentado na sede
	Grana.adicionar(MonoculoDaSede.gorjeta_monoculo()) # Fatia 894: o monoculo rende a visão de longe que achava visita chegando
	Grana.adicionar(BirutaDaSede.gorjeta_biruta()) # Fatia 907: a biruta rende o vento que avisava que a sede tinha dono
	Grana.adicionar(FloreiraDaSede.gorjeta_floreira()) # Fatia 920: a biruta rende o vento que avisava que a sede tinha dono
	Grana.adicionar(GaveteiroDaSede.gorjeta_gaveteiro()) # Fatia 933: o gaveteiro rende a gaveta que guardava o troco perdido da sede
	Grana.adicionar(CamareiraDaSede.gorjeta_camareira()) # Fatia 946: a camareira rende o travesseiro que ficou em pe de guerra cada manha sem falhar
	Grana.adicionar(BilhaDaSede.gorjeta_bilha()) # Fatia 959: a bilha rende a agua fresca que a sede guardava como quem guarda segredo
	Grana.adicionar(CharruaDaSede.gorjeta_charrua()) # Fatia 972: o charrua rendia o couro que forrava a sede e guardava o equipamento da chuva
	Grana.adicionar(BatenteDaSede.gorjeta_batente()) # Fatia 998: o batente travava a porta da sede na chuva e cada tranco rendia prata
	Grana.adicionar(ChiripaDaSede.gorjeta_chiripa()) # Fatia 1011: a chiripa era o jeitinho do peao que improvisava conserto onde faltava ferramenta
	Grana.adicionar(CanecoDaSede.gorjeta_caneco()) # Fatia 1024: o caneco de cuia passava de mao em mao na sede e cada mate amargo rendia prata
	Grana.adicionar(AlpendreDaSede.gorjeta_alpendre()) # Fatia 1037: o alpendre da sede dava sombra na entrada e o fregues esperava o servico sem reclamar e cada espera rendia prata
	Grana.adicionar(VitrolaDaSede.gorjeta_vitrola()) # Fatia 1050: a vitrola da sede tocava a milonga do fim de tarde e o fregues ficava ouvindo ate o disco virar e cada milonga rendia prata
	Grana.adicionar(MesaDeJantarDaSede.gorjeta_mesa_de_jantar()) # Fatia 1063: a mesa de jantar da sede reunia a diretoria no fim do mes e a conta fechava em volta do prato e decisao tomada rendia prata
	Grana.adicionar(ToalhaBordadaDaSede.gorjeta_toalha_bordada()) # Fatia 1075: a toalha bordada com o nome da sede cobria a mesa de visitacao e o bordado da mae da diretoria dizia que ali se tratava bem quem chegava e cada visita rendia prata
	Grana.adicionar(SalinhaDaSede.gorjeta_salinha()) # Fatia 1087: a salinha dos fundos da sede virava consultorio de conselho e a coroa sentava no banco de madeira pra desabafar e saia mais leve e cada desabafo rendia prata
	Grana.adicionar(CampanhiaDaSede.gorjeta_campanhia()) # Fatia 1100: a campanhia de lata da sede badalava no horario do cafe e o toque conhecido juntava a coroa na copa sem convite nenhum e cada badalada rendia prata
	Grana.adicionar(EnceradeiraDaSede.gorjeta_enceradeira()) # Fatia 1113: a enceradeira da sede passava cera no piso da copa todo fim de tarde e o brilho no chao deixava a coroa satisfeita e cada encerada rendia prata
	Grana.adicionar(GoiabinheiraDaSede.gorjeta_goiabinheira()) # Fatia 1146: a goiabinheira da sede dava a fruta de vez pro caldo da cozinha e a goiabada esfriada na pedra acompanhava o queijo da visita e cada fornada rendia prata
	Grana.adicionar(VarandaoDaSede.gorjeta_varandao()) # Fatia 1159: o varandao da sede ganhava a cadeira de palhinha nova na frente e quem sentava vendo a rua contava caso e puxava visita e cada cadeira rendia prata
	Grana.adicionar(EscumadeiraDaSede.gorjeta_sede()) # Fatia 1172: a escumadeira da sede encostada no tanque da copa tirava a nata do cafe coado na hora e a visita que provava o cafe sem nata elogiava e ficava mais tempo gastando
	Grana.adicionar(AmortecedorDaSede.gorjeta_sede()) # Fatia 1183: o amortecedor velho reaproveitado como mola do banquinho da copa da sede segurava o peso do fregues sem ranger e quem sentava confortavel pedia outro cafe e cada sentada rendia prata
	Grana.adicionar(MartelinhoDaSede.gorjeta_sede()) # Fatia 1209: o martelinho de cabo curto pendurado na parede da oficina da sede ajeitava o prego torto da portinha antes do fregues chegar e a porta fechando direito puxava outra visita e cada martelada rendia prata
	Grana.adicionar(BicadeiraDaSede.gorjeta_sede()) # Fatia 1222: a bicadeira de mao na bancada da oficina da sede ajeitava o guidao da bicicleta do fregues enquanto ele tomava o cafe na mesa e a bicicleta alinhada saindo da oficina puxava outro conserto e cada bicada rendia prata
	Grana.adicionar(CumbuquinhaDaSede.gorjeta_sede()) # Fatia 1196: a cumbuquinha de barro doçureiro da copa da sede servia o doce de colher na medida certa e quem tomava o doce na cumbuquinha ficava no balcao pedindo mais e cada cumbuquinha rendia prata
	Grana.adicionar(BotinaDaSede.gorjeta_botina()) # Fatia 985: a botina da sede era couro macio que aguentava o dia inteiro de servico e valia prata na feira
	rendas_coletadas += 1
	if _player_perto:
		_atualizar_prompt()
