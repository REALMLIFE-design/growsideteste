extends Node3D
class_name MesinhaDaSorte

## Mesinha da Sorte: a aposta da quadra. Cai na mesa, dobra ou nada —
## 48% de chance, a casa leva sempre um pedaco. Aposta R$50 e o Calor
## sobe um tiquinho: dinheiro girando chama olho. Sorte nao e estrategia,
## mas a quadra inteira gira grana assim.

const APOSTA := 50
const CHANCE_GANHAR := 0.48
const CALOR_POR_APOSTA := 2.0

static var apostas := 0
static var ganhos := 0

var _player_perto := false
var _hud: CanvasLayer
var _prompt: Label
var _botao: Button

func _ready() -> void:
	var mesa := MeshInstance3D.new()
	var caixa := BoxMesh.new()
	caixa.size = Vector3(1.4, 0.8, 1.4)
	mesa.mesh = caixa
	mesa.position.y = 0.4
	add_child(mesa)

	var area := Area3D.new()
	area.monitoring = true
	var forma := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(4.0, 2.0, 4.0)
	forma.shape = shape
	area.add_child(forma)
	area.body_entered.connect(_entrou)
	area.body_exited.connect(_saiu)
	add_child(area)

	var totem := Label3D.new()
	totem.text = "DOBRA OU NADA"
	totem.font_size = 40
	totem.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	totem.position.y = 1.8
	add_child(totem)

	_montar_hud()

func _montar_hud() -> void:
	_hud = CanvasLayer.new()
	_hud.layer = 41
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
	_botao.text = "APOSTAR R$ %d" % APOSTA
	_botao.add_theme_font_size_override("font_size", 28)
	_botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao.offset_top = -110.0
	_botao.offset_bottom = -50.0
	_botao.visible = false
	_botao.pressed.connect(_apostar)
	_hud.add_child(_botao)

func _entrou(body: Node3D) -> void:
	if not body.is_in_group("Player"):
		return
	_player_perto = true
	_prompt.visible = true
	_botao.visible = true
	_atualizar_prompt()

