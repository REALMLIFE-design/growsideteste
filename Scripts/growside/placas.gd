extends Node3D
class_name PlacasDeBrisa

## As Placas de Brisa: cinco marcações que o antigo dono da brisa deixou
## pela cidade. Quem coleciona as cinco ganha o SELO SMOKE WAY — todo
## negocio paga 20% a mais pra sempre. Segredo e assim: quem corre a
## cidade por dentro encontra.

const POSICOES := [
	Vector3(-45, 0, -25),
	Vector3(48, 0, 20),
	Vector3(-20, 0, 55),
	Vector3(65, 0, -45),
	Vector3(-65, 0, 60),
]

const RECOMPENSA_PLACA := 50

const SELO_VENDA := 1.2

static var coletadas := {}

static func selo_ativo() -> bool:
	return coletadas.size() >= POSICOES.size()

static func quantidade() -> int:
	return coletadas.size()

var _marcadores := {}

func _ready() -> void:
	for indice in POSICOES.size():
		_criar_placa(indice)

func _criar_placa(indice: int) -> void:
	if coletadas.has(indice):
		return
	var placa := Node3D.new()
	placa.position = POSICOES[indice]
	add_child(placa)

	var marca := MeshInstance3D.new()
	var cilindro := CylinderMesh.new()
	cilindro.top_radius = 0.6
	cilindro.bottom_radius = 0.6
	cilindro.height = 0.1
	marca.mesh = cilindro
	marca.position.y = 0.05
	placa.add_child(marca)

	var totem := Label3D.new()
	totem.text = "}"
	totem.font_size = 220
	totem.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	totem.position.y = 2.2
	placa.add_child(totem)

	var area := Area3D.new()
	area.monitoring = true
	var forma := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(2.0, 2.5, 2.0)
	forma.shape = shape
	area.add_child(forma)
	placa.add_child(area)
	area.body_entered.connect(_coletar.bind(indice, placa))
	_marcadores[indice] = placa