func _saiu(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = false
		_prompt.visible = false
		_botao.visible = false

func _atualizar_prompt() -> void:
	_prompt.text = "Dobra ou nada: R$ %d entra, %s sai. A casa leva o resto." % [
		APOSTA, "R$ %d" % (APOSTA * 2)]
	_botao.disabled = Grana.grana < APOSTA

func _apostar() -> void:
	if not _player_perto or not Grana.gastar(APOSTA):
		return
	apostas += 1
	Calor.adicionar(CALOR_POR_APOSTA)
	# Fatia 109 (Cordao de Ouro): ostentando o cordao, o premio paga 2,5x.
	# Fatia 131 (Dado do Vinte): com o dado, o dobra ou nada cai cara mais vezes.
	if randf() < DadoDoVinte.chance_ganhar():
		ganhos += 1
		Grana.adicionar(int(APOSTA * CordaoDeOuro.multiplicador()))
		Grana.adicionar(FichaDoPalpite.premio_extra()) # Fatia 203: a ficha do palpite engorda o ganho
		_prompt.text = "Deu cara! +%s na carteira." % ("R$ %d" % APOSTA)
	elif AmuletoDaMadrinha.segunda_chance() and randf() < AmuletoDaMadrinha.CHANCE_EXTRA:
		ganhos += 1
		Grana.adicionar(int(APOSTA * CordaoDeOuro.multiplicador()))
		Grana.adicionar(FichaDaSegunda.segunda_paga()) # Fatia 247: a ficha da segunda moeda engorda a virada
		_prompt.text = "Coroa virou cara na segunda moeda. O amuleto da madrinha paga +R$ %d." % (APOSTA * 2)
	else:
		Grana.adicionar(CacapaDaMesinha.consolo_extra())
		Grana.adicionar(MoedaDoReves.consolo_reves()) # Fatia 462: a moeda do revés rende o consolo do reverso gasto
		Grana.adicionar(TrevoDeQuatroFolhas.consolo_trevo()) # Fatia 487: o trevo de quatro folhas rende o consolo do azar bem agasalhado
		Grana.adicionar(PataDaSorte.gorjeta_pata()) # Fatia 511: a pata da sorte rende o consolo do azar que quase virou
		Grana.adicionar(TrevoDaSorte.gorjeta_trevo()) # Fatia 558: o trevo rende o azar que ele afasta na hora do numero sair
		Grana.adicionar(FerraduraDaSorte.gorjeta_ferradura()) # Fatia 574: a ferradura rende o consolo do azar que não entrou
		Grana.adicionar(MoedaDaSorte.gorjeta_moeda()) # Fatia 587: a moeda rende o consolo do azar que desistiu na porta
		Grana.adicionar(DadoDaSorte.gorjeta_dado()) # Fatia 600: o dado rende a aposta da quina do numero
		Grana.adicionar(AmuletoDoSorte.gorjeta_amuleto()) # Fatia 613: o amuleto rende a protecao que fica na carteira
		Grana.adicionar(ChaveiroDaSorte.gorjeta_chaveiro()) # Fatia 626: o chaveiro rende a chave que nunca perde
		Grana.adicionar(PatuDaSorte.gorjeta_patu()) # Fatia 639: o patua rende o acerto que ninguem explica como
		Grana.adicionar(FichaDaSorte.gorjeta_ficha()) # Fatia 652: a ficha rende o numero que o bingo guardou de lado
		Grana.adicionar(CoelhoDaSorte.gorjeta_coelho()) # Fatia 665: o coelho rende a saida que ninguem viu acontecer
		Grana.adicionar(FumacaDaSorte.gorjeta_fumaca()) # Fatia 678: a fumaca rende a saida que sumiu com o prejuizo
		Grana.adicionar(CartaDaSorte.gorjeta_carta()) # Fatia 691: a carta rende a ultima mao que virou o jogo
		Grana.adicionar(EstrelaDaSorte.gorjeta_estrela()) # Fatia 704: a estrela rende o brilho que chegava na hora de apostar
		Grana.adicionar(CravoDaSorte.gorjeta_cravo()) # Fatia 717: o cravo rende o peito enfeitado na hora da aposta
		Grana.adicionar(FigaDaSorte.gorjeta_figa()) # Fatia 730: a figa rende o corpo fechado contra o azar do dado
		Grana.adicionar(MedalhinhaDaSorte.gorjeta_medalhinha()) # Fatia 743: a medalhinha rende o beijo do craque antes da aposta
		Grana.adicionar(FavaDaSorte.gorjeta_fava()) # Fatia 756: a fava rende quem achou o premio dentro do bolo
		Grana.adicionar(EspigaDaSorte.gorjeta_espiga()) # Fatia 769: a espiga rende a colheita que nunca falhava
		Grana.adicionar(PimentinhaDaSorte.gorjeta_pimentinha()) # Fatia 782: a pimentinha rende o mau olhado que nao entrou
		Grana.adicionar(FerradurinhaDaSorte.gorjeta_ferradurinha()) # Fatia 795: a ferradurinha rende a freguesia que a porta puxava
		Grana.adicionar(FiguinhaDaSorte.gorjeta_figuinha()) # Fatia 809: a figuinha rende a sorte virada do avesso
		Grana.adicionar(CosteletaDaSorte.gorjeta_costeleta()) # Fatia 822: a costeleta rende o pedaço reservado que ninguém mais levou
		Grana.adicionar(TrevozinhoDaSorte.gorjeta_trevozinho()) # Fatia 835: o trevozinho rende a sorte que ficava estacionada no painel
		Grana.adicionar(DominhoDaFifa.gorjeta_dominho()) # Fatia 848: o dominho rende a jogada que ninguem via chegar
		Grana.adicionar(DeboasDaSorte.gorjeta_deboas()) # Fatia 861: o deboas rende a paciencia que sorria esperando a sorte chegar
		Grana.adicionar(CarambolaDaSorte.gorjeta_carambola()) # Fatia 874: a carambola rende o risco que virava ponto extra no caderno da sorte
		Grana.adicionar(CandeiaDaSorte.gorjeta_candeia()) # Fatia 887: a candeia rende a luz que alumbrava a mesa do jogo da sorte
		Grana.adicionar(BreuDaSorte.gorjeta_breu()) # Fatia 900: o breu rende a escuridao que escondia a carta na manga do bisavo
		Grana.adicionar(GuaiacaDaSorte.gorjeta_guaiaca()) # Fatia 913: a guaiaca rende a bolsa de couro que o bisavo apertava antes da carta
		Grana.adicionar(PencaDaSorte.gorjeta_penca()) # Fatia 939: a penca rende o molho de chaves que abria a gaveta da sorte
		Grana.adicionar(BenzedeiraDaSorte.gorjeta_benzedeira()) # Fatia 952: a benzedeira abençoava a aposta e a sorte nunca faltava
		Grana.adicionar(BerranteDaSorte.gorjeta_berrante()) # Fatia 965: o berrante rende o toque que chamava a sorte de longe e ela vinha correndo
		Grana.adicionar(PoleiroDaSorte.gorjeta_poleiro()) # Fatia 978: o poleiro dava pouso pro passaro da sorte e ele nunca mais voou pra outra banca
		Grana.adicionar(CuspideiraDaSorte.gorjeta_cuspideira()) # Fatia 991: a cuspideira da sorte recebia a moeda da fazenda de longe e cada tiro certo rendia prata
		Grana.adicionar(TrucoDaSorte.gorjeta_truco()) # Fatia 1004: o truco cantado na mesa da banca valia envido e a cada truco aceito rendia prata
		Grana.adicionar(JaezDaSorte.gorjeta_jaez()) # Fatia 1017: o jaez enfeitado na montaria da banca chamava olhar e cada aposta rendia prata
		Grana.adicionar(ChinelaDaSorte.gorjeta_chinela()) # Fatia 1030: a chinela velha da banca era o sapato da sorte que o bisavo usava pra puxar a carta boa e cada rodada rendia prata
		Grana.adicionar(MoedaDouradaDaSorte.gorjeta_moeda_dourada()) # Fatia 1043: a moeda dourada da banca era a moeda do primeiro truco ganho pelo bisavo e ela nunca saia da mesa e cada rodada rendia prata
		Grana.adicionar(PataDeCoelhoDaSorte.gorjeta_pata_de_coelho()) # Fatia 1056: a pata de coelho pendurada na guaiaca do bisavo secava ao sol da festa e a sorte nunca virava as costas e cada carta rendia prata
		Grana.adicionar(DomingoDaSorte.gorjeta_domingo()) # Fatia 1068: o domingo da sorte era o dia em que a banca abria a mesa de graca e quem perdia na semana voltava a ganhar e cada domingo rendia prata
		Grana.adicionar(SezinhoDaSorte.gorjeta_sezinho()) # Fatia 1080: o sezinho guardado no bolso do colete era o bilhete premiado que o bisavo nunca resgatou e ele lembrava que a sorte guardada rende mais e cada lembranca rendia prata
		Grana.adicionar(CartomanteDaSorte.gorjeta_cartomante()) # Fatia 1093: a cartomante da banca abria o baralho cortado em tres pilhas e lia no meio qual fregues ia voltar com a grana do dia e cada leitura rendia prata
		Grana.adicionar(CometaDaSorte.gorjeta_cometa()) # Fatia 1106: o cometa de papelao dourado girava pendurado no teto da banca e quando parava apontando o fregues ele pagava em dobro sem reclamar e cada giro rendia prata
		Grana.adicionar(SeteDeOurosDaSorte.gorjeta_sete_de_ouros()) # Fatia 1119: a carta do sete de ouros pregada na parede da banca era o sinal de aposta boa e quem via a carta apostava sem medo e cada aposta rendia prata
		Grana.adicionar(DamaDeOurosDaSorte.gorjeta_dama_de_ouros()) # Fatia 1129: a carta da dama de ouros virada sobre a mesa da banca dizia que a mao da casa tava boa e quem sentava do lado dela apostava dobrado e cada mesa rendia prata
		Grana.adicionar(CuiaDeSorte.gorjeta_cuia_de_sorte()) # Fatia 1139: a cuia de couro tremeuda da banca do sorte guardava os dados e quem bebia na cuia do dono apostava com fe e cada rodada rendia prata
		Grana.adicionar(BatedorDaSorte.gorjeta_batedor()) # Fatia 1152: o batedor de coco da banca do sorte ralava a massa na cuia de madeira e o doce enformado esfriava na janela e quem provava voltava apostar e cada fornada rendia prata
		Grana.adicionar(PalminhaDaSorte.gorjeta_sorte()) # Fatia 1176: a palminha de aca que abria a mao no bolso do apostador da banca do sorte dizia que o dia tava bom e quem ganhava a primeira ia embora contando caso e cada mao aberta rendia prata
		Grana.adicionar(DezeninhaDaSorte.gorjeta_sorte()) # Fatia 1189: a dezeninha marcada a lapis no canto do cartao da banca do sorte era o bico que o apostador pediu de favor e quem acertava a dezena do fim dobrava a aposta e voltava no outro dia e cada bico rendia prata
		Grana.adicionar(MilharDouradaDaSorte.gorjeta_sorte()) # Fatia 1202: a milhar dourada pintada com tinta de ovo no cartao grande da banca do sorte era a aposta dos sonhos que pagava o triplo e quem marcava a milhar dourada voltava com a carteira cheia e cada milhar rendia prata
		Grana.adicionar(LanternaDeMaoDaSorte.gorjeta_sorte()) # Fatia 1215: a lanterna de mao da banca do sorte iluminava o cartela na fila da noite e quem conferia o resultado a luz da lanterna ja saia marcando a aposta da proxima e cada conferencia rendia prata
		Grana.adicionar(PalitoDeFrenteDaSorte.gorjeta_palito_de_frente()) # Fatia 1165: o palito de frente do canto da boca do adivinho da banca do sorte mostrava confianca e a rodada de bebida na casa dele nunca vazava e cada palitada rendia prata
		Grana.adicionar(FivelaDaSorte.gorjeta_fivela()) # Fatia 926: a fivela que segurava a guaiaca do bisavo enquanto ele apostava
		_prompt.text = "Deu coroa. A casa agradece os R$ %d." % APOSTA
	_atualizar_prompt()