func _coletar(indice: int, placa: Node3D, body: Node3D) -> void:
	if not body.is_in_group("Player") or coletadas.has(indice):
		return
	coletadas[indice] = true
	Grana.adicionar(RECOMPENSA_PLACA)
	Grana.adicionar(ChineloDaPlaca.pisada_chinelo()) # Fatia 463: o chinelo da placa rende a gorjeta da pisada firme
	Grana.adicionar(LataDeTinta.gorjeta_brilho()) # Fatia 488: a lata de tinta rende a gorjeta do brilho na placa
	Grana.adicionar(PincelDaRisca.gorjeta_pincel()) # Fatia 512: o pincel rende a gorjeta do recado legível de longe
	Grana.adicionar(LampadaDaPlaca.gorjeta_lampada()) # Fatia 555: a lampada rende a gorjeta do recado que da pra ler ate de busao
	Grana.adicionar(PregosDaPlaca.gorjeta_pregos()) # Fatia 571: os pregos rendem a gorjeta da placa que não entortou
	Grana.adicionar(LetreiroDaPlaca.gorjeta_letreiro()) # Fatia 584: o letreiro rende a leitura do nome bonito
	Grana.adicionar(PinturaDaPlaca.gorjeta_pintura()) # Fatia 597: a pintura rende o fregues que reconheceu a cor nova
	Grana.adicionar(VernizDaPlaca.gorjeta_verniz()) # Fatia 610: o verniz rende o brilho que faz o nome durar
	Grana.adicionar(PincelDaPlaca.gorjeta_pincel()) # Fatia 649: o pincel rende a cor que voltou ao letreiro
	Grana.adicionar(LetraDaPlaca.gorjeta_letra()) # Fatia 662: a letra rende o nome que ninguem esquece torto
	Grana.adicionar(CordaDaPlaca.gorjeta_corda_placa()) # Fatia 675: a corda rende o anuncio que balancava no vento
	Grana.adicionar(GanchoDaPlaca.gorjeta_gancho()) # Fatia 688: o gancho rende a placa que nunca caiu
	Grana.adicionar(ParafusoDaPlaca.gorjeta_parafuso()) # Fatia 701: o parafuso rende a placa firme direitinho no muro
	Grana.adicionar(TrenaDaPlaca.gorjeta_trena()) # Fatia 714: a trena rende a medida que acertou de primeira
	Grana.adicionar(EsquadroDaPlaca.gorjeta_esquadro()) # Fatia 727: o esquadro rende a letra que ficava de joelhos de tão reta
	Grana.adicionar(BrocaDaPlaca.gorjeta_broca()) # Fatia 740: a broca rende o furo que nao rachava o letreiro
	Grana.adicionar(BuchaDaPlaca.gorjeta_bucha()) # Fatia 753: a bucha rende a placa que ficava firme no lugar
	Grana.adicionar(RebiteDaPlaca.gorjeta_rebite()) # Fatia 766: o rebite rende a placa que aguentava vento e tempo
	Grana.adicionar(LixaDaPlaca.gorjeta_lixa()) # Fatia 779: a lixa rende a placa lisa que pediu verniz novo
	Grana.adicionar(EsmerilDaPlaca.gorjeta_esmeril()) # Fatia 792: o esmeril rende o brilho de espelho na placa
	Grana.adicionar(SulcoDaPlaca.gorjeta_sulco()) # Fatia 805: o sulco rende a letra gravada que o sol nao apagava
	Grana.adicionar(LampanaDaPlaca.gorjeta_lampana()) # Fatia 807: a lampana rende a placa iluminada de noite
	Grana.adicionar(FantasiaDaPlaca.gorjeta_fantasia()) # Fatia 819: a fantasia rende o crepom que a placa vestia na folia
	Grana.adicionar(EstencilDaPlaca.gorjeta_estencil()) # Fatia 832: o estêncil rende a letra que saía toda igualzinha
	Grana.adicionar(LetrinhaDaPlaca.gorjeta_letrinha()) # Fatia 845: a letrinha rende o capricho que ninguém dizia que foi pressa
	Grana.adicionar(GizDaPlaca.gorjeta_giz()) # Fatia 858: o giz rende o risco branco que atualizava o preço na placa
	Grana.adicionar(GelinhoDaPlaca.gorjeta_gelinho()) # Fatia 871: o gelinho rende a poca doce que escorria pela placa no sol de meio-dia
	Grana.adicionar(XerifeDaPlaca.gorjeta_xerife()) # Fatia 884: a estrelinha de lata de xerife que afastava o bandido da placa
	Grana.adicionar(GravetoDaPlaca.gorjeta_graveto()) # Fatia 897: o graveto que servia de cabo para a placa que o vento levava
	Grana.adicionar(PonteDaPlaca.gorjeta_ponte()) # Fatia 910: a ponte que segurava a placa firme quando a chuva chegava
	Grana.adicionar(BalizaDaPlaca.gorjeta_baliza()) # Fatia 923: a baliza que avisava o fregues de longe onde era a placa
	Grana.adicionar(FlechaDaPlaca.gorjeta_flecha()) # Fatia 936: a flecha que apontava a esquina pro fregues que chegava perdido
	Grana.adicionar(TonelicaDaPlaca.gorjeta_tonelica()) # Fatia 949: a tonelica rende o barril pequeno que servia a bebida fria na feira das placas
	Grana.adicionar(BoleadeirasDaPlaca.gorjeta_boleadeiras()) # Fatia 962: as boleadeiras rendem o giro que o gado do campo respeitava sem nunca errar a volta
	Grana.adicionar(CuiasDaPlaca.gorjeta_cuias()) # Fatia 975: as cuias rendiam o terere gelado que a placa servia ao fregues na porta da banca
	Grana.adicionar(BorregoDaPlaca.gorjeta_borrego()) # Fatia 988: o borrego da placa pastava na beira da banca e virava prata quando o fregues chegava cedo
	Grana.adicionar(EsporaoDaPlaca.gorjeta_esporao()) # Fatia 1001: o esporao da placa tocava no laço do peão e a cada toque rendia prata pra banca
	Grana.adicionar(BanderilhaDaPlaca.gorjeta_banderilha()) # Fatia 1014: a banderilha marcava o caminho da placa na poeira e cada curva rendia prata pra banca
	Grana.adicionar(PranchaDaPlaca.gorjeta_prancha()) # Fatia 1027: a prancha nova encobria a placa velha e o nome da banca ficava sempre visível e cada passada rendia prata
	Grana.adicionar(CerneDaPlaca.gorjeta_cerne()) # Fatia 1040: a madeira de cerne da placa nao apodrecia nunca e o nome da banca ficava gravado pra sempre e cada leitura rendia prata
	Grana.adicionar(LousaoDaPlaca.gorjeta_lousao()) # Fatia 1053: o lousao da placa engolia o sol e a letra preta ficava legivel na luz forte e cada passagem rendia prata
	Grana.adicionar(PregaoDaPlaca.gorjeta_pregao()) # Fatia 1065: o pregao de ferro forjado segurava a placa no muro mesmo quando o caminhao passava chacoalhando e nada caia e cada passagem rendia prata
	Grana.adicionar(LetraDeFormaDaPlaca.gorjeta_letra_de_forma()) # Fatia 1077: a letra de forma grande na placa da banca se leia de longe ate da autre lado da rua e ninguem passava reto sem ver o nome e cada leitura rendia prata
	Grana.adicionar(EsmalteDaPlaca.gorjeta_esmalte()) # Fatia 1090: o esmalte brilhante da placa devolvia o sol da tarde e a banca cintilava na esquina e o fregues achava que ali as coisas eram novas e cada brilho rendia prata
	Grana.adicionar(MarquiseDaPlaca.gorjeta_marquise()) # Fatia 1103: a marquise de lata sobre a placa da banca protegia o nome da chuva e o sol e o nome nao apagava nunca e cada dia de sol rendia prata
	Grana.adicionar(BeiralDaPlaca.gorjeta_beiral()) # Fatia 1116: o beiral de zinco esticado sobre a placa da banca desviava a enxurrada do telhado e o nome ficava enxuto na tempestade e cada chuva rendia prata
	Grana.adicionar(CumeeiraDaPlaca.gorjeta_cumeeira()) # Fatia 1126: a cumeeira de meia cana fechava o alto da placa da banca e a agua escorria pros dois lados sem rezar e o nome seco durava geraçao e cada chuva rendia prata
	Grana.adicionar(SarrafaoDaPlaca.gorjeta_sarrafao()) # Fatia 1136: o sarrafao de madeira corrido atras da placa da banca firmava o quadro inteiro na alvenaria e o vento de agosto balancava e nada caia e cada ventania rendia prata
	Grana.adicionar(MaracazinhoDaPlaca.gorjeta_maracazinho()) # Fatia 1149: o maracazinho trepado no arame da placa da banca abria a flor do mato e a fruta amarela pendurada na frente chamava olhar de rua e cada flor rendia prata
	Grana.adicionar(JiquinhoDaPlaca.gorjeta_placa()) # Fatia 1173: o jiquinho que corria na frent da placa da banca deixava rastro de po na tinta fresca e quem parava pra ver o bicho correr puxava conversa e puxava visita e cada corrida rendia prata
	Grana.adicionar(VarginhaDaPlaca.gorjeta_placa()) # Fatia 1186: a varginha de lata amarrada na ponta da placa da banca range quando o vento passa e o som anuncia a banca duas quadras antes e quem ouve o range ja vem sabendo o preco e cada vento rendia prata
	Grana.adicionar(AguadeiroDaPlaca.gorjeta_placa()) # Fatia 1199: o aguadeiro de barril na esquina da placa da banca oferecia o copo de agua fresca ao sol e quem parava pra beber olhava a placa e pedia o preco e cada copo rendia prata
	Grana.adicionar(BalaizinhaDaPlaca.gorjeta_placa()) # Fatia 1212: a balaizinha de hortela pendurada no canto da placa da banca era o brinde pra crianca que esperava o pai ler o preco e a crianca doce puxava o adulto de volta a banca e cada bala rendia prata
	Grana.adicionar(LampiaoDaPlaca.gorjeta_placa()) # Fatia 1225: o lampiao de querosene pendurado na placa da banca iluminava o nome escrito quando a noite caia e o fregues que voltava do trabalho ainda lia o preco andando e cada noite clara rendia prata
	Grana.adicionar(EscadinhaDaPlaca.gorjeta_escadinha()) # Fatia 1162: a escadinha de tres degraus da placa da banca dava o pulo na altura da letra e o pincel alcançava o topo sem tonta e cada letreiro rendia prata
	Grana.adicionar(MadeiraDaPlaca.gorjeta_madeira()) # Fatia 623: a madeira rende a placa que nao apodrece
	Grana.adicionar(PregoDaPlaca.gorjeta_prego()) # Fatia 636: o prego rende a placa que fica firme no muro
	placa.queue_free()
	_marcadores.erase(indice)
	var restam := POSICOES.size() - coletadas.size()
	if restam > 0:
		_toast("PLACA DE BRISA %d/%d encontrada. +%s.\nO antigo dono da brisa deixou mais uma por ai." % [
			coletadas.size(), POSICOES.size(), Grana.formatar()])
	else:
		_toast("SELO SMOKE WAY DESBLOQUEADO!\nCinco placas, um nome. Todo negocio agora paga 20%% a mais.")

func _toast(texto: String) -> void:
	var aviso := Label.new()
	aviso.text = texto
	aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	aviso.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	aviso.add_theme_font_size_override("font_size", 26)
	aviso.set_anchors_preset(Control.PRESET_CENTER_TOP)
	aviso.offset_top = 90.0
	aviso.offset_bottom = 190.0
	aviso.offset_left = -420.0
	aviso.offset_right = 420.0
	var hud := CanvasLayer.new()
	hud.layer = 60
	hud.add_child(aviso)
	get_tree().current_scene.add_child(hud)
	var timer := get_tree().create_timer(4.5)
	timer.timeout.connect(hud.queue_free)
