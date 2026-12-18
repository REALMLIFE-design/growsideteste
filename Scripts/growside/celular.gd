extends CanvasLayer
class_name CelularDoNino

## O Celular do Nino D Scott. Um smartphone de verdade dentro do jogo:
## Inicio (resumo da vida), Banco (lava grana suja sem sair de onde ta),
## Contatos (a ficha da gangue, do Comendador e da Da Mare) e Mídia
## (controla a Radio da Brisa sem mexer no HUD). Tudo UI leve, zero asset.

const TAXA_LAVAGEM_CELULAR := 0.70
const TAXA_LAVAGEM_COMENDADOR := 0.85
const NIVEL_BICOS_PARA_COMENDADOR := 1

const CONTATOS := [
	"Pilao: a mao pesada da equipe. Contrata na base do respeito.",
	"Vidraceira: acelera a venda do Ponto e espanta o olho alheio.",
	"Seu Dino: cuida do quintal e espia o movimento por nos.",
	"Comendador Baiao: recado dele chega quando o respeito cresce.",
	"Da Mare: cobra tributo de longe. Nao enrola com eles de grana alta.",
]

var _aberto := false
var _botao: Button
var _painel: Control
var _titulo: Label
var _corpo: Label
var _acoes: VBoxContainer
var _aba := 0

func _ready() -> void:
	layer = 60
	_montar()

func _montar() -> void:
	_botao = Button.new()
	_botao.text = "celular"
	_botao.position = Vector2(24, -92)
	_botao.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	_botao.pressed.connect(_alternar)
	add_child(_botao)

	_painel = PanelContainer.new()
	_painel.set_anchors_preset(Control.PRESET_FULL_RECT)
	_painel.offset_left = 60.0
	_painel.offset_top = 80.0
	_painel.offset_right = -60.0
	_painel.offset_bottom = -120.0
	_painel.visible = false
	add_child(_painel)

	var caixa := VBoxContainer.new()
	_painel.add_child(caixa)

	_titulo = Label.new()
	_titulo.text = "CELULAR"
	caixa.add_child(_titulo)

	var abas := HBoxContainer.new()
	caixa.add_child(abas)
	for nome in ["Inicio", "Banco", "Casa", "Loja", "Contatos", "Midia", "Ajustes", "Chefao"]:
		var b := Button.new()
		b.text = nome
		b.pressed.connect(_ir_para.bind(nome))
		abas.add_child(b)

	_corpo = Label.new()
	_corpo.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_corpo.size_flags_vertical = Control.SIZE_EXPAND_FILL
	caixa.add_child(_corpo)

	_acoes = VBoxContainer.new()
	caixa.add_child(_acoes)

	var fechar := Button.new()
	fechar.text = "guardar celular"
	fechar.pressed.connect(_fechar)
	caixa.add_child(fechar)

func _alternar() -> void:
	if _aberto:
		_fechar()
	else:
		_aberto = true
		_painel.visible = true
		_atualizar()

func _fechar() -> void:
	_aberto = false
	_painel.visible = false

func _ir_para(aba: String) -> void:
	match aba:
		"Inicio": _aba = 0
		"Banco": _aba = 1
		"Casa": _aba = 2
		"Loja": _aba = 3
		"Contatos": _aba = 4
		"Midia": _aba = 5
		"Ajustes": _aba = 6
		"Chefao": _aba = 7
	_atualizar()

func _atualizar() -> void:
	for filho in _acoes.get_children():
		filho.queue_free()
	match _aba:
		0: _tela_inicio()
		1: _tela_banco()
		2: _tela_casa()
		3: _tela_loja()
		4: _tela_contatos()
		5: _tela_midia()
		6: _tela_ajustes()
		7: _tela_chefao()

func _tela_loja() -> void:
	_titulo.text = "MERCADO DA BRISA"
	var estado_colete := "ATIVO" if MercadoDaBrisa.colete_ativo() else "sem colete"
	_corpo.text = "Entrega na hora, no set. Colete: %s" % estado_colete
	var kit := Button.new()
	kit.text = "KIT MEDICO (R$ %d) — +50 de vida" % MercadoDaBrisa.PRECO_KIT_MEDICO
	kit.pressed.connect(func() -> void:
		MercadoDaBrisa.usar_kit_medico()
		_atualizar())
	_acoes.add_child(kit)
	var colete := Button.new()
	colete.text = "COLETE DO SET (R$ %d) — 2 min de couraca" % MercadoDaBrisa.PRECO_COLETE
	colete.pressed.connect(func() -> void:
		MercadoDaBrisa.usar_colete()
		_atualizar())
	_acoes.add_child(colete)
	var brisa := Button.new()
	brisa.text = "BRISA DA CASA (R$ %d) — Calor -10" % MercadoDaBrisa.PRECO_BRISA_DA_CASA
	brisa.pressed.connect(func() -> void:
		MercadoDaBrisa.usar_brisa_da_casa()
		_atualizar())
	_acoes.add_child(brisa)
	var semente := Button.new()
	semente.text = "SEMENTE DA FEIRA (R$ %d) — +1 semente" % MercadoDaBrisa.PRECO_SEMENTE
	semente.pressed.connect(func() -> void:
		MercadoDaBrisa.comprar_semente()
		_atualizar())
	_acoes.add_child(semente)
	var mochila := Button.new()
	mochila.text = "MOCHILA TERMICA (R$ %d) — vende em dobro" % MochilaTermica.PRECO_MOCHILA
	mochila.disabled = MochilaTermica.comprada or Grana.grana < MochilaTermica.PRECO_MOCHILA
	mochila.pressed.connect(func() -> void:
		MochilaTermica.comprar()
		_atualizar())
	_acoes.add_child(mochila)
	var cadeado := Button.new()
	cadeado.text = "CADEADO DA MOCHILA (R$ %d) — salva ate %d brisa na conducao" % [CadeadoDaMochila.PRECO_CADEADO, CadeadoDaMochila.PROTECAO]
	cadeado.disabled = CadeadoDaMochila.instalado or Grana.grana < CadeadoDaMochila.PRECO_CADEADO
	cadeado.pressed.connect(func() -> void:
		CadeadoDaMochila.instalar()
		_atualizar())
	_acoes.add_child(cadeado)
	var rota := Button.new()
	rota.text = "ROTA DA MOTO (R$ %d) — frete espera %d%% menos" % [RotaDaMoto.PRECO_ROTA, int((1.0 - RotaDaMoto.FATOR_COOLDOWN) * 100.0)]
	rota.disabled = RotaDaMoto.comprada or Grana.grana < RotaDaMoto.PRECO_ROTA
	rota.pressed.connect(func() -> void:
		RotaDaMoto.comprar()
		_atualizar())
	_acoes.add_child(rota)
	var adubo := Button.new()
	adubo.text = "ADUBO DO PEIXEIRO (R$ %d) — +1 brisa por colheita" % AduboDoPeixeiro.PRECO_ADUBO
	adubo.disabled = AduboDoPeixeiro.ativo or Grana.grana < AduboDoPeixeiro.PRECO_ADUBO
	adubo.pressed.connect(func() -> void:
		AduboDoPeixeiro.comprar()
		_atualizar())
	_acoes.add_child(adubo)
	var camera := Button.new()
	camera.text = "CAMERA DO QUINTAL (R$ %d) — vizinho deda 50%% menos" % CameraDoQuintal.PRECO_CAMERA
	camera.disabled = CameraDoQuintal.instalada or Grana.grana < CameraDoQuintal.PRECO_CAMERA
	camera.pressed.connect(func() -> void:
		CameraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(camera)
	var marmita := Button.new()
	marmita.text = "MARMITA DA VO (R$ %d) — +%d vida/s por 3 min" % [MarmitaDaVo.PRECO_MARMITA, int(MarmitaDaVo.REGEN_EXTRA)]
	marmita.disabled = MarmitaDaVo.ativa() or Grana.grana < MarmitaDaVo.PRECO_MARMITA
	marmita.pressed.connect(func() -> void:
		MarmitaDaVo.comer()
		_atualizar())
	_acoes.add_child(marmita)
	var guilda := Button.new()
	guilda.text = "GUILDA DOS MOTOS (R$ %d) — frete no prazo paga +40%%" % GuildaDosMotos.CUSTO_CUPULA
	guilda.disabled = GuildaDosMotos.filiada or Grana.grana < GuildaDosMotos.CUSTO_CUPULA
	guilda.pressed.connect(func() -> void:
		GuildaDosMotos.entrar()
		_atualizar())
	_acoes.add_child(guilda)
	var acordo := Button.new()
	acordo.text = "ACORDO DA MARE (R$ %d) — tributo cai automatico na cobranca" % AcordoDaMare.PRECO_ACORDO
	acordo.disabled = AcordoDaMare.firmado or Grana.grana < AcordoDaMare.PRECO_ACORDO
	acordo.pressed.connect(func() -> void:
		AcordoDaMare.firmar()
		_atualizar())
	_acoes.add_child(acordo)
	var bone := Button.new()
	bone.text = "BONE ABA RETA (R$ %d) — patrulha corre 10%% mais devagar" % BoneAbaReta.PRECO_BONE
	bone.disabled = BoneAbaReta.comprado or Grana.grana < BoneAbaReta.PRECO_BONE
	bone.pressed.connect(func() -> void:
		BoneAbaReta.comprar()
		_atualizar())
	_acoes.add_child(bone)
	var carteira := Button.new()
	carteira.text = "CARTEIRA FALSA (R$ %d) — zefa leva so 30%% da grana" % CarteiraFalsa.PRECO_CARTEIRA
	carteira.disabled = CarteiraFalsa.comprada or Grana.grana < CarteiraFalsa.PRECO_CARTEIRA
	carteira.pressed.connect(func() -> void:
		CarteiraFalsa.comprar()
		_atualizar())
	_acoes.add_child(carteira)
	var panela := Button.new()
	panela.text = "PANELA DE PRESSAO (R$ %d) — oleo vende R$ %d" % [PanelaDePressao.PRECO_PANELA, PanelaDePressao.preco_oleo()]
	panela.disabled = PanelaDePressao.comprada or Grana.grana < PanelaDePressao.PRECO_PANELA
	panela.pressed.connect(func() -> void:
		PanelaDePressao.comprar()
		_atualizar())
	_acoes.add_child(panela)
	var dede := Button.new()
	dede.text = "PACOTE DO DEDE (R$ %d) — semente vem 2 por 1" % PacoteDoDede.PRECO_PACOTE
	dede.disabled = PacoteDoDede.fechado or Grana.grana < PacoteDoDede.PRECO_PACOTE
	dede.pressed.connect(func() -> void:
		PacoteDoDede.fechar()
		_atualizar())
	_acoes.add_child(dede)
	var fidelidade := Button.new()
	fidelidade.text = "CARTAO FIDELIDADE (R$ %d) — cada 5 vendas, gorjeta de R$ %d" % [FidelidadeDaEsquina.PRECO_CARTAO, FidelidadeDaEsquina.GORJETA_FIEL]
	fidelidade.disabled = FidelidadeDaEsquina.comprado or Grana.grana < FidelidadeDaEsquina.PRECO_CARTAO
	fidelidade.pressed.connect(func() -> void:
		FidelidadeDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(fidelidade)
	var sacola := Button.new()
	sacola.text = "SACOLA DO CORREDOR (R$ %d) — leva +1 unidade por venda" % SacolaDoCorredor.PRECO_SACOLA
	sacola.disabled = SacolaDoCorredor.comprada or Grana.grana < SacolaDoCorredor.PRECO_SACOLA
	sacola.pressed.connect(func() -> void:
		SacolaDoCorredor.comprar()
		_atualizar())
	_acoes.add_child(sacola)
	var farol := Button.new()
	farol.text = "FAROL DE LED (R$ %d) — frete na madrugada paga +R$ %d" % [FarolDeLed.PRECO_FAROL, FarolDeLed.BONUS_NOITE]
	farol.disabled = FarolDeLed.comprado or Grana.grana < FarolDeLed.PRECO_FAROL
	farol.pressed.connect(func() -> void:
		FarolDeLed.comprar()
		_atualizar())
	_acoes.add_child(farol)
	var ventilador := Button.new()
	ventilador.text = "VENTILADOR DO QUINTAL (R$ %d) — colheita rende +1 brisa" % VentiladorDoQuintal.PRECO_VENTILADOR
	ventilador.disabled = VentiladorDoQuintal.comprado or Grana.grana < VentiladorDoQuintal.PRECO_VENTILADOR
	ventilador.pressed.connect(func() -> void:
		VentiladorDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(ventilador)
	var amuleto := Button.new()
	amuleto.text = "AMULETO DA MADRINHA (R$ %d) — segunda chance na mesinha" % AmuletoDaMadrinha.PRECO_AMULETO
	amuleto.disabled = AmuletoDaMadrinha.comprado or Grana.grana < AmuletoDaMadrinha.PRECO_AMULETO
	amuleto.pressed.connect(func() -> void:
		AmuletoDaMadrinha.comprar()
		_atualizar())
	_acoes.add_child(amuleto)
	var antena := Button.new()
	antena.text = "ANTENA NOVINHA (R$ %d) — propaganda da FM sobe +1 de reputacao" % AntenaNovinha.PRECO_ANTENA
	antena.disabled = AntenaNovinha.comprada or Grana.grana < AntenaNovinha.PRECO_ANTENA
	antena.pressed.connect(func() -> void:
		AntenaNovinha.comprar()
		_atualizar())
	_acoes.add_child(antena)
	var caderneta := Button.new()
	caderneta.text = "CADERNETA DO FIADO (R$ %d) — juros do Corredor caem pra 10%%" % CadernetaDoFiado.PRECO_CADERNETA
	caderneta.disabled = CadernetaDoFiado.comprada or Grana.grana < CadernetaDoFiado.PRECO_CADERNETA
	caderneta.pressed.connect(func() -> void:
		CadernetaDoFiado.comprar()
		_atualizar())
	_acoes.add_child(caderneta)
	var advogado := Button.new()
	advogado.text = "ADVOGADO DO SET (R$ %d) — despesas de reserva caem pra R$ %d" % [AdvogadoDoSet.PRECO_CONSULTA, AdvogadoDoSet.TAXA_DEPOIS]
	advogado.disabled = AdvogadoDoSet.contratado or Grana.grana < AdvogadoDoSet.PRECO_CONSULTA
	advogado.pressed.connect(func() -> void:
		AdvogadoDoSet.comprar()
		_atualizar())
	_acoes.add_child(advogado)
	var balanca := Button.new()
	balanca.text = "BALANCA DE PRECISAO (R$ %d) — venda na esquina paga +8%%" % BalancaDePrecisao.PRECO_BALANCA
	balanca.disabled = BalancaDePrecisao.comprada or Grana.grana < BalancaDePrecisao.PRECO_BALANCA
	balanca.pressed.connect(func() -> void:
		BalancaDePrecisao.comprar()
		_atualizar())
	_acoes.add_child(balanca)
	var fita := Button.new()
	fita.text = "FITA DE PISO DO PONTO (R$ %d) — vendas do ponto 15%% mais rapidas" % FitaDePiso.PRECO_FITA
	fita.disabled = FitaDePiso.comprada or Grana.grana < FitaDePiso.PRECO_FITA
	fita.pressed.connect(func() -> void:
		FitaDePiso.comprar()
		_atualizar())
	_acoes.add_child(fita)
	var sino := Button.new()
	sino.text = "SINO DA PORTA (R$ %d) — 15%% de chance de venda dupla no ponto" % SinoDaPorta.PRECO_SINO
	sino.disabled = SinoDaPorta.comprado or Grana.grana < SinoDaPorta.PRECO_SINO
	sino.pressed.connect(func() -> void:
		SinoDaPorta.comprar()
		_atualizar())
	_acoes.add_child(sino)
	var vela := Button.new()
	vela.text = "VELA DO ALTAR (R$ %d) — o Calor esfria 25%% mais rapido" % VelaDoAltar.PRECO_VELA
	vela.disabled = VelaDoAltar.comprada or Grana.grana < VelaDoAltar.PRECO_VELA
	vela.pressed.connect(func() -> void:
		VelaDoAltar.comprar()
		_atualizar())
	_acoes.add_child(vela)
	var capuz := Button.new()
	capuz.text = "CAPUZ DO SILENCIO (R$ %d) — venda na esquina gera 10%% menos Calor" % CapuzDoSilencio.PRECO_CAPUZ
	capuz.disabled = CapuzDoSilencio.comprado or Grana.grana < CapuzDoSilencio.PRECO_CAPUZ
	capuz.pressed.connect(func() -> void:
		CapuzDoSilencio.comprar()
		_atualizar())
	_acoes.add_child(capuz)
	var nome := Button.new()
	nome.text = "NOME NA RUA (R$ %d) — reputacao vale +R$10 por ponto no preco" % NomeNaRua.PRECO_NOME
	nome.disabled = NomeNaRua.comprado or Grana.grana < NomeNaRua.PRECO_NOME
	nome.pressed.connect(func() -> void:
		NomeNaRua.comprar()
		_atualizar())
	_acoes.add_child(nome)
	var caixa := Button.new()
	caixa.text = "CAIXA DE SOM DO SET (R$ %d) — radio tocando paga 8%% a mais no ponto" % CaixaDeSomDoSet.PRECO_CAIXA
	caixa.disabled = CaixaDeSomDoSet.comprada or Grana.grana < CaixaDeSomDoSet.PRECO_CAIXA
	caixa.pressed.connect(func() -> void:
		CaixaDeSomDoSet.comprar()
		_atualizar())
	_acoes.add_child(caixa)
	var sinal := Button.new()
	sinal.text = "SINAL DO COMENDADOR (R$ %d) — encomendas chegam 20%% mais rapido" % SinalDoComendador.PRECO_SINAL
	sinal.disabled = SinalDoComendador.comprado or Grana.grana < SinalDoComendador.PRECO_SINAL
	sinal.pressed.connect(func() -> void:
		SinalDoComendador.comprar()
		_atualizar())
	_acoes.add_child(sinal)
	var lampiao := Button.new()
	lampiao.text = "LAMPIAO DO QUINTAL (R$ %d) — colheita paga +R$30" % LampiaoDoQuintal.PRECO_LAMPIAO
	lampiao.disabled = LampiaoDoQuintal.comprado or Grana.grana < LampiaoDoQuintal.PRECO_LAMPIAO
	lampiao.pressed.connect(func() -> void:
		LampiaoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(lampiao)
	var termo := Button.new()
	termo.text = "TEROMETRO DO CORREDOR (R$ %d) — Calor desce 20%% mais rapido quando aperta" % TermometroDoCorredor.PRECO_TERMOMETRO
	termo.disabled = TermometroDoCorredor.comprado or Grana.grana < TermometroDoCorredor.PRECO_TERMOMETRO
	termo.pressed.connect(func() -> void:
		TermometroDoCorredor.comprar()
		_atualizar())
	_acoes.add_child(termo)
	var veludo := Button.new()
	veludo.text = "CARTEIRA DE VELUDO (R$ %d) — venda tremida paga 90%% em vez da metade" % CarteiraDeVeludo.PRECO_CARTEIRA
	veludo.disabled = CarteiraDeVeludo.comprada or Grana.grana < CarteiraDeVeludo.PRECO_CARTEIRA
	veludo.pressed.connect(func() -> void:
		CarteiraDeVeludo.comprar()
		_atualizar())
	_acoes.add_child(veludo)
	var varal := Button.new()
	varal.text = "CHAVE DO VARAL (R$ %d) — proxima moradia sai 15%% mais barata" % ChaveDoVaral.PRECO_CHAVE
	varal.disabled = ChaveDoVaral.comprada or Grana.grana < ChaveDoVaral.PRECO_CHAVE
	varal.pressed.connect(func() -> void:
		ChaveDoVaral.comprar()
		_atualizar())
	_acoes.add_child(varal)
	var colete_varanda := Button.new()
	colete_varanda.text = "COLETE DO VARANDA (R$ %d) — assalto da Da Mare dura 25%% menos" % ColeteDoVaranda.PRECO_COLETE
	colete_varanda.disabled = ColeteDoVaranda.comprado or Grana.grana < ColeteDoVaranda.PRECO_COLETE
	colete_varanda.pressed.connect(func() -> void:
		ColeteDoVaranda.comprar()
		_atualizar())
	_acoes.add_child(colete_varanda)
	var copo := Button.new()
	copo.text = "COPO DO PANDAO (R$ %d) — vendas no baile pagam 20%% a mais" % CopoDoPandao.PRECO_COPO
	copo.disabled = CopoDoPandao.comprado or Grana.grana < CopoDoPandao.PRECO_COPO
	copo.pressed.connect(func() -> void:
		CopoDoPandao.comprar()
		_atualizar())
	_acoes.add_child(copo)
	var cordao := Button.new()
	cordao.text = "CORDAO DE OURO (R$ %d) — premio da Mesinha paga 2,5x" % CordaoDeOuro.PRECO_CORDAO
	cordao.disabled = CordaoDeOuro.comprado or Grana.grana < CordaoDeOuro.PRECO_CORDAO
	cordao.pressed.connect(func() -> void:
		CordaoDeOuro.comprar()
		_atualizar())
	_acoes.add_child(cordao)
	var apito := Button.new()
	apito.text = "APITO DO VIGIA (R$ %d) — vigia corta 65%% do Calor em vez de 50%%" % ApitoDoVigia.PRECO_APITO
	apito.disabled = ApitoDoVigia.comprado or Grana.grana < ApitoDoVigia.PRECO_APITO
	apito.pressed.connect(func() -> void:
		ApitoDoVigia.comprar()
		_atualizar())
	_acoes.add_child(apito)
	var pote := Button.new()
	pote.text = "POTE DO COFRE (R$ %d) — teto do cofre sobe +R$1500" % PoteDoCofre.PRECO_POTE
	pote.disabled = PoteDoCofre.comprado or Grana.grana < PoteDoCofre.PRECO_POTE
	pote.pressed.connect(func() -> void:
		PoteDoCofre.comprar()
		_atualizar())
	_acoes.add_child(pote)
	var cartao_taxi := Button.new()
	cartao_taxi.text = "CARTAO DO TAXI (R$ %d) — corrida sai R$12 em vez de R$20" % CartaoDoTaxi.PRECO_CARTAO
	cartao_taxi.disabled = CartaoDoTaxi.comprado or Grana.grana < CartaoDoTaxi.PRECO_CARTAO
	cartao_taxi.pressed.connect(func() -> void:
		CartaoDoTaxi.comprar()
		_atualizar())
	_acoes.add_child(cartao_taxi)
	var bilhete := Button.new()
	bilhete.text = "BILHETE PREMIADO (R$ %d) — sorteio da rifa roda 40%% em vez de 25%%" % BilhetePremiado.PRECO_BILHETE
	bilhete.disabled = BilhetePremiado.comprado or Grana.grana < BilhetePremiado.PRECO_BILHETE
	bilhete.pressed.connect(func() -> void:
		BilhetePremiado.comprar()
		_atualizar())
	_acoes.add_child(bilhete)
	var gravata := Button.new()
	gravata.text = "GRAVATA DO FECHAMENTO (R$ %d) — gorjeta do som cai 50%%" % GravataDoFechamento.PRECO_GRAVATA
	gravata.disabled = GravataDoFechamento.comprado or Grana.grana < GravataDoFechamento.PRECO_GRAVATA
	gravata.pressed.connect(func() -> void:
		GravataDoFechamento.comprar()
		_atualizar())
	_acoes.add_child(gravata)
	var gelo := Button.new()
	gelo.text = "GELO SECO DA FESTA (R$ %d) — gelada sai R$ 45" % GeloSecoDaFesta.PRECO_GELO
	gelo.disabled = GeloSecoDaFesta.comprado or Grana.grana < GeloSecoDaFesta.PRECO_GELO
	gelo.pressed.connect(func() -> void:
		GeloSecoDaFesta.comprar()
		_atualizar())
	_acoes.add_child(gelo)
	var peneira := Button.new()
	peneira.text = "PENEIRA DE TELA (R$ %d) — 2 brisa viram oleo" % PeneiraDeTela.PRECO_PENEIRA
	peneira.disabled = PeneiraDeTela.comprada or Grana.grana < PeneiraDeTela.PRECO_PENEIRA
	peneira.pressed.connect(func() -> void:
		PeneiraDeTela.comprar()
		_atualizar())
	_acoes.add_child(peneira)
	var valvula := Button.new()
	valvula.text = "VALVULA NOVA (R$ %d) — oleo paga R$ 40 a mais" % ValvulaNova.PRECO_VALVULA
	valvula.disabled = ValvulaNova.comprada or Grana.grana < ValvulaNova.PRECO_VALVULA
	valvula.pressed.connect(func() -> void:
		ValvulaNova.comprar()
		_atualizar())
	_acoes.add_child(valvula)
	var bag_lona := Button.new()
	bag_lona.text = "BAG DE LONA (R$ %d) — gorjeta da madrugada em dobro" % BagDeLona.PRECO_BAG
	bag_lona.disabled = BagDeLona.comprada or Grana.grana < BagDeLona.PRECO_BAG
	bag_lona.pressed.connect(func() -> void:
		BagDeLona.comprar()
		_atualizar())
	_acoes.add_child(bag_lona)
	var grito := Button.new()
	grito.text = "GRITO DA PRACA (R$ %d) — rush paga 80%% a mais" % GritoDaPraca.PRECO_GRITO
	grito.disabled = GritoDaPraca.comprado or Grana.grana < GritoDaPraca.PRECO_GRITO
	grito.pressed.connect(func() -> void:
		GritoDaPraca.comprar()
		_atualizar())
	_acoes.add_child(grito)
	var bolsa := Button.new()
	bolsa.text = "BOLSA COSTURADA (R$ %d) — fundo falso guarda 6 brisa" % BolsaCosturada.PRECO_BOLSA
	bolsa.disabled = BolsaCosturada.comprada or Grana.grana < BolsaCosturada.PRECO_BOLSA
	bolsa.pressed.connect(func() -> void:
		BolsaCosturada.comprar()
		_atualizar())
	_acoes.add_child(bolsa)
	var apostila := Button.new()
	apostila.text = "APOSTILA DA PRACA (R$ %d) — cartao clonado paga R$ 300" % ApostilaDaPraca.PRECO_APOSTILA
	apostila.disabled = ApostilaDaPraca.comprada or Grana.grana < ApostilaDaPraca.PRECO_APOSTILA
	apostila.pressed.connect(func() -> void:
		ApostilaDaPraca.comprar()
		_atualizar())
	_acoes.add_child(apostila)
	var garrafa := Button.new()
	garrafa.text = "GARRAFA DO RECADO (R$ %d) — bico de laranja paga R$ 120" % GarrafaDoRecado.PRECO_GARRAFA
	garrafa.disabled = GarrafaDoRecado.comprada or Grana.grana < GarrafaDoRecado.PRECO_GARRAFA
	garrafa.pressed.connect(func() -> void:
		GarrafaDoRecado.comprar()
		_atualizar())
	_acoes.add_child(garrafa)
	var luva := Button.new()
	luva.text = "LUVA DE COURO (R$ %d) — faxina tira 20 de Calor" % LuvaDeCouro.PRECO_LUVA
	luva.disabled = LuvaDeCouro.comprada or Grana.grana < LuvaDeCouro.PRECO_LUVA
	luva.pressed.connect(func() -> void:
		LuvaDeCouro.comprar()
		_atualizar())
	_acoes.add_child(luva)
	var estojo := Button.new()
	estojo.text = "ESTOJO DO COBRADOR (R$ %d) — bico de cobrador paga R$ 60" % EstojoDoCobrador.PRECO_ESTOJO
	estojo.disabled = EstojoDoCobrador.comprado or Grana.grana < EstojoDoCobrador.PRECO_ESTOJO
	estojo.pressed.connect(func() -> void:
		EstojoDoCobrador.comprar()
		_atualizar())
	_acoes.add_child(estojo)
	var chaveiro := Button.new()
	chaveiro.text = "CHAVEIRO DO SINDICATO (R$ %d) — bico de zelador paga R$ 110" % ChaveiroDoSindicato.PRECO_CHAVEIRO
	chaveiro.disabled = ChaveiroDoSindicato.comprado or Grana.grana < ChaveiroDoSindicato.PRECO_CHAVEIRO
	chaveiro.pressed.connect(func() -> void:
		ChaveiroDoSindicato.comprar()
		_atualizar())
	_acoes.add_child(chaveiro)
	var fone := Button.new()
	fone.text = "FONE DO PINHO (R$ %d) — encomenda da equipe paga 90%% do precinho" % FoneDoPinho.PRECO_FONE
	fone.disabled = FoneDoPinho.comprado or Grana.grana < FoneDoPinho.PRECO_FONE
	fone.pressed.connect(func() -> void:
		FoneDoPinho.comprar()
		_atualizar())
	_acoes.add_child(fone)
	var caixa_de_gelo := Button.new()
	caixa_de_gelo.text = "CAIXA DE GELO (R$ %d) — gorjeta do som dobra pra R$ 40" % CaixaDeGelo.PRECO_CAIXA
	caixa_de_gelo.disabled = CaixaDeGelo.comprada or Grana.grana < CaixaDeGelo.PRECO_CAIXA
	caixa_de_gelo.pressed.connect(func() -> void:
		CaixaDeGelo.comprar()
		_atualizar())
	_acoes.add_child(caixa_de_gelo)
	var tapete := Button.new()
	tapete.text = "TAPETE DA PORTA (R$ %d) — cobrança do fiado leva 30%% da brisa" % TapeteDaPorta.PRECO_TAPETE
	tapete.disabled = TapeteDaPorta.comprado or Grana.grana < TapeteDaPorta.PRECO_TAPETE
	tapete.pressed.connect(func() -> void:
		TapeteDaPorta.comprar()
		_atualizar())
	_acoes.add_child(tapete)
	var sobremesa := Button.new()
	sobremesa.text = "SOBREMESA DA VO (R$ %d) — entrega na Dona Sol leva 5 por visita" % SobremesaDaVo.PRECO_SOBREMESA
	sobremesa.disabled = SobremesaDaVo.comprada or Grana.grana < SobremesaDaVo.PRECO_SOBREMESA
	sobremesa.pressed.connect(func() -> void:
		SobremesaDaVo.comprar()
		_atualizar())
	_acoes.add_child(sobremesa)
	var dado := Button.new()
	dado.text = "DADO DO VINTE (R$ %d) — mesinha da sorte cai cara em 55%%" % DadoDoVinte.PRECO_DADO
	dado.disabled = DadoDoVinte.comprado or Grana.grana < DadoDoVinte.PRECO_DADO
	dado.pressed.connect(func() -> void:
		DadoDoVinte.comprar()
		_atualizar())
	_acoes.add_child(dado)
	var capa := Button.new()
	capa.text = "CAPA DE CHUVA (R$ %d) — frete atrasado paga R$ 45" % CapaDeChuva.PRECO_CAPA
	capa.disabled = CapaDeChuva.comprada or Grana.grana < CapaDeChuva.PRECO_CAPA
	capa.pressed.connect(func() -> void:
		CapaDeChuva.comprar()
		_atualizar())
	_acoes.add_child(capa)
	var lanche := Button.new()
	lanche.text = "LANCHE DA GALERA (R$ %d) — mutirao remove 45 de Calor" % LancheDaGalera.PRECO_LANCHE
	lanche.disabled = LancheDaGalera.comprado or Grana.grana < LancheDaGalera.PRECO_LANCHE
	lanche.pressed.connect(func() -> void:
		LancheDaGalera.comprar()
		_atualizar())
	_acoes.add_child(lanche)
	var placa := Button.new()
	placa.text = "PLACA DE COBRE (R$ %d) — propaganda da FM a cada 30s" % PlacaDeCobre.PRECO_PLACA
	placa.disabled = PlacaDeCobre.comprada or Grana.grana < PlacaDeCobre.PRECO_PLACA
	placa.pressed.connect(func() -> void:
		PlacaDeCobre.comprar()
		_atualizar())
	_acoes.add_child(placa)
	var colete_guilda := Button.new()
	colete_guilda.text = "COLETE DA GUILDA (R$ %d) — frete no prazo paga 55%% a mais" % ColeteDaGuilda.PRECO_COLETE
	colete_guilda.disabled = ColeteDaGuilda.comprado or Grana.grana < ColeteDaGuilda.PRECO_COLETE
	colete_guilda.pressed.connect(func() -> void:
		ColeteDaGuilda.comprar()
		_atualizar())
	_acoes.add_child(colete_guilda)
	var radinho := Button.new()
	radinho.text = "RADINHO DA BOCA (R$ %d) — demanda volta 2x mais rapido" % RadinhoDaBoca.PRECO_RADINHO
	radinho.disabled = RadinhoDaBoca.comprado or Grana.grana < RadinhoDaBoca.PRECO_RADINHO
	radinho.pressed.connect(func() -> void:
		RadinhoDaBoca.comprar()
		_atualizar())
	_acoes.add_child(radinho)
	var torneira := Button.new()
	torneira.text = "TORNEIRA DO QUINTAL (R$ %d) — muda cresce com 2 regas" % TorneiraDoQuintal.PRECO_TORNEIRA
	torneira.disabled = TorneiraDoQuintal.comprada or Grana.grana < TorneiraDoQuintal.PRECO_TORNEIRA
	torneira.pressed.connect(func() -> void:
		TorneiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(torneira)
	var luva_jardinagem := Button.new()
	luva_jardinagem.text = "LUVA DE JARDINAGEM (R$ %d) — cuidador tira 2 de brisa por ciclo" % LuvaDeJardinagem.PRECO_LUVA_JARDINAGEM
	luva_jardinagem.disabled = LuvaDeJardinagem.comprada or Grana.grana < LuvaDeJardinagem.PRECO_LUVA_JARDINAGEM
	luva_jardinagem.pressed.connect(func() -> void:
		LuvaDeJardinagem.comprar()
		_atualizar())
	_acoes.add_child(luva_jardinagem)
	var selo := Button.new()
	selo.text = "SELO DA APÓLICE (R$ %d) — seguro devolve 70%% da perda" % SeloDaApolice.PRECO_SELO
	selo.disabled = SeloDaApolice.comprada or Grana.grana < SeloDaApolice.PRECO_SELO
	selo.pressed.connect(func() -> void:
		SeloDaApolice.comprar()
		_atualizar())
	_acoes.add_child(selo)
	var nitro := Button.new()
	nitro.text = "KIT DO NITRO (R$ %d) — motor turbo empurra força 85" % KitDoNitro.PRECO_NITRO
	nitro.disabled = KitDoNitro.comprada or Grana.grana < KitDoNitro.PRECO_NITRO
	nitro.pressed.connect(func() -> void:
		KitDoNitro.comprar()
		_atualizar())
	_acoes.add_child(nitro)
	var relogio := Button.new()
	relogio.text = "RELÓGIO DA VÓ (R$ %d) — prazo do fiado corre 450s" % RelogioDaVo.PRECO_RELOGIO
	relogio.disabled = RelogioDaVo.comprada or Grana.grana < RelogioDaVo.PRECO_RELOGIO
	relogio.pressed.connect(func() -> void:
		RelogioDaVo.comprar()
		_atualizar())
	_acoes.add_child(relogio)
	var camiseta := Button.new()
	camiseta.text = "CAMISETA DO SET (R$ %d) — a rua satura 40%% menos por venda" % CamisetaDoSet.PRECO_CAMISETA
	camiseta.disabled = CamisetaDoSet.comprada or Grana.grana < CamisetaDoSet.PRECO_CAMISETA
	camiseta.pressed.connect(func() -> void:
		CamisetaDoSet.comprar()
		_atualizar())
	_acoes.add_child(camiseta)
	var fardo := Button.new()
	fardo.text = "FARDO DO ATACADO (R$ %d) — lote paga R$ 22 a unidade" % FardoDoAtacado.PRECO_FARDO
	fardo.disabled = FardoDoAtacado.comprada or Grana.grana < FardoDoAtacado.PRECO_FARDO
	fardo.pressed.connect(func() -> void:
		FardoDoAtacado.comprar()
		_atualizar())
	_acoes.add_child(fardo)
	var buzina := Button.new()
	buzina.text = "BUZINA DO CORRE (R$ %d) — encomenda volta em 40s" % BuzinaDoCorre.PRECO_BUZINA
	buzina.disabled = BuzinaDoCorre.comprada or Grana.grana < BuzinaDoCorre.PRECO_BUZINA
	buzina.pressed.connect(func() -> void:
		BuzinaDoCorre.comprar()
		_atualizar())
	_acoes.add_child(buzina)
	var ficha := Button.new()
	ficha.text = "FICHA DO CORREDOR (R$ %d) — limite do fiado sobe a cada 3 vendas" % FichaDoCorredor.PRECO_FICHA
	ficha.disabled = FichaDoCorredor.comprada or Grana.grana < FichaDoCorredor.PRECO_FICHA
	ficha.pressed.connect(func() -> void:
		FichaDoCorredor.comprar()
		_atualizar())
	_acoes.add_child(ficha)
	var isqueiro := Button.new()
	isqueiro.text = "ISQUEIRO DA ESQUINA (R$ %d) — o precinho volta a cada 15s" % IsqueiroDaEsquina.PRECO_ISQUEIRO
	isqueiro.disabled = IsqueiroDaEsquina.comprada or Grana.grana < IsqueiroDaEsquina.PRECO_ISQUEIRO
	isqueiro.pressed.connect(func() -> void:
		IsqueiroDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(isqueiro)
	var geladeira := Button.new()
	geladeira.text = "GELADEIRA DO PONTO (R$ %d) — cada pacote traz 8 geladas em vez de 5" % GeladeiraDoPonto.PRECO_GELADEIRA
	geladeira.disabled = GeladeiraDoPonto.comprada or Grana.grana < GeladeiraDoPonto.PRECO_GELADEIRA
	geladeira.pressed.connect(func() -> void:
		GeladeiraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(geladeira)
	var caixa_som_set_baile := Button.new()
	caixa_som_set_baile.text = "CAIXA DE SOM DO SET DO BAILE (R$ %d) — o baile dura 135s em vez de 90s" % CaixaDeSomDoSetDoBaile.PRECO_CAIXA
	caixa_som_set_baile.disabled = CaixaDeSomDoSetDoBaile.comprada or Grana.grana < CaixaDeSomDoSetDoBaile.PRECO_CAIXA
	caixa_som_set_baile.pressed.connect(func() -> void:
		CaixaDeSomDoSetDoBaile.comprar()
		_atualizar())
	_acoes.add_child(caixa_som_set_baile)
	var terno := Button.new()
	terno.text = "TERNO DO NINO (R$ %d) — marcar respeito paga 2 em vez de 1" % TernoDoNino.PRECO_TERNO
	terno.disabled = TernoDoNino.no_corpo or Grana.grana < TernoDoNino.PRECO_TERNO
	terno.pressed.connect(func() -> void:
		TernoDoNino.comprar()
		_atualizar())
	_acoes.add_child(terno)
	var sobretudo := Button.new()
	sobretudo.text = "SOBRETUDO DO CORRE (R$ %d) — madrugada paga 35%% a mais em vez de 20%%" % SobretudoDoCorre.PRECO_SOBRETUDO
	sobretudo.disabled = SobretudoDoCorre.no_corpo or Grana.grana < SobretudoDoCorre.PRECO_SOBRETUDO
	sobretudo.pressed.connect(func() -> void:
		SobretudoDoCorre.comprar()
		_atualizar())
	_acoes.add_child(sobretudo)
	var quadro := Button.new()
	quadro.text = "QUADRO DO FUNDADOR (R$ %d) — a sede rende +R$3 por minuto" % QuadroDoFundador.PRECO_QUADRO
	quadro.disabled = QuadroDoFundador.pendurado or Grana.grana < QuadroDoFundador.PRECO_QUADRO
	quadro.pressed.connect(func() -> void:
		QuadroDoFundador.comprar()
		_atualizar())
	_acoes.add_child(quadro)
	var sofa_sede := Button.new()
	sofa_sede.text = "SOFÁ DA SEDE (R$ %d) — cada minuto de renda da sede rende +R$10 do cofinho do encosto" % SofaDaSede.PRECO_SOFA
	sofa_sede.disabled = SofaDaSede.comprada or Grana.grana < SofaDaSede.PRECO_SOFA
	sofa_sede.pressed.connect(func() -> void:
		SofaDaSede.comprar()
		_atualizar())
	_acoes.add_child(sofa_sede)
	var luva_chefao := Button.new()
	luva_chefao.text = "LUVA DO CHEFÃO (R$ %d) — cada entrega do produto rende +R$12 da luva firme" % LuvaDoChefao.PRECO_LUVA
	luva_chefao.disabled = LuvaDoChefao.comprada or Grana.grana < LuvaDoChefao.PRECO_LUVA
	luva_chefao.pressed.connect(func() -> void:
		LuvaDoChefao.comprar()
		_atualizar())
	_acoes.add_child(luva_chefao)
	var chaveiro_apolice := Button.new()
	chaveiro_apolice.text = "CHAVEIRO DA APÓLICE (R$ %d) — cada indenização paga rende +R$10 da caixinha do despachante" % ChaveiroDaApolice.PRECO_CHAVEIRO
	chaveiro_apolice.disabled = ChaveiroDaApolice.comprada or Grana.grana < ChaveiroDaApolice.PRECO_CHAVEIRO
	chaveiro_apolice.pressed.connect(func() -> void:
		ChaveiroDaApolice.comprar()
		_atualizar())
	_acoes.add_child(chaveiro_apolice)
	var moeda_reves := Button.new()
	moeda_reves.text = "MOEDA DO REVÉS (R$ %d) — quando dá coroa, o reverso gasto rende +R$11 de consolo" % MoedaDoReves.PRECO_MOEDA
	moeda_reves.disabled = MoedaDoReves.comprada or Grana.grana < MoedaDoReves.PRECO_MOEDA
	moeda_reves.pressed.connect(func() -> void:
		MoedaDoReves.comprar()
		_atualizar())
	_acoes.add_child(moeda_reves)
	var chinelo_placa := Button.new()
	chinelo_placa.text = "CHINELO DA PLACA (R$ %d) — cada placa de brisa encontrada rende +R$11 da pisada firme" % ChineloDaPlaca.PRECO_CHINELO
	chinelo_placa.disabled = ChineloDaPlaca.comprada or Grana.grana < ChineloDaPlaca.PRECO_CHINELO
	chinelo_placa.pressed.connect(func() -> void:
		ChineloDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(chinelo_placa)
	var galao_oleo := Button.new()
	galao_oleo.text = "GALÃO DO ÓLEO (R$ %d) — cada venda de óleo rende +R$11 da gorjeta do galão cheio" % GalaoDoOleo.PRECO_GALAO
	galao_oleo.disabled = GalaoDoOleo.comprada or Grana.grana < GalaoDoOleo.PRECO_GALAO
	galao_oleo.pressed.connect(func() -> void:
		GalaoDoOleo.comprar()
		_atualizar())
	_acoes.add_child(galao_oleo)
	var copinho_evento := Button.new()
	copinho_evento.text = "COPINHO DO EVENTO (R$ %d) — no fim de cada evento o último copinho rende +R$9 de gorjeta" % CopinhoDoEvento.PRECO_COPINHO
	copinho_evento.disabled = CopinhoDoEvento.comprada or Grana.grana < CopinhoDoEvento.PRECO_COPINHO
	copinho_evento.pressed.connect(func() -> void:
		CopinhoDoEvento.comprar()
		_atualizar())
	_acoes.add_child(copinho_evento)
	var tampa_cofre := Button.new()
	tampa_cofre.text = "TAMPA DO COFRE (R$ %d) — cada guardada com a tampa no trilho rende +R$12 do brinquedo da fechada" % TampaDoCofre.PRECO_TAMPA
	tampa_cofre.disabled = TampaDoCofre.comprada or Grana.grana < TampaDoCofre.PRECO_TAMPA
	tampa_cofre.pressed.connect(func() -> void:
		TampaDoCofre.comprar()
		_atualizar())
	_acoes.add_child(tampa_cofre)
	var antena_som := Button.new()
	antena_som.text = "ANTENA DO SOM (R$ %d) — cada instalação do som rende +R$11 da antena firme" % AntenaDoSom.PRECO_ANTENA
	antena_som.disabled = AntenaDoSom.comprada or Grana.grana < AntenaDoSom.PRECO_ANTENA
	antena_som.pressed.connect(func() -> void:
		AntenaDoSom.comprar()
		_atualizar())
	_acoes.add_child(antena_som)
	var farol_neblina := Button.new()
	farol_neblina.text = "FAROL DE NEBLINA (R$ %d) — cada corrida com o farol aceso rende +R$11 da viagem clara" % FarolDeNeblina.PRECO_FAROL
	farol_neblina.disabled = FarolDeNeblina.comprada or Grana.grana < FarolDeNeblina.PRECO_FAROL
	farol_neblina.pressed.connect(func() -> void:
		FarolDeNeblina.comprar()
		_atualizar())
	_acoes.add_child(farol_neblina)
	var confete_virada := Button.new()
	confete_virada.text = "CONFETE DA VIRADA (R$ %d) — cada virada de temporada com confete rende +R$12 do papel picado" % ConfeteDaVirada.PRECO_CONFETE
	confete_virada.disabled = ConfeteDaVirada.comprada or Grana.grana < ConfeteDaVirada.PRECO_CONFETE
	confete_virada.pressed.connect(func() -> void:
		ConfeteDaVirada.comprar()
		_atualizar())
	_acoes.add_child(confete_virada)
	var caneta_rifa := Button.new()
	caneta_rifa.text = "CANETA DA RIFA (R$ %d) — cada prêmio sorteado com a assinatura rende +R$11 de caixinha" % CanetaDaRifa.PRECO_CANETA
	caneta_rifa.disabled = CanetaDaRifa.comprada or Grana.grana < CanetaDaRifa.PRECO_CANETA
	caneta_rifa.pressed.connect(func() -> void:
		CanetaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(caneta_rifa)
	var palete_armazem := Button.new()
	palete_armazem.text = "PALETE DO ARMAZÉM (R$ %d) — cada lote vendido no palete rende +R$11 do pé firme" % PaleteDoArmazem.PRECO_PALETE
	palete_armazem.disabled = PaleteDoArmazem.comprada or Grana.grana < PaleteDoArmazem.PRECO_PALETE
	palete_armazem.pressed.connect(func() -> void:
		PaleteDoArmazem.comprar()
		_atualizar())
	_acoes.add_child(palete_armazem)
	var papeleira_balcao := Button.new()
	papeleira_balcao.text = "PAPELEIRA DO BALCÃO (R$ %d) — cada quitação com a folha arrumada rende +R$10 da papelada em dia" % PapeleiraDoBalcao.PRECO_PAPELEIRA
	papeleira_balcao.disabled = PapeleiraDoBalcao.comprada or Grana.grana < PapeleiraDoBalcao.PRECO_PAPELEIRA
	papeleira_balcao.pressed.connect(func() -> void:
		PapeleiraDoBalcao.comprar()
		_atualizar())
	_acoes.add_child(papeleira_balcao)
	var carbono_acordo := Button.new()
	carbono_acordo.text = "CARBONO DO ACORDO (R$ %d) — cada acordo cumprido com a via guardada rende +R$11 da cópia certinha" % CarbonoDoAcordo.PRECO_CARBONO
	carbono_acordo.disabled = CarbonoDoAcordo.comprada or Grana.grana < CarbonoDoAcordo.PRECO_CARBONO
	carbono_acordo.pressed.connect(func() -> void:
		CarbonoDoAcordo.comprar()
		_atualizar())
	_acoes.add_child(carbono_acordo)
	var gaveta_troco := Button.new()
	gaveta_troco.text = "GAVETA DO TROCO (R$ %d) — cada compra de semente com o troco empilhado rende +R$10 da pilha certinha" % GavetaDoTroco.PRECO_GAVETA
	gaveta_troco.disabled = GavetaDoTroco.comprada or Grana.grana < GavetaDoTroco.PRECO_GAVETA
	gaveta_troco.pressed.connect(func() -> void:
		GavetaDoTroco.comprar()
		_atualizar())
	_acoes.add_child(gaveta_troco)
	var florinte_sala := Button.new()
	florinte_sala.text = "FLORINTE DA SALA (R$ %d) — cada entrega com o arranjo no aparador rende +R$10 do perfume da sala" % FlorinteDaSala.PRECO_FLORINTE
	florinte_sala.disabled = FlorinteDaSala.comprada or Grana.grana < FlorinteDaSala.PRECO_FLORINTE
	florinte_sala.pressed.connect(func() -> void:
		FlorinteDaSala.comprar()
		_atualizar())
	_acoes.add_child(florinte_sala)
	var apito_mestre := Button.new()
	apito_mestre.text = "APITO DO MESTRE (R$ %d) — cada venda aprovada no baile rende +R$11 do grito do mestre" % ApitoDoMestre.PRECO_APITO_MESTRE
	apito_mestre.disabled = ApitoDoMestre.comprado or Grana.grana < ApitoDoMestre.PRECO_APITO_MESTRE
	apito_mestre.pressed.connect(func() -> void:
		ApitoDoMestre.comprar()
		_atualizar())
	_acoes.add_child(apito_mestre)
	var bala_menta := Button.new()
	bala_menta.text = "BALA DE MENTA (R$ %d) — cada venda tremida na esquina rende +R$10 do pedido de desculpas fresquinho" % BalaDeMenta.PRECO_BALA
	bala_menta.disabled = BalaDeMenta.comprada or Grana.grana < BalaDeMenta.PRECO_BALA
	bala_menta.pressed.connect(func() -> void:
		BalaDeMenta.comprar()
		_atualizar())
	_acoes.add_child(bala_menta)
	var cesta_cuidador := Button.new()
	cesta_cuidador.text = "CESTA DO CUIDADOR (R$ %d) — cada ciclo do roçado do cuidador rende +1 de brisa" % CestaDoCuidador.PRECO_CESTA
	cesta_cuidador.disabled = CestaDoCuidador.comprada or Grana.grana < CestaDoCuidador.PRECO_CESTA
	cesta_cuidador.pressed.connect(func() -> void:
		CestaDoCuidador.comprar()
		_atualizar())
	_acoes.add_child(cesta_cuidador)
	var barrica_roca := Button.new()
	barrica_roca.text = "BARRICA DA ROÇA (R$ %d) — cada encomenda entregue com a carga firme rende +R$11 do frete garantido" % BarricaDaRoca.PRECO_BARRICA
	barrica_roca.disabled = BarricaDaRoca.comprada or Grana.grana < BarricaDaRoca.PRECO_BARRICA
	barrica_roca.pressed.connect(func() -> void:
		BarricaDaRoca.comprar()
		_atualizar())
	_acoes.add_child(barrica_roca)
	var regador_cobre := Button.new()
	regador_cobre.text = "REGADOR DE COBRE (R$ %d) — cada colheita do quintal rende +R$10 do ribeirinho contente" % RegadorDeCobre.PRECO_REGADOR
	regador_cobre.disabled = RegadorDeCobre.comprado or Grana.grana < RegadorDeCobre.PRECO_REGADOR
	regador_cobre.pressed.connect(func() -> void:
		RegadorDeCobre.comprar()
		_atualizar())
	_acoes.add_child(regador_cobre)
	var aba_banca := Button.new()
	aba_banca.text = "ABA DA BANCA (R$ %d) — cada venda no ponto rende +R$11 do fregues descansado na sombra" % AbaDaBanca.PRECO_ABA
	aba_banca.disabled = AbaDaBanca.comprada or Grana.grana < AbaDaBanca.PRECO_ABA
	aba_banca.pressed.connect(func() -> void:
		AbaDaBanca.comprar()
		_atualizar())
	_acoes.add_child(aba_banca)
	var ampulheta_bar := Button.new()
	ampulheta_bar.text = "AMPULHETA DO BAR (R$ %d) — cada óleo vendido no bar rende +R$11 do tempo bem dado" % AmpulhetaDoBar.PRECO_AMPULHETA
	ampulheta_bar.disabled = AmpulhetaDoBar.comprada or Grana.grana < AmpulhetaDoBar.PRECO_AMPULHETA
	ampulheta_bar.pressed.connect(func() -> void:
		AmpulhetaDoBar.comprar()
		_atualizar())
	_acoes.add_child(ampulheta_bar)
	var porta_isopor := Button.new()
	porta_isopor.text = "PORTA-ISOPOR (R$ %d) — cada gelada vendida na adega rende +R$10 da parede organizada" % PortaIsopor.PRECO_PORTA
	porta_isopor.disabled = PortaIsopor.comprada or Grana.grana < PortaIsopor.PRECO_PORTA
	porta_isopor.pressed.connect(func() -> void:
		PortaIsopor.comprar()
		_atualizar())
	_acoes.add_child(porta_isopor)
	var bau_moto := Button.new()
	bau_moto.text = "BAÚ DA MOTO (R$ %d) — cada entrega no prazo rende +R$11 da carga seca de chuva" % BauDaMoto.PRECO_BAU
	bau_moto.disabled = BauDaMoto.comprado or Grana.grana < BauDaMoto.PRECO_BAU
	bau_moto.pressed.connect(func() -> void:
		BauDaMoto.comprar()
		_atualizar())
	_acoes.add_child(bau_moto)
	var filtro_barro := Button.new()
	filtro_barro.text = "FILTRO DE BARRO (R$ %d) — cada renda coletada na sede rende +R$10 do copo bem servido" % FiltroDeBarro.PRECO_FILTRO
	filtro_barro.disabled = FiltroDeBarro.comprado or Grana.grana < FiltroDeBarro.PRECO_FILTRO
	filtro_barro.pressed.connect(func() -> void:
		FiltroDeBarro.comprar()
		_atualizar())
	_acoes.add_child(filtro_barro)
	var casaco_despachante := Button.new()
	casaco_despachante.text = "CASACO DO DESPACHANTE (R$ %d) — cada indenização paga rende +R$11 da papelada terno" % CasacoDoDespachante.PRECO_CASACO
	casaco_despachante.disabled = CasacoDoDespachante.comprado or Grana.grana < CasacoDoDespachante.PRECO_CASACO
	casaco_despachante.pressed.connect(func() -> void:
		CasacoDoDespachante.comprar()
		_atualizar())
	_acoes.add_child(casaco_despachante)
	var trevo_quatro := Button.new()
	trevo_quatro.text = "TREVO DE QUATRO FOLHAS (R$ %d) — cada coroa consolada na sorte rende +R$10 do azar bem agasalhado" % TrevoDeQuatroFolhas.PRECO_TREVO
	trevo_quatro.disabled = TrevoDeQuatroFolhas.comprado or Grana.grana < TrevoDeQuatroFolhas.PRECO_TREVO
	trevo_quatro.pressed.connect(func() -> void:
		TrevoDeQuatroFolhas.comprar()
		_atualizar())
	_acoes.add_child(trevo_quatro)
	var lata_tinta := Button.new()
	lata_tinta.text = "LATA DE TINTA (R$ %d) — cada placa de brisa coletada rende +R$11 do brilho na placa" % LataDeTinta.PRECO_LATA
	lata_tinta.disabled = LataDeTinta.comprada or Grana.grana < LataDeTinta.PRECO_LATA
	lata_tinta.pressed.connect(func() -> void:
		LataDeTinta.comprar()
		_atualizar())
	_acoes.add_child(lata_tinta)
	var funil_zinco := Button.new()
	funil_zinco.text = "FUNIL DE ZINCO (R$ %d) — cada venda de óleo rende +R$10 da troca sem poça" % FunilDeZinco.PRECO_FUNIL
	funil_zinco.disabled = FunilDeZinco.comprado or Grana.grana < FunilDeZinco.PRECO_FUNIL
	funil_zinco.pressed.connect(func() -> void:
		FunilDeZinco.comprar()
		_atualizar())
	_acoes.add_child(funil_zinco)
	var coxim_evento := Button.new()
	coxim_evento.text = "COXIM DO EVENTO (R$ %d) — cada evento encerrado rende +R$11 da cadeira macia" % CoximDoEvento.PRECO_COXIM
	coxim_evento.disabled = CoximDoEvento.comprado or Grana.grana < CoximDoEvento.PRECO_COXIM
	coxim_evento.pressed.connect(func() -> void:
		CoximDoEvento.comprar()
		_atualizar())
	_acoes.add_child(coxim_evento)
	var fita_cetim := Button.new()
	fita_cetim.text = "FITA DE CETIM (R$ %d) — cada fiado quitado rende +R$10 do papel bem amarrado" % FitaDeCetim.PRECO_FITA
	fita_cetim.disabled = FitaDeCetim.comprado or Grana.grana < FitaDeCetim.PRECO_FITA
	fita_cetim.pressed.connect(func() -> void:
		FitaDeCetim.comprar()
		_atualizar())
	_acoes.add_child(fita_cetim)
	var aromatizante_taxi := Button.new()
	aromatizante_taxi.text = "AROMATIZANTE DO TAXI (R$ %d) — cada corrida rende +R$10 do carro cheiroso" % AromatizanteDoTaxi.PRECO_AROMA
	aromatizante_taxi.disabled = AromatizanteDoTaxi.comprado or Grana.grana < AromatizanteDoTaxi.PRECO_AROMA
	aromatizante_taxi.pressed.connect(func() -> void:
		AromatizanteDoTaxi.comprar()
		_atualizar())
	_acoes.add_child(aromatizante_taxi)
	var pano_cofre := Button.new()
	pano_cofre.text = "PANO DO COFRE (R$ %d) — cada depósito rende +R$11 do ferro-velho brilhando" % PanoDoCofre.PRECO_PANO
	pano_cofre.disabled = PanoDoCofre.comprado or Grana.grana < PanoDoCofre.PRECO_PANO
	pano_cofre.pressed.connect(func() -> void:
		PanoDoCofre.comprar()
		_atualizar())
	_acoes.add_child(pano_cofre)
	var cartucho_rifa := Button.new()
	cartucho_rifa.text = "CARTUCHO DA RIFA (R$ %d) — cada bilhete vendido rende +R$10 do bloco que não acaba" % CartuchoDaRifa.PRECO_CARTUCHO
	cartucho_rifa.disabled = CartuchoDaRifa.comprado or Grana.grana < CartuchoDaRifa.PRECO_CARTUCHO
	cartucho_rifa.pressed.connect(func() -> void:
		CartuchoDaRifa.comprar()
		_atualizar())
	_acoes.add_child(cartucho_rifa)
	var cera_carroceria := Button.new()
	cera_carroceria.text = "CERA DA CARROCERIA (R$ %d) — cada som tocado rende +R$11 do brilho espelhado" % CeraDaCarroceria.PRECO_CERA
	cera_carroceria.disabled = CeraDaCarroceria.comprado or Grana.grana < CeraDaCarroceria.PRECO_CERA
	cera_carroceria.pressed.connect(func() -> void:
		CeraDaCarroceria.comprar()
		_atualizar())
	_acoes.add_child(cera_carroceria)
	var balanca_quiosque := Button.new()
	balanca_quiosque.text = "BALANCA DO QUIOSQUE (R$ %d) — cada venda rende +R$10 do peso na medida" % BalancaDoQuiosque.PRECO_BALANCA
	balanca_quiosque.disabled = BalancaDoQuiosque.comprado or Grana.grana < BalancaDoQuiosque.PRECO_BALANCA
	balanca_quiosque.pressed.connect(func() -> void:
		BalancaDoQuiosque.comprar()
		_atualizar())
	_acoes.add_child(balanca_quiosque)
	var corda_fardo := Button.new()
	corda_fardo.text = "CORDA DO FARDO (R$ %d) — cada compra no atacado rende +R$11 da carga bem presa" % CordaDoFardo.PRECO_CORDA
	corda_fardo.disabled = CordaDoFardo.comprado or Grana.grana < CordaDoFardo.PRECO_CORDA
	corda_fardo.pressed.connect(func() -> void:
		CordaDoFardo.comprar()
		_atualizar())
	_acoes.add_child(corda_fardo)
	var palha_aco := Button.new()
	palha_aco.text = "PALHA DE ACO (R$ %d) — cada faxina aprovada rende +R$11 do lustre final" % PalhaDeAco.PRECO_PALHA
	palha_aco.disabled = PalhaDeAco.comprado or Grana.grana < PalhaDeAco.PRECO_PALHA
	palha_aco.pressed.connect(func() -> void:
		PalhaDeAco.comprar()
		_atualizar())
	_acoes.add_child(palha_aco)
	var carimbo_firma := Button.new()
	carimbo_firma.text = "CARIMBO DA FIRMA (R$ %d) — cada contrato fechado rende +R$11 do papel oficial" % CarimboDaFirma.PRECO_CARIMBO
	carimbo_firma.disabled = CarimboDaFirma.comprado or Grana.grana < CarimboDaFirma.PRECO_CARIMBO
	carimbo_firma.pressed.connect(func() -> void:
		CarimboDaFirma.comprar()
		_atualizar())
	_acoes.add_child(carimbo_firma)
	var canetinha_boletim := Button.new()
	canetinha_boletim.text = "CANETINHA DO BOLETIM (R$ %d) — cada boletim fechado rende +R$11 da conta marcada" % CanetinhaDoBoletim.PRECO_CANETINHA
	canetinha_boletim.disabled = CanetinhaDoBoletim.comprado or Grana.grana < CanetinhaDoBoletim.PRECO_CANETINHA
	canetinha_boletim.pressed.connect(func() -> void:
		CanetinhaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(canetinha_boletim)
	var ventinho_virada := Button.new()
	ventinho_virada.text = "VENTINHO DA VIRADA (R$ %d) — cada virada de temporada rende +R$11 da porta enfeitada" % VentinhoDaVirada.PRECO_VENTINHO
	ventinho_virada.disabled = VentinhoDaVirada.comprado or Grana.grana < VentinhoDaVirada.PRECO_VENTINHO
	ventinho_virada.pressed.connect(func() -> void:
		VentinhoDaVirada.comprar()
		_atualizar())
	_acoes.add_child(ventinho_virada)
	var pingente_chefao := Button.new()
	pingente_chefao.text = "PINGENTE DO CHEFAO (R$ %d) — cada entrega rende +R$11 do brilho no pescoço" % PingenteDoChefao.PRECO_PINGENTE
	pingente_chefao.disabled = PingenteDoChefao.comprado or Grana.grana < PingenteDoChefao.PRECO_PINGENTE
	pingente_chefao.pressed.connect(func() -> void:
		PingenteDoChefao.comprar()
		_atualizar())
	_acoes.add_child(pingente_chefao)
	var guardanapo_sede := Button.new()
	guardanapo_sede.text = "GUARDANAPO DA SEDE (R$ %d) — cada renda da sede rende +R$10 da mesa posta com capricho" % GuardanapoDaSede.PRECO_GUARDANAPO
	guardanapo_sede.disabled = GuardanapoDaSede.comprado or Grana.grana < GuardanapoDaSede.PRECO_GUARDANAPO
	guardanapo_sede.pressed.connect(func() -> void:
		GuardanapoDaSede.comprar()
		_atualizar())
	_acoes.add_child(guardanapo_sede)
	var porta_retrato_sala := Button.new()
	porta_retrato_sala.text = "PORTA-RETRATO DA SALA (R$ %d) — cada presença VIP rende +R$11 da bênção da moldura" % PortaRetratoDaSala.PRECO_PORTARETRATO
	porta_retrato_sala.disabled = PortaRetratoDaSala.comprado or Grana.grana < PortaRetratoDaSala.PRECO_PORTARETRATO
	porta_retrato_sala.pressed.connect(func() -> void:
		PortaRetratoDaSala.comprar()
		_atualizar())
	_acoes.add_child(porta_retrato_sala)
	var luminoso_bar := Button.new()
	luminoso_bar.text = "LUMINOSO DO BAR (R$ %d) — cada óleo vendido rende +R$11 do brilho do neon" % LuminosoDoBar.PRECO_LUMINOSO
	luminoso_bar.disabled = LuminosoDoBar.comprado or Grana.grana < LuminosoDoBar.PRECO_LUMINOSO
	luminoso_bar.pressed.connect(func() -> void:
		LuminosoDoBar.comprar()
		_atualizar())
	_acoes.add_child(luminoso_bar)
	var toalha_adega := Button.new()
	toalha_adega.text = "TOALHA DA ADEGA (R$ %d) — cada gelada rende +R$11 do gosto de casa" % ToalhaDaAdega.PRECO_TOALHA
	toalha_adega.disabled = ToalhaDaAdega.comprado or Grana.grana < ToalhaDaAdega.PRECO_TOALHA
	toalha_adega.pressed.connect(func() -> void:
		ToalhaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(toalha_adega)
	var capa_chuva_frete := Button.new()
	capa_chuva_frete.text = "CAPA DE CHUVA DO FRETE (R$ %d) — cada frete na chuva rende +R$11 da carga sequinha" % CapaDeChuvaDoFrete.PRECO_CAPA
	capa_chuva_frete.disabled = CapaDeChuvaDoFrete.comprado or Grana.grana < CapaDeChuvaDoFrete.PRECO_CAPA
	capa_chuva_frete.pressed.connect(func() -> void:
		CapaDeChuvaDoFrete.comprar()
		_atualizar())
	_acoes.add_child(capa_chuva_frete)
	var fita_luz_baile := Button.new()
	fita_luz_baile.text = "FITA DE LUZ DO BAILE (R$ %d) — cada gelada rende +R$11 do pisca-pisca" % FitaDeLuzDoBaile.PRECO_FITA
	fita_luz_baile.disabled = FitaDeLuzDoBaile.comprado or Grana.grana < FitaDeLuzDoBaile.PRECO_FITA
	fita_luz_baile.pressed.connect(func() -> void:
		FitaDeLuzDoBaile.comprar()
		_atualizar())
	_acoes.add_child(fita_luz_baile)
	var pingente_vitrine := Button.new()
	pingente_vitrine.text = "PINGENTE DA VITRINE (R$ %d) — cada encomenda rende +R$11 do bom agouro" % PingenteDaVitrine.PRECO_PINGENTE
	pingente_vitrine.disabled = PingenteDaVitrine.comprado or Grana.grana < PingenteDaVitrine.PRECO_PINGENTE
	pingente_vitrine.pressed.connect(func() -> void:
		PingenteDaVitrine.comprar()
		_atualizar())
	_acoes.add_child(pingente_vitrine)
	var mochila_apolice := Button.new()
	mochila_apolice.text = "MOCHILA DA APÓLICE (R$ %d) — cada indenização rende +R$11 da papelada inteira" % MochilaDaApolice.PRECO_MOCHILA
	mochila_apolice.disabled = MochilaDaApolice.comprado or Grana.grana < MochilaDaApolice.PRECO_MOCHILA
	mochila_apolice.pressed.connect(func() -> void:
		MochilaDaApolice.comprar()
		_atualizar())
	_acoes.add_child(mochila_apolice)
	var pata_sorte := Button.new()
	pata_sorte.text = "PATA DA SORTE (R$ %d) — cada revés rende +R$11 do consolo da pata" % PataDaSorte.PRECO_PATA
	pata_sorte.disabled = PataDaSorte.comprado or Grana.grana < PataDaSorte.PRECO_PATA
	pata_sorte.pressed.connect(func() -> void:
		PataDaSorte.comprar()
		_atualizar())
	_acoes.add_child(pata_sorte)
	var pincel_risca := Button.new()
	pincel_risca.text = "PINCEL DA RISCA (R$ %d) — cada placa rende +R$11 do recado legível" % PincelDaRisca.PRECO_PINCEL
	pincel_risca.disabled = PincelDaRisca.comprado or Grana.grana < PincelDaRisca.PRECO_PINCEL
	pincel_risca.pressed.connect(func() -> void:
		PincelDaRisca.comprar()
		_atualizar())
	_acoes.add_child(pincel_risca)
	var bico_tinta := Button.new()
	bico_tinta.text = "BICO DA TINTA (R$ %d) — cada óleo vendido rende +R$11 do rótulo marcado" % BicoDaTinta.PRECO_BICO
	bico_tinta.disabled = BicoDaTinta.comprado or Grana.grana < BicoDaTinta.PRECO_BICO
	bico_tinta.pressed.connect(func() -> void:
		BicoDaTinta.comprar()
		_atualizar())
	_acoes.add_child(bico_tinta)
	var cerdinha_canteiro := Button.new()
	cerdinha_canteiro.text = "CERDINHA DO CANTEIRO (R$ %d) — cada colheita rende +R$11 do canteiro cercado" % CerdinhaDoCanteiro.PRECO_CERDINHA
	cerdinha_canteiro.disabled = CerdinhaDoCanteiro.comprado or Grana.grana < CerdinhaDoCanteiro.PRECO_CERDINHA
	cerdinha_canteiro.pressed.connect(func() -> void:
		CerdinhaDoCanteiro.comprar()
		_atualizar())
	_acoes.add_child(cerdinha_canteiro)
	var pastilha_esquina := Button.new()
	pastilha_esquina.text = "PASTILHA DA ESQUINA (R$ %d) — cada briga acalmada rende +R$11 do mosaico brilhando" % PastilhaDaEsquina.PRECO_PASTILHA
	pastilha_esquina.disabled = PastilhaDaEsquina.comprado or Grana.grana < PastilhaDaEsquina.PRECO_PASTILHA
	pastilha_esquina.pressed.connect(func() -> void:
		PastilhaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(pastilha_esquina)
	var toalhinha_banca := Button.new()
	toalhinha_banca.text = "TOALHINHA DA BANCA (R$ %d) — cada prosa rende +R$11 da banca arrumada" % ToalhinhaDaBanca.PRECO_TOALHINHA
	toalhinha_banca.disabled = ToalhinhaDaBanca.comprado or Grana.grana < ToalhinhaDaBanca.PRECO_TOALHINHA
	toalhinha_banca.pressed.connect(func() -> void:
		ToalhinhaDaBanca.comprar()
		_atualizar())
	_acoes.add_child(toalhinha_banca)
	var espiral_zelador := Button.new()
	espiral_zelador.text = "ESPIRAL DO ZELADOR (R$ %d) — cada ronda rende +R$11 do turno anotado" % EspiralDoZelador.PRECO_ESPIRAL
	espiral_zelador.disabled = EspiralDoZelador.comprado or Grana.grana < EspiralDoZelador.PRECO_ESPIRAL
	espiral_zelador.pressed.connect(func() -> void:
		EspiralDoZelador.comprar()
		_atualizar())
	_acoes.add_child(espiral_zelador)
	var pendrive_playlist := Button.new()
	pendrive_playlist.text = "PENDRIVE DA PLAYLIST (R$ %d) — cada corrida rende +R$11 do som do pendrive" % PendriveDaPlaylist.PRECO_PENDRIVE
	pendrive_playlist.disabled = PendriveDaPlaylist.comprado or Grana.grana < PendriveDaPlaylist.PRECO_PENDRIVE
	pendrive_playlist.pressed.connect(func() -> void:
		PendriveDaPlaylist.comprar()
		_atualizar())
	_acoes.add_child(pendrive_playlist)
	var pote_biscoito := Button.new()
	pote_biscoito.text = "POTE DE BISCOITO (R$ %d) — cada renda da sede rende +R$11 do biscoito com cafe" % PoteDeBiscoitoDaSede.PRECO_POTE
	pote_biscoito.disabled = PoteDeBiscoitoDaSede.comprado or Grana.grana < PoteDeBiscoitoDaSede.PRECO_POTE
	pote_biscoito.pressed.connect(func() -> void:
		PoteDeBiscoitoDaSede.comprar()
		_atualizar())
	_acoes.add_child(pote_biscoito)
	var bobina_caixa := Button.new()
	bobina_caixa.text = "BOBINA DO CAIXA (R$ %d) — cada compra do mercado rende +R$11 do cupom redondinho" % BobinaDoCaixa.PRECO_BOBINA
	bobina_caixa.disabled = BobinaDoCaixa.comprada or Grana.grana < BobinaDoCaixa.PRECO_BOBINA
	bobina_caixa.pressed.connect(func() -> void:
		BobinaDoCaixa.comprar()
		_atualizar())
	_acoes.add_child(bobina_caixa)
	var almofada_carimbo := Button.new()
	almofada_carimbo.text = "ALMOFADA DO CARIMBO (R$ %d) — cada fiado coberto rende +R$11 do visto azul" % AlmofadaDoCarimbo.PRECO_ALMOFADA
	almofada_carimbo.disabled = AlmofadaDoCarimbo.comprada or Grana.grana < AlmofadaDoCarimbo.PRECO_ALMOFADA
	almofada_carimbo.pressed.connect(func() -> void:
		AlmofadaDoCarimbo.comprar()
		_atualizar())
	_acoes.add_child(almofada_carimbo)
	var ventosa_painel := Button.new()
	ventosa_painel.text = "VENTOSA DO PAINEL (R$ %d) — cada som instalado rende +R$11 do GPS na altura do olho" % VentosaDoPainel.PRECO_VENTOSA
	ventosa_painel.disabled = VentosaDoPainel.comprada or Grana.grana < VentosaDoPainel.PRECO_VENTOSA
	ventosa_painel.pressed.connect(func() -> void:
		VentosaDoPainel.comprar()
		_atualizar())
	_acoes.add_child(ventosa_painel)
	var globo_pista := Button.new()
	globo_pista.text = "GLOBO DA PISTA (R$ %d) — cada gelada vendida rende +R$11 de quem dança olhando o teto" % GloboDaPista.PRECO_GLOBO
	globo_pista.disabled = GloboDaPista.comprado or Grana.grana < GloboDaPista.PRECO_GLOBO
	globo_pista.pressed.connect(func() -> void:
		GloboDaPista.comprar()
		_atualizar())
	_acoes.add_child(globo_pista)
	var estepe_roca := Button.new()
	estepe_roca.text = "ESTEPE DA ROÇA (R$ %d) — cada encomenda entregue rende +R$11 da estrada sem susto" % EstepeDaRoca.PRECO_ESTEPE
	estepe_roca.disabled = EstepeDaRoca.comprado or Grana.grana < EstepeDaRoca.PRECO_ESTEPE
	estepe_roca.pressed.connect(func() -> void:
		EstepeDaRoca.comprar()
		_atualizar())
	_acoes.add_child(estepe_roca)
	var lupa_clausula := Button.new()
	lupa_clausula.text = "LUPA DA CLÁUSULA (R$ %d) — cada acordo assinado rende +R$11 da letra pequena decifrada" % LupaDaClausula.PRECO_LUPA
	lupa_clausula.disabled = LupaDaClausula.comprada or Grana.grana < LupaDaClausula.PRECO_LUPA
	lupa_clausula.pressed.connect(func() -> void:
		LupaDaClausula.comprar()
		_atualizar())
	_acoes.add_child(lupa_clausula)
	var papelao_lote := Button.new()
	papelao_lote.text = "PAPELÃO DO LOTE (R$ %d) — cada lote do atacado rende +R$11 do fundo que não furou" % PapelaoDoLote.PRECO_PAPELAO
	papelao_lote.disabled = PapelaoDoLote.comprado or Grana.grana < PapelaoDoLote.PRECO_PAPELAO
	papelao_lote.pressed.connect(func() -> void:
		PapelaoDoLote.comprar()
		_atualizar())
	_acoes.add_child(papelao_lote)
	var regua_margem := Button.new()
	regua_margem.text = "RÉGUA DA MARGEM (R$ %d) — cada boletim fechado rende +R$11 da conta tracada linha reta" % ReguaDaMargem.PRECO_REGUA
	regua_margem.disabled = ReguaDaMargem.comprada or Grana.grana < ReguaDaMargem.PRECO_REGUA
	regua_margem.pressed.connect(func() -> void:
		ReguaDaMargem.comprar()
		_atualizar())
	_acoes.add_child(regua_margem)
	var tigela_saque := Button.new()
	tigela_saque.text = "TIGELA DO SAQUE (R$ %d) — cada saque contado rende +R$11 da moeda que não cai no chão" % TigelaDoSaque.PRECO_TIGELA
	tigela_saque.disabled = TigelaDoSaque.comprada or Grana.grana < TigelaDoSaque.PRECO_TIGELA
	tigela_saque.pressed.connect(func() -> void:
		TigelaDoSaque.comprar()
		_atualizar())
	_acoes.add_child(tigela_saque)
	var pizarra_bar := Button.new()
	pizarra_bar.text = "PIZARRA DO BAR (R$ %d) — cada rodada servida rende +R$11 de quem confere o preço no quadro" % PizarraDoBar.PRECO_PIZARRA
	pizarra_bar.disabled = PizarraDoBar.comprada or Grana.grana < PizarraDoBar.PRECO_PIZARRA
	pizarra_bar.pressed.connect(func() -> void:
		PizarraDoBar.comprar()
		_atualizar())
	_acoes.add_child(pizarra_bar)
	var faixa_frete := Button.new()
	faixa_frete.text = "FAIXA REFLETIVA DO FRETE (R$ %d) — cada entrega rende +R$11 da carga vista de longe" % FaixaRefletivaDoFrete.PRECO_FAIXA
	faixa_frete.disabled = FaixaRefletivaDoFrete.comprada or Grana.grana < FaixaRefletivaDoFrete.PRECO_FAIXA
	faixa_frete.pressed.connect(func() -> void:
		FaixaRefletivaDoFrete.comprar()
		_atualizar())
	_acoes.add_child(faixa_frete)
	var bandeja_sede := Button.new()
	bandeja_sede.text = "BANDEJA DA SEDE (R$ %d) — cada rodada de servir rende +R$11 do pedido completo na bandeja" % BandejaDaSede.PRECO_BANDEJA
	bandeja_sede.disabled = BandejaDaSede.comprada or Grana.grana < BandejaDaSede.PRECO_BANDEJA
	bandeja_sede.pressed.connect(func() -> void:
		BandejaDaSede.comprar()
		_atualizar())
	_acoes.add_child(bandeja_sede)
	var encosto_taxi := Button.new()
	encosto_taxi.text = "ENCOSTO DO BANCO (R$ %d) — cada corrida rende +R$11 do passageiro confortavel no banco" % EncostoDoBanco.PRECO_ENCOSTO
	encosto_taxi.disabled = EncostoDoBanco.comprada or Grana.grana < EncostoDoBanco.PRECO_ENCOSTO
	encosto_taxi.pressed.connect(func() -> void:
		EncostoDoBanco.comprar()
		_atualizar())
	_acoes.add_child(encosto_taxi)
	var carrinho_feira := Button.new()
	carrinho_feira.text = "CARRINHO DE FEIRA (R$ %d) — cada venda rende +R$11 do cliente que encheu o carrinho" % CarrinhoDeFeira.PRECO_CARRINHO
	carrinho_feira.disabled = CarrinhoDeFeira.comprada or Grana.grana < CarrinhoDeFeira.PRECO_CARRINHO
	carrinho_feira.pressed.connect(func() -> void:
		CarrinhoDeFeira.comprar()
		_atualizar())
	_acoes.add_child(carrinho_feira)
	var prateleira_fiado := Button.new()
	prateleira_fiado.text = "PRATELEIRA DO FIADO (R$ %d) — cada cobrança rende +R$11 do mantimento à vista" % PrateleiraDoFiado.PRECO_PRATELEIRA
	prateleira_fiado.disabled = PrateleiraDoFiado.comprada or Grana.grana < PrateleiraDoFiado.PRECO_PRATELEIRA
	prateleira_fiado.pressed.connect(func() -> void:
		PrateleiraDoFiado.comprar()
		_atualizar())
	_acoes.add_child(prateleira_fiado)
	var ventilador_garagem := Button.new()
	ventilador_garagem.text = "VENTILADOR DA GARAGEM (R$ %d) — cada som instalado rende +R$11 do cliente no frescor" % VentiladorDaGaragem.PRECO_VENTILADOR
	ventilador_garagem.disabled = VentiladorDaGaragem.comprada or Grana.grana < VentiladorDaGaragem.PRECO_VENTILADOR
	ventilador_garagem.pressed.connect(func() -> void:
		VentiladorDaGaragem.comprar()
		_atualizar())
	_acoes.add_child(ventilador_garagem)
	var cortina_baile := Button.new()
	cortina_baile.text = "CORTINA DO BAILE (R$ %d) — cada gelada vendida rende +R$11 de quem pos na foto" % CortinaDoBaile.PRECO_CORTINA
	cortina_baile.disabled = CortinaDoBaile.comprada or Grana.grana < CortinaDoBaile.PRECO_CORTINA
	cortina_baile.pressed.connect(func() -> void:
		CortinaDoBaile.comprar()
		_atualizar())
	_acoes.add_child(cortina_baile)
	var fita_gomada := Button.new()
	fita_gomada.text = "FITA GOMADA (R$ %d) — cada entrega rende +R$11 do pacote que chegou sem abrir" % FitaGomada.PRECO_FITA
	fita_gomada.disabled = FitaGomada.comprada or Grana.grana < FitaGomada.PRECO_FITA
	fita_gomada.pressed.connect(func() -> void:
		FitaGomada.comprar()
		_atualizar())
	_acoes.add_child(fita_gomada)
	var grampeador_mesa := Button.new()
	grampeador_mesa.text = "GRAMPEADOR DA MESA (R$ %d) — cada acordo fechado rende +R$11 da papelada grampeada" % GrampeadorDaMesa.PRECO_GRAMPEADOR
	grampeador_mesa.disabled = GrampeadorDaMesa.comprada or Grana.grana < GrampeadorDaMesa.PRECO_GRAMPEADOR
	grampeador_mesa.pressed.connect(func() -> void:
		GrampeadorDaMesa.comprar()
		_atualizar())
	_acoes.add_child(grampeador_mesa)
	var palete_atacado := Button.new()
	palete_atacado.text = "PALETE DO ATACADO (R$ %d) — cada lote rende +R$11 da mercadoria seca no palete" % PaleteDoAtacado.PRECO_PALETE
	palete_atacado.disabled = PaleteDoAtacado.comprada or Grana.grana < PaleteDoAtacado.PRECO_PALETE
	palete_atacado.pressed.connect(func() -> void:
		PaleteDoAtacado.comprar()
		_atualizar())
	_acoes.add_child(palete_atacado)
	var apontador_boletim := Button.new()
	apontador_boletim.text = "APONTADOR DO BOLETIM (R$ %d) — cada boletim fechado rende +R$11 da conferencia afiada" % ApontadorDoBoletim.PRECO_APONTADOR
	apontador_boletim.disabled = ApontadorDoBoletim.comprada or Grana.grana < ApontadorDoBoletim.PRECO_APONTADOR
	apontador_boletim.pressed.connect(func() -> void:
		ApontadorDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(apontador_boletim)
	var carteirinha_cofre := Button.new()
	carteirinha_cofre.text = "CARTEIRINHA DO COFRE (R$ %d) — cada saque rende +R$11 do sócio que não espera na fila" % CarteirinhaDoCofre.PRECO_CARTEIRINHA
	carteirinha_cofre.disabled = CarteirinhaDoCofre.comprada or Grana.grana < CarteirinhaDoCofre.PRECO_CARTEIRINHA
	carteirinha_cofre.pressed.connect(func() -> void:
		CarteirinhaDoCofre.comprar()
		_atualizar())
	_acoes.add_child(carteirinha_cofre)
	var porta_copos_sede := Button.new()
	porta_copos_sede.text = "PORTA-COPOS DA SEDE (R$ %d) — cada rodada rende +R$11 do copo que nao marca a mesa" % PortaCoposDaSede.PRECO_PORTA_COPOS
	porta_copos_sede.disabled = PortaCoposDaSede.comprada or Grana.grana < PortaCoposDaSede.PRECO_PORTA_COPOS
	porta_copos_sede.pressed.connect(func() -> void:
		PortaCoposDaSede.comprar()
		_atualizar())
	_acoes.add_child(porta_copos_sede)
	var casquinha_bar := Button.new()
	casquinha_bar.text = "CASQUINHA DO BAR (R$ %d) — cada rodada rende +R$11 de quem croque antes do primeiro gole" % CasquinhaDoBar.PRECO_CASQUINHA
	casquinha_bar.disabled = CasquinhaDoBar.comprada or Grana.grana < CasquinhaDoBar.PRECO_CASQUINHA
	casquinha_bar.pressed.connect(func() -> void:
		CasquinhaDoBar.comprar()
		_atualizar())
	_acoes.add_child(casquinha_bar)
	var botao_amendoim_bar := Button.new()
	botao_amendoim_bar.text = "AMENDOIM DO BAR (R$ %d) — cada visita rende +R$11 o potinho de amendoim no balcao do bar salgava a boca e o fregues que salgava pedia outra rodada" % AmendoimDoBar.PRECO_AMENDOIM
	botao_amendoim_bar.disabled = AmendoimDoBar.comprada or Grana.grana < AmendoimDoBar.PRECO_AMENDOIM
	botao_amendoim_bar.pressed.connect(func() -> void:
		AmendoimDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_amendoim_bar)
	var botao_campo_trigo := Button.new()
	botao_campo_trigo.text = "CAMPO DE TRIGO DA VILA (R$ %d) — cada visita rende +R$11 o campo de trigo atras da vila dourava no fim de tarde e a visita parava pra olhar e ficava mais tempo e a prata rendia" % CampoDeTrigoDaVila.PRECO_CAMPO
	botao_campo_trigo.disabled = CampoDeTrigoDaVila.comprada or Grana.grana < CampoDeTrigoDaVila.PRECO_CAMPO
	botao_campo_trigo.pressed.connect(func() -> void:
		CampoDeTrigoDaVila.comprar()
		_atualizar())
	_acoes.add_child(botao_campo_trigo)
	var botao_vento_plantacao := Button.new()
	botao_vento_plantacao.text = "VENTO NA PLANTATION (R$ %d) — cada visita rende +R$11 o vento que passava na plantation fazia o trigo dancar em ondas e a visita parava pra ver as ondas verdes correndo o campo ate a cerca e cada onda rendia prata" % VentoNaPlantation.PRECO_PLANTACAO
	botao_vento_plantacao.disabled = VentoNaPlantation.comprada or Grana.grana < VentoNaPlantation.PRECO_PLANTACAO
	botao_vento_plantacao.pressed.connect(func() -> void:
		VentoNaPlantation.comprar()
		_atualizar())
	_acoes.add_child(botao_vento_plantacao)
	var botao_por_do_sol := Button.new()
	botao_por_do_sol.text = "POR DO SOL DA VILA (R$ %d) — cada visita rende +R$11 o por do sol da vila pintava o ceu de dourado e a visita que chegava nessa hora ficava mais tempo na esquina e a prata rendia" % DouradoDaVila.PRECO_SOL
	botao_por_do_sol.disabled = DouradoDaVila.comprada or Grana.grana < DouradoDaVila.PRECO_SOL
	botao_por_do_sol.pressed.connect(func() -> void:
		DouradoDaVila.comprar()
		_atualizar())
	_acoes.add_child(botao_por_do_sol)
	var botao_posfx := Button.new()
	botao_posfx.text = "BRILHO DE CINEMA DA VILA (R$ %d) — cada visita rende +R$11 o brilho da vila a noite deixava a rua com cara de cinema e a visita ficava mais tempo e a prata rendia" % PosFxTela.PRECO_POST
	botao_posfx.disabled = PosFxTela.comprada or Grana.grana < PosFxTela.PRECO_POST
	botao_posfx.pressed.connect(func() -> void:
		PosFxTela.comprar()
		_atualizar())
	_acoes.add_child(botao_posfx)
	var cinta_frete := Button.new()
	cinta_frete.text = "CINTA DA CARGA DO FRETE (R$ %d) — cada corrida rende +R$11 da carga que nao danca na lombada" % CintaDaCargaDoFrete.PRECO_CINTA
	cinta_frete.disabled = CintaDaCargaDoFrete.comprada or Grana.grana < CintaDaCargaDoFrete.PRECO_CINTA
	cinta_frete.pressed.connect(func() -> void:
		CintaDaCargaDoFrete.comprar()
		_atualizar())
	_acoes.add_child(cinta_frete)
	var tecido_taxi := Button.new()
	tecido_taxi.text = "TECIDO DO TETO DO TAXI (R$ %d) — cada corrida rende +R$11 de quem olha pra cima e aprova" % TecidoDoTetoDoTaxi.PRECO_TECIDO
	tecido_taxi.disabled = TecidoDoTetoDoTaxi.comprada or Grana.grana < TecidoDoTetoDoTaxi.PRECO_TECIDO
	tecido_taxi.pressed.connect(func() -> void:
		TecidoDoTetoDoTaxi.comprar()
		_atualizar())
	_acoes.add_child(tecido_taxi)
	var balanca_digital := Button.new()
	balanca_digital.text = "BALANCA DIGITAL DO MERCADO (R$ %d) — cada compra rende +R$11 de quem confia no numero iluminado" % BalancaDigitalDoMercado.PRECO_BALANCA_DIGITAL
	balanca_digital.disabled = BalancaDigitalDoMercado.comprada or Grana.grana < BalancaDigitalDoMercado.PRECO_BALANCA_DIGITAL
	balanca_digital.pressed.connect(func() -> void:
		BalancaDigitalDoMercado.comprar()
		_atualizar())
	_acoes.add_child(balanca_digital)
	var sineta_fiado := Button.new()
	sineta_fiado.text = "SINETA DO FIADO (R$ %d) — cada cobranca rende +R$11 do fregues que chegou pra pagar" % SinetaDoFiado.PRECO_SINETA
	sineta_fiado.disabled = SinetaDoFiado.comprada or Grana.grana < SinetaDoFiado.PRECO_SINETA
	sineta_fiado.pressed.connect(func() -> void:
		SinetaDoFiado.comprar()
		_atualizar())
	_acoes.add_child(sineta_fiado)
	var mangueira_garagem := Button.new()
	mangueira_garagem.text = "MANGUEIRA DA GARAGEM (R$ %d) — cada lavagem rende +R$11 do carro enxaguado sem ponto de poeira" % MangueiraDaGaragem.PRECO_MANGUEIRA
	mangueira_garagem.disabled = MangueiraDaGaragem.comprada or Grana.grana < MangueiraDaGaragem.PRECO_MANGUEIRA
	mangueira_garagem.pressed.connect(func() -> void:
		MangueiraDaGaragem.comprar()
		_atualizar())
	_acoes.add_child(mangueira_garagem)
	var estroboscopio_baile := Button.new()
	estroboscopio_baile.text = "ESTROBOSCOPIO DO BAILE (R$ %d) — cada pista rende +R$11 de quem danca dentro do flash" % EstroboscopioDoBaile.PRECO_ESTROBOSCOPIO
	estroboscopio_baile.disabled = EstroboscopioDoBaile.comprada or Grana.grana < EstroboscopioDoBaile.PRECO_ESTROBOSCOPIO
	estroboscopio_baile.pressed.connect(func() -> void:
		EstroboscopioDoBaile.comprar()
		_atualizar())
	_acoes.add_child(estroboscopio_baile)
	var fita_metrica := Button.new()
	fita_metrica.text = "FITA METRICA DA ENCOMENDA (R$ %d) — cada pacote rende +R$11 da medida que nao erra um centimetro" % FitaMetricaDaEncomenda.PRECO_FITA_METRICA
	fita_metrica.disabled = FitaMetricaDaEncomenda.comprada or Grana.grana < FitaMetricaDaEncomenda.PRECO_FITA_METRICA
	fita_metrica.pressed.connect(func() -> void:
		FitaMetricaDaEncomenda.comprar()
		_atualizar())
	_acoes.add_child(fita_metrica)
	var etiqueteira_contratos := Button.new()
	etiqueteira_contratos.text = "ETIQUETEIRA DOS CONTRATOS (R$ %d) — cada assinatura rende +R$11 do papel que ninguem troca de mao" % EtiqueteiraDosContratos.PRECO_ETIQUETEIRA
	etiqueteira_contratos.disabled = EtiqueteiraDosContratos.comprada or Grana.grana < EtiqueteiraDosContratos.PRECO_ETIQUETEIRA
	etiqueteira_contratos.pressed.connect(func() -> void:
		EtiqueteiraDosContratos.comprar()
		_atualizar())
	_acoes.add_child(etiqueteira_contratos)
	var bandeja_gondola := Button.new()
	bandeja_gondola.text = "BANDEJA DE GONDOLA DO ATACADO (R$ %d) — cada reposicao rende +R$11 da gondola sempre cheia" % BandejaDeGondolaDoAtacado.PRECO_BANDEJA_GONDOLA
	bandeja_gondola.disabled = BandejaDeGondolaDoAtacado.comprada or Grana.grana < BandejaDeGondolaDoAtacado.PRECO_BANDEJA_GONDOLA
	bandeja_gondola.pressed.connect(func() -> void:
		BandejaDeGondolaDoAtacado.comprar()
		_atualizar())
	_acoes.add_child(bandeja_gondola)
	var fichario_boletim := Button.new()
	fichario_boletim.text = "FICHARIO DO BOLETIM (R$ %d) — cada conta fechada rende +R$11 da papelada que nunca se perde" % FicharioDoBoletim.PRECO_FICHARIO
	fichario_boletim.disabled = FicharioDoBoletim.comprada or Grana.grana < FicharioDoBoletim.PRECO_FICHARIO
	fichario_boletim.pressed.connect(func() -> void:
		FicharioDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(fichario_boletim)
	var estante_adega := Button.new()
	estante_adega.text = "ESTANTE DA ADEGA (R$ %d) — cada garrafa servida rende +R$11 da degustacao no ponto" % EstanteDaAdega.PRECO_ESTANTE
	estante_adega.disabled = EstanteDaAdega.comprada or Grana.grana < EstanteDaAdega.PRECO_ESTANTE
	estante_adega.pressed.connect(func() -> void:
		EstanteDaAdega.comprar()
		_atualizar())
	_acoes.add_child(estante_adega)
	var lampada_placa := Button.new()
	lampada_placa.text = "LAMPADA DA PLACA (R$ %d) — cada placa pintada rende +R$11 do recado que da pra ler ate de busao" % LampadaDaPlaca.PRECO_LAMPADA
	lampada_placa.disabled = LampadaDaPlaca.comprada or Grana.grana < LampadaDaPlaca.PRECO_LAMPADA
	lampada_placa.pressed.connect(func() -> void:
		LampadaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(lampada_placa)
	var filtro_oleo := Button.new()
	filtro_oleo.text = "FILTRO DO OLEO (R$ %d) — cada troca rende +R$11 do motor que ronrona" % FiltroDoOleo.PRECO_FILTRO
	filtro_oleo.disabled = FiltroDoOleo.comprada or Grana.grana < FiltroDoOleo.PRECO_FILTRO
	filtro_oleo.pressed.connect(func() -> void:
		FiltroDoOleo.comprar()
		_atualizar())
	_acoes.add_child(filtro_oleo)
	var lanterna_seguro := Button.new()
	lanterna_seguro.text = "LANTERNA DO SEGURO (R$ %d) — cada apolice fechada rende +R$11 do cliente socorrido a tempo" % LanternaDoSeguro.PRECO_LANTERNA
	lanterna_seguro.disabled = LanternaDoSeguro.comprada or Grana.grana < LanternaDoSeguro.PRECO_LANTERNA
	lanterna_seguro.pressed.connect(func() -> void:
		LanternaDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(lanterna_seguro)
	var trevo_sorte := Button.new()
	trevo_sorte.text = "TREVO DA SORTE (R$ %d) — cada sorteio rende +R$11 do azar que o trevo afasta" % TrevoDaSorte.PRECO_TREVO
	trevo_sorte.disabled = TrevoDaSorte.comprada or Grana.grana < TrevoDaSorte.PRECO_TREVO
	trevo_sorte.pressed.connect(func() -> void:
		TrevoDaSorte.comprar()
		_atualizar())
	_acoes.add_child(trevo_sorte)
	var almofada_sala := Button.new()
	almofada_sala.text = "ALMOFADA DA SALA (R$ %d) — cada visita rende +R$11 do sofá convidativo" % AlmofadaDaSala.PRECO_ALMOFADA
	almofada_sala.disabled = AlmofadaDaSala.comprada or Grana.grana < AlmofadaDaSala.PRECO_ALMOFADA
	almofada_sala.pressed.connect(func() -> void:
		AlmofadaDaSala.comprar()
		_atualizar())
	_acoes.add_child(almofada_sala)
	var luminaria_evento := Button.new()
	luminaria_evento.text = "LUMINARIA DO EVENTO (R$ %d) — cada saida rende +R$11 da despedida bem iluminada" % LuminariaDoEvento.PRECO_LUMINARIA
	luminaria_evento.disabled = LuminariaDoEvento.comprada or Grana.grana < LuminariaDoEvento.PRECO_LUMINARIA
	luminaria_evento.pressed.connect(func() -> void:
		LuminariaDoEvento.comprar()
		_atualizar())
	_acoes.add_child(luminaria_evento)
	var gaveta_rifa := Button.new()
	gaveta_rifa.text = "GAVETA DA RIFA (R$ %d) — cada rifa sorteada rende +R$11 dos bilhetes arquivados" % GavetaDaRifa.PRECO_GAVETA
	gaveta_rifa.disabled = GavetaDaRifa.comprada or Grana.grana < GavetaDaRifa.PRECO_GAVETA
	gaveta_rifa.pressed.connect(func() -> void:
		GavetaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(gaveta_rifa)
	var cachimbo_chefao := Button.new()
	cachimbo_chefao.text = "CACHIMBO DO CHEFAO (R$ %d) — cada entrega rende +R$11 da decisão fumegante" % CachimboDoChefao.PRECO_CACHIMBO
	cachimbo_chefao.disabled = CachimboDoChefao.comprada or Grana.grana < CachimboDoChefao.PRECO_CACHIMBO
	cachimbo_chefao.pressed.connect(func() -> void:
		CachimboDoChefao.comprar()
		_atualizar())
	_acoes.add_child(cachimbo_chefao)
	var caixa_som_banca := Button.new()
	caixa_som_banca.text = "CAIXA SOM DA BANCA (R$ %d) — cada conversa rende +R$11 da prosa animada" % CaixaSomDaBanca.PRECO_CAIXA_SOM
	caixa_som_banca.disabled = CaixaSomDaBanca.comprada or Grana.grana < CaixaSomDaBanca.PRECO_CAIXA_SOM
	caixa_som_banca.pressed.connect(func() -> void:
		CaixaSomDaBanca.comprar()
		_atualizar())
	_acoes.add_child(caixa_som_banca)
	var espantalho_quintal := Button.new()
	espantalho_quintal.text = "ESPANTALHO DO QUINTAL (R$ %d) — cada colheita rende +R$11 do passarinho que respeita a horta" % EspantalhoDoQuintal.PRECO_ESPANTALHO
	espantalho_quintal.disabled = EspantalhoDoQuintal.comprada or Grana.grana < EspantalhoDoQuintal.PRECO_ESPANTALHO
	espantalho_quintal.pressed.connect(func() -> void:
		EspantalhoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(espantalho_quintal)
	var balde_zelador := Button.new()
	balde_zelador.text = "BALDE DO ZELADOR (R$ %d) — cada ronda rende +R$11 do corredor que ficou seco" % BaldeDoZelador.PRECO_BALDE
	balde_zelador.disabled = BaldeDoZelador.comprada or Grana.grana < BaldeDoZelador.PRECO_BALDE
	balde_zelador.pressed.connect(func() -> void:
		BaldeDoZelador.comprar()
		_atualizar())
	_acoes.add_child(balde_zelador)
	var banco_esquina := Button.new()
	banco_esquina.text = "BANCO DA ESQUINA (R$ %d) — cada conversa rende +R$11 do vizinho que ficou batendo papo" % BancoDaEsquina.PRECO_BANCO
	banco_esquina.disabled = BancoDaEsquina.comprada or Grana.grana < BancoDaEsquina.PRECO_BANCO
	banco_esquina.pressed.connect(func() -> void:
		BancoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(banco_esquina)
	var fita_virada := Button.new()
	fita_virada.text = "FITA DA VIRADA (R$ %d) — cada virada rende +R$11 do vizinho que elogiou o laço" % FitaDaVirada.PRECO_FITA
	fita_virada.disabled = FitaDaVirada.comprada or Grana.grana < FitaDaVirada.PRECO_FITA
	fita_virada.pressed.connect(func() -> void:
		FitaDaVirada.comprar()
		_atualizar())
	_acoes.add_child(fita_virada)
	var coador_sede := Button.new()
	coador_sede.text = "COADOR DA SEDE (R$ %d) — cada cafezinho rende +R$11 do freguês que tomou café sem pó" % CoadorDaSede.PRECO_COADOR
	coador_sede.disabled = CoadorDaSede.comprada or Grana.grana < CoadorDaSede.PRECO_COADOR
	coador_sede.pressed.connect(func() -> void:
		CoadorDaSede.comprar()
		_atualizar())
	_acoes.add_child(coador_sede)
	var caneta_boletim := Button.new()
	caneta_boletim.text = "CANETA DO BOLETIM (R$ %d) — cada conferência rende +R$11 da letra que não rabiscou" % CanetaDoBoletim.PRECO_CANETA
	caneta_boletim.disabled = CanetaDoBoletim.comprada or Grana.grana < CanetaDoBoletim.PRECO_CANETA
	caneta_boletim.pressed.connect(func() -> void:
		CanetaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(caneta_boletim)
	var taca_adega := Button.new()
	taca_adega.text = "TAÇA DA ADEGA (R$ %d) — cada degustação rende +R$11 da dose servida sem derramar" % TacaDaAdega.PRECO_TACA
	taca_adega.disabled = TacaDaAdega.comprada or Grana.grana < TacaDaAdega.PRECO_TACA
	taca_adega.pressed.connect(func() -> void:
		TacaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(taca_adega)
	var pregos_placa := Button.new()
	pregos_placa.text = "PREGOS DA PLACA (R$ %d) — cada recado rende +R$11 da placa que não entorta com vento" % PregosDaPlaca.PRECO_PREGOS
	pregos_placa.disabled = PregosDaPlaca.comprada or Grana.grana < PregosDaPlaca.PRECO_PREGOS
	pregos_placa.pressed.connect(func() -> void:
		PregosDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(pregos_placa)
	var vareta_oleo := Button.new()
	vareta_oleo.text = "VARETA DO ÓLEO (R$ %d) — cada revisão rende +R$11 do óleo na medida certa" % VaretaDoOleo.PRECO_VARETA
	vareta_oleo.disabled = VaretaDoOleo.comprada or Grana.grana < VaretaDoOleo.PRECO_VARETA
	vareta_oleo.pressed.connect(func() -> void:
		VaretaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(vareta_oleo)
	var funil_oleo := Button.new()
	funil_oleo.text = "FUNIL DO ÓLEO (R$ %d) — cada revisão rende +R$11 do óleo sem desperdício" % FunilDoOleo.PRECO_FUNIL
	funil_oleo.disabled = FunilDoOleo.comprada or Grana.grana < FunilDoOleo.PRECO_FUNIL
	funil_oleo.pressed.connect(func() -> void:
		FunilDoOleo.comprar()
		_atualizar())
	_acoes.add_child(funil_oleo)
	var peneira_oleo := Button.new()
	peneira_oleo.text = "PENEIRA DO ÓLEO (R$ %d) — cada revisão rende +R$11 da reciclagem limpa do óleo coado" % PeneiraDoOleo.PRECO_PENEIRA
	peneira_oleo.disabled = PeneiraDoOleo.comprada or Grana.grana < PeneiraDoOleo.PRECO_PENEIRA
	peneira_oleo.pressed.connect(func() -> void:
		PeneiraDoOleo.comprar()
		_atualizar())
	_acoes.add_child(peneira_oleo)
	var coador_oleo := Button.new()
	coador_oleo.text = "COADOR DO ÓLEO (R$ %d) — cada revisão rende +R$11 da troca que ninguém percebe que foi feita" % CoadorDoOleo.PRECO_COADOR
	coador_oleo.disabled = CoadorDoOleo.comprada or Grana.grana < CoadorDoOleo.PRECO_COADOR
	coador_oleo.pressed.connect(func() -> void:
		CoadorDoOleo.comprar()
		_atualizar())
	_acoes.add_child(coador_oleo)
	var balde_oleo := Button.new()
	balde_oleo.text = "BALDE DO ÓLEO (R$ %d) — cada visita rende +R$11 do motor que nunca trava" % BaldeDoOleo.PRECO_BALDE
	balde_oleo.disabled = BaldeDoOleo.comprada or Grana.grana < BaldeDoOleo.PRECO_BALDE
	balde_oleo.pressed.connect(func() -> void:
		BaldeDoOleo.comprar()
		_atualizar())
	_acoes.add_child(balde_oleo)
	var borra_oleo := Button.new()
	borra_oleo.text = "BORRA DO ÓLEO (R$ %d) — cada visita rende +R$11 do motor que fica liso como seda" % BorraDoOleo.PRECO_BORRA
	borra_oleo.disabled = BorraDoOleo.comprada or Grana.grana < BorraDoOleo.PRECO_BORRA
	borra_oleo.pressed.connect(func() -> void:
		BorraDoOleo.comprar()
		_atualizar())
	_acoes.add_child(borra_oleo)
	var bico_oleo := Button.new()
	bico_oleo.text = "BICO DO OLEO (R$ %d) — cada visita rende +R$11 o bico que nao deixava escorrer uma gota" % BicoDoOleo.PRECO_BICO
	bico_oleo.disabled = BicoDoOleo.comprada or Grana.grana < BicoDoOleo.PRECO_BICO
	bico_oleo.pressed.connect(func() -> void:
		BicoDoOleo.comprar()
		_atualizar())
	_acoes.add_child(bico_oleo)
	var pano_oleo := Button.new()
	pano_oleo.text = "PANO DO OLEO (R$ %d) — cada visita rende +R$11 o pano que limpava a mao antes do lanche" % PanoDoOleo.PRECO_PANO
	pano_oleo.disabled = PanoDoOleo.comprada or Grana.grana < PanoDoOleo.PRECO_PANO
	pano_oleo.pressed.connect(func() -> void:
		PanoDoOleo.comprar()
		_atualizar())
	_acoes.add_child(pano_oleo)
	var tampa_oleo := Button.new()
	tampa_oleo.text = "TAMPA DO OLEO (R$ %d) — cada visita rende +R$11 a tampa que nunca deixou o po entrar" % TampaDoOleo.PRECO_TAMPA
	tampa_oleo.disabled = TampaDoOleo.comprada or Grana.grana < TampaDoOleo.PRECO_TAMPA
	tampa_oleo.pressed.connect(func() -> void:
		TampaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(tampa_oleo)
	var sifao_oleo := Button.new()
	sifao_oleo.text = "SIFAO DO OLEO (R$ %d) — cada visita rende +R$11 o sifao que escondia a sujeira de todo mundo" % SifaoDoOleo.PRECO_SIFAO
	sifao_oleo.disabled = SifaoDoOleo.comprada or Grana.grana < SifaoDoOleo.PRECO_SIFAO
	sifao_oleo.pressed.connect(func() -> void:
		SifaoDoOleo.comprar()
		_atualizar())
	_acoes.add_child(sifao_oleo)
	var guarda_chuva_seguro := Button.new()
	guarda_chuva_seguro.text = "GUARDA-CHUVA DO SEGURO (R$ %d) — cada apólice rende +R$11 do cliente que ficou sequinho na chuva" % GuardaChuvaDoSeguro.PRECO_GUARDA_CHUVA
	guarda_chuva_seguro.disabled = GuardaChuvaDoSeguro.comprada or Grana.grana < GuardaChuvaDoSeguro.PRECO_GUARDA_CHUVA
	guarda_chuva_seguro.pressed.connect(func() -> void:
		GuardaChuvaDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(guarda_chuva_seguro)
	var vistoria_seguro := Button.new()
	vistoria_seguro.text = "VISTORIA DO SEGURO (R$ %d) — cada apólice rende +R$11 da papelada aprovada de primeira" % VistoriaDoSeguro.PRECO_VISTORIA
	vistoria_seguro.disabled = VistoriaDoSeguro.comprada or Grana.grana < VistoriaDoSeguro.PRECO_VISTORIA
	vistoria_seguro.pressed.connect(func() -> void:
		VistoriaDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(vistoria_seguro)
	var guincho_seguro := Button.new()
	guincho_seguro.text = "GUINCHO DO SEGURO (R$ %d) — cada apólice rende +R$11 do reboque sem sufoco na chuva" % GuinchoDoSeguro.PRECO_GUINCHO
	guincho_seguro.disabled = GuinchoDoSeguro.comprada or Grana.grana < GuinchoDoSeguro.PRECO_GUINCHO
	guincho_seguro.pressed.connect(func() -> void:
		GuinchoDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(guincho_seguro)
	var apolice_seguro := Button.new()
	apolice_seguro.text = "APÓLICE DO SEGURO (R$ %d) — cada apólice rende +R$11 da tranquilidade de assinar sem ler as letras miúdas" % ApoliceDoSeguro.PRECO_APOLICE
	apolice_seguro.disabled = ApoliceDoSeguro.comprada or Grana.grana < ApoliceDoSeguro.PRECO_APOLICE
	apolice_seguro.pressed.connect(func() -> void:
		ApoliceDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(apolice_seguro)
	var frigideira_seguro := Button.new()
	frigideira_seguro.text = "FRIGIDEIRA DO SEGURO (R$ %d) — cada visita rende +R$11 do ovo que sempre vira" % FrigideiraDoSeguro.PRECO_FRIGIDEIRA
	frigideira_seguro.disabled = FrigideiraDoSeguro.comprada or Grana.grana < FrigideiraDoSeguro.PRECO_FRIGIDEIRA
	frigideira_seguro.pressed.connect(func() -> void:
		FrigideiraDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(frigideira_seguro)
	var boleto_seguro := Button.new()
	boleto_seguro.text = "BOLETO DO SEGURO (R$ %d) — cada visita rende +R$11 da apolice que nunca deixa a mae na mao" % BoletoDoSeguro.PRECO_BOLETO
	boleto_seguro.disabled = BoletoDoSeguro.comprada or Grana.grana < BoletoDoSeguro.PRECO_BOLETO
	boleto_seguro.pressed.connect(func() -> void:
		BoletoDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(boleto_seguro)
	var chinelo_seguro := Button.new()
	chinelo_seguro.text = "CHINELO DO SEGURO (R$ %d) — cada visita rende +R$11 o chinelo de reserva do porta-malas" % ChineloDoSeguro.PRECO_CHINELO
	chinelo_seguro.disabled = ChineloDoSeguro.comprada or Grana.grana < ChineloDoSeguro.PRECO_CHINELO
	chinelo_seguro.pressed.connect(func() -> void:
		ChineloDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(chinelo_seguro)
	var triangulo_seguro := Button.new()
	triangulo_seguro.text = "TRIANGULO DO SEGURO (R$ %d) — cada visita rende +R$11 o triangulo que avisava antes do risco" % TrianguloDoSeguro.PRECO_TRIANGULO
	triangulo_seguro.disabled = TrianguloDoSeguro.comprada or Grana.grana < TrianguloDoSeguro.PRECO_TRIANGULO
	triangulo_seguro.pressed.connect(func() -> void:
		TrianguloDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(triangulo_seguro)
	var step_seguro := Button.new()
	step_seguro.text = "STEP DO SEGURO (R$ %d) — cada visita rende +R$11 o step que carregava a viagem inteira" % StepDoSeguro.PRECO_STEP
	step_seguro.disabled = StepDoSeguro.comprada or Grana.grana < StepDoSeguro.PRECO_STEP
	step_seguro.pressed.connect(func() -> void:
		StepDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(step_seguro)
	var cinto_seguro := Button.new()
	cinto_seguro.text = "CINTO DO SEGURO (R$ %d) — cada visita rende +R$11 o cinto que estalava antes de qualquer susto" % CintoDoSeguro.PRECO_CINTO
	cinto_seguro.disabled = CintoDoSeguro.comprada or Grana.grana < CintoDoSeguro.PRECO_CINTO
	cinto_seguro.pressed.connect(func() -> void:
		CintoDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(cinto_seguro)
	var ferradura_sorte := Button.new()
	ferradura_sorte.text = "FERRADURA DA SORTE (R$ %d) — cada rodada rende +R$11 do azar que escorregou pela fresta" % FerraduraDaSorte.PRECO_FERRADURA
	ferradura_sorte.disabled = FerraduraDaSorte.comprada or Grana.grana < FerraduraDaSorte.PRECO_FERRADURA
	ferradura_sorte.pressed.connect(func() -> void:
		FerraduraDaSorte.comprar()
		_atualizar())
	_acoes.add_child(ferradura_sorte)
	var moeda_sorte := Button.new()
	moeda_sorte.text = "MOEDA DA SORTE (R$ %d) — cada rodada rende +R$11 do azar que desistiu na porta" % MoedaDaSorte.PRECO_MOEDA
	moeda_sorte.disabled = MoedaDaSorte.comprada or Grana.grana < MoedaDaSorte.PRECO_MOEDA
	moeda_sorte.pressed.connect(func() -> void:
		MoedaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(moeda_sorte)
	var dado_sorte := Button.new()
	dado_sorte.text = "DADO DA SORTE (R$ %d) — cada visita rende +R$11 da aposta na quina do número" % DadoDaSorte.PRECO_DADO
	dado_sorte.disabled = DadoDaSorte.comprada or Grana.grana < DadoDaSorte.PRECO_DADO
	dado_sorte.pressed.connect(func() -> void:
		DadoDaSorte.comprar()
		_atualizar())
	_acoes.add_child(dado_sorte)
	var amuleto_sorte := Button.new()
	amuleto_sorte.text = "AMULETO DA SORTE (R$ %d) — cada visita rende +R$11 da proteção que fica na carteira" % AmuletoDoSorte.PRECO_AMULETO
	amuleto_sorte.disabled = AmuletoDoSorte.comprada or Grana.grana < AmuletoDoSorte.PRECO_AMULETO
	amuleto_sorte.pressed.connect(func() -> void:
		AmuletoDoSorte.comprar()
		_atualizar())
	_acoes.add_child(amuleto_sorte)
	var chaveiro_sorte := Button.new()
	chaveiro_sorte.text = "CHAVEIRO DA SORTE (R$ %d) — cada visita rende +R$11 da chave que nunca perde" % ChaveiroDaSorte.PRECO_CHAVEIRO
	chaveiro_sorte.disabled = ChaveiroDaSorte.comprada or Grana.grana < ChaveiroDaSorte.PRECO_CHAVEIRO
	chaveiro_sorte.pressed.connect(func() -> void:
		ChaveiroDaSorte.comprar()
		_atualizar())
	_acoes.add_child(chaveiro_sorte)
	var patu_sorte := Button.new()
	patu_sorte.text = "PATUÁ DA SORTE (R$ %d) — cada visita rende +R$11 do acerto que ninguém explica como" % PatuDaSorte.PRECO_PATU
	patu_sorte.disabled = PatuDaSorte.comprada or Grana.grana < PatuDaSorte.PRECO_PATU
	patu_sorte.pressed.connect(func() -> void:
		PatuDaSorte.comprar()
		_atualizar())
	_acoes.add_child(patu_sorte)
	var ficha_sorte := Button.new()
	ficha_sorte.text = "FICHA DA SORTE (R$ %d) — cada visita rende +R$11 a ficha que o bingo guardou de lado" % FichaDaSorte.PRECO_FICHA
	ficha_sorte.disabled = FichaDaSorte.comprada or Grana.grana < FichaDaSorte.PRECO_FICHA
	ficha_sorte.pressed.connect(func() -> void:
		FichaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(ficha_sorte)
	var coelho_sorte := Button.new()
	coelho_sorte.text = "COELHO DA SORTE (R$ %d) — cada visita rende +R$11 o coelho que saia do chapeu na hora certa" % CoelhoDaSorte.PRECO_COELHO
	coelho_sorte.disabled = CoelhoDaSorte.comprada or Grana.grana < CoelhoDaSorte.PRECO_COELHO
	coelho_sorte.pressed.connect(func() -> void:
		CoelhoDaSorte.comprar()
		_atualizar())
	_acoes.add_child(coelho_sorte)
	var fumaca_sorte := Button.new()
	fumaca_sorte.text = "FUMACA DA SORTE (R$ %d) — cada visita rende +R$11 a fumaca que sumia com a aposta ruim" % FumacaDaSorte.PRECO_FUMACA
	fumaca_sorte.disabled = FumacaDaSorte.comprada or Grana.grana < FumacaDaSorte.PRECO_FUMACA
	fumaca_sorte.pressed.connect(func() -> void:
		FumacaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(fumaca_sorte)
	var carta_sorte := Button.new()
	carta_sorte.text = "CARTA DA SORTE (R$ %d) — cada visita rende +R$11 a carta que virava o jogo na ultima mao" % CartaDaSorte.PRECO_CARTA
	carta_sorte.disabled = CartaDaSorte.comprada or Grana.grana < CartaDaSorte.PRECO_CARTA
	carta_sorte.pressed.connect(func() -> void:
		CartaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(carta_sorte)
	var cortina_sala := Button.new()
	cortina_sala.text = "CORTINA DA SALA (R$ %d) — cada visita rende +R$11 da conversa na penumbra do veludo" % CortinaDaSala.PRECO_CORTINA
	cortina_sala.disabled = CortinaDaSala.comprada or Grana.grana < CortinaDaSala.PRECO_CORTINA
	cortina_sala.pressed.connect(func() -> void:
		CortinaDaSala.comprar()
		_atualizar())
	_acoes.add_child(cortina_sala)
	var lustre_vip := Button.new()
	lustre_vip.text = "LUSTRE DO VIP (R$ %d) — cada visita rende +R$11 do brilho de festa no teto" % LustreDoVip.PRECO_LUSTRE
	lustre_vip.disabled = LustreDoVip.comprada or Grana.grana < LustreDoVip.PRECO_LUSTRE
	lustre_vip.pressed.connect(func() -> void:
		LustreDoVip.comprar()
		_atualizar())
	_acoes.add_child(lustre_vip)
	var toalha_vip := Button.new()
	toalha_vip.text = "TOALHA DO VIP (R$ %d) — cada visita rende +R$11 do punho do fregues na mesa de veludo" % ToalhaDoVip.PRECO_TOALHA
	toalha_vip.disabled = ToalhaDoVip.comprada or Grana.grana < ToalhaDoVip.PRECO_TOALHA
	toalha_vip.pressed.connect(func() -> void:
		ToalhaDoVip.comprar()
		_atualizar())
	_acoes.add_child(toalha_vip)
	var cordao_vip := Button.new()
	cordao_vip.text = "CORDÃO DO VIP (R$ %d) — cada visita rende +R$11 do prestígio que pesa no pescoço" % CordaoDoVip.PRECOCORDAO
	cordao_vip.disabled = CordaoDoVip.comprada or Grana.grana < CordaoDoVip.PRECOCORDAO
	cordao_vip.pressed.connect(func() -> void:
		CordaoDoVip.comprar()
		_atualizar())
	_acoes.add_child(cordao_vip)
	var sanduiche_vip := Button.new()
	sanduiche_vip.text = "SANDUÍCHE DO VIP (R$ %d) — cada visita rende +R$11 do combo que chegava inteiro" % SanduicheDoVip.PRECO_SANDUICHE
	sanduiche_vip.disabled = SanduicheDoVip.comprada or Grana.grana < SanduicheDoVip.PRECO_SANDUICHE
	sanduiche_vip.pressed.connect(func() -> void:
		SanduicheDoVip.comprar()
		_atualizar())
	_acoes.add_child(sanduiche_vip)
	var refri_vip := Button.new()
	refri_vip.text = "REFRI DO VIP (R$ %d) — cada visita rende +R$11 do copo que suava na mesa do VIP" % RefriDoVip.PRECO_REFRI
	refri_vip.disabled = RefriDoVip.comprada or Grana.grana < RefriDoVip.PRECO_REFRI
	refri_vip.pressed.connect(func() -> void:
		RefriDoVip.comprar()
		_atualizar())
	_acoes.add_child(refri_vip)
	var gelo_vip := Button.new()
	gelo_vip.text = "GELO DO VIP (R$ %d) — cada visita rende +R$11 o gelo que nunca acabava na taça" % GeloDoVip.PRECO_GELO
	gelo_vip.disabled = GeloDoVip.comprada or Grana.grana < GeloDoVip.PRECO_GELO
	gelo_vip.pressed.connect(func() -> void:
		GeloDoVip.comprar()
		_atualizar())
	_acoes.add_child(gelo_vip)
	var canudo_vip := Button.new()
	canudo_vip.text = "CANUDO DO VIP (R$ %d) — cada visita rende +R$11 o canudo que dobrava a estrategia da mesa" % CanudoDoVip.PRECO_CANUDO
	canudo_vip.disabled = CanudoDoVip.comprada or Grana.grana < CanudoDoVip.PRECO_CANUDO
	canudo_vip.pressed.connect(func() -> void:
		CanudoDoVip.comprar()
		_atualizar())
	_acoes.add_child(canudo_vip)
	var prato_vip := Button.new()
	prato_vip.text = "PRATO DO VIP (R$ %d) — cada visita rende +R$11 o prato que chegava sem ninguem pedir" % PratoDoVip.PRECO_PRATO
	prato_vip.disabled = PratoDoVip.comprada or Grana.grana < PratoDoVip.PRECO_PRATO
	prato_vip.pressed.connect(func() -> void:
		PratoDoVip.comprar()
		_atualizar())
	_acoes.add_child(prato_vip)
	var sobremesa_vip := Button.new()
	sobremesa_vip.text = "SOBREMESA DO VIP (R$ %d) — cada visita rende +R$11 a sobremesa que vinha de brinde" % SobremesaDoVip.PRECO_SOBREMESA
	sobremesa_vip.disabled = SobremesaDoVip.comprada or Grana.grana < SobremesaDoVip.PRECO_SOBREMESA
	sobremesa_vip.pressed.connect(func() -> void:
		SobremesaDoVip.comprar()
		_atualizar())
	_acoes.add_child(sobremesa_vip)
	var balao_evento := Button.new()
	balao_evento.text = "BALAO DO EVENTO (R$ %d) — cada visita rende +R$11 da alegria do convidado lembrancado" % BalaoDoEvento.PRECO_BALAO
	balao_evento.disabled = BalaoDoEvento.comprada or Grana.grana < BalaoDoEvento.PRECO_BALAO
	balao_evento.pressed.connect(func() -> void:
		BalaoDoEvento.comprar()
		_atualizar())
	_acoes.add_child(balao_evento)
	var confete_evento := Button.new()
	confete_evento.text = "CONFETE DO EVENTO (R$ %d) — cada visita rende +R$11 da chuva de papel no fim da festa" % ConfeteDoEvento.PRECO_CONFETE
	confete_evento.disabled = ConfeteDoEvento.comprada or Grana.grana < ConfeteDoEvento.PRECO_CONFETE
	confete_evento.pressed.connect(func() -> void:
		ConfeteDoEvento.comprar()
		_atualizar())
	_acoes.add_child(confete_evento)
	var serpentina_evento := Button.new()
	serpentina_evento.text = "SERPENTINA DO EVENTO (R$ %d) — cada visita rende +R$11 da trilha colorida no chão" % SerpentinaDoEvento.PRECO_SERPENTINA
	serpentina_evento.disabled = SerpentinaDoEvento.comprada or Grana.grana < SerpentinaDoEvento.PRECO_SERPENTINA
	serpentina_evento.pressed.connect(func() -> void:
		SerpentinaDoEvento.comprar()
		_atualizar())
	_acoes.add_child(serpentina_evento)
	var confete_festa := Button.new()
	confete_festa.text = "CONFETE DA FESTA (R$ %d) — cada visita rende +R$11 do brilho que cai do teto" % ConfeteDaFesta.PRECO_CONFETE
	confete_festa.disabled = ConfeteDaFesta.comprada or Grana.grana < ConfeteDaFesta.PRECO_CONFETE
	confete_festa.pressed.connect(func() -> void:
		ConfeteDaFesta.comprar()
		_atualizar())
	_acoes.add_child(confete_festa)
	var serpentado_eventos := Button.new()
	serpentado_eventos.text = "SERPENTADO DE EVENTOS (R$ %d) — cada visita rende +R$11 da surpresa que ninguem viu" % SerpentadoEventos.PRECO_SERPENTADO
	serpentado_eventos.disabled = SerpentadoEventos.comprada or Grana.grana < SerpentadoEventos.PRECO_SERPENTADO
	serpentado_eventos.pressed.connect(func() -> void:
		SerpentadoEventos.comprar()
		_atualizar())
	_acoes.add_child(serpentado_eventos)
	var fogos_eventos := Button.new()
	fogos_eventos.text = "FOGOS DE EVENTOS (R$ %d) — cada visita rende +R$11 do estouro que a rua inteira aplaude" % FogosEventos.PRECO_FOGOS
	fogos_eventos.disabled = FogosEventos.comprada or Grana.grana < FogosEventos.PRECO_FOGOS
	fogos_eventos.pressed.connect(func() -> void:
		FogosEventos.comprar()
		_atualizar())
	_acoes.add_child(fogos_eventos)
	var som_eventos := Button.new()
	som_eventos.text = "SOM DO EVENTOS (R$ %d) — cada visita rende +R$11 o som que chegava na rua inteira" % SomDoEventos.PRECO_SOM
	som_eventos.disabled = SomDoEventos.comprada or Grana.grana < SomDoEventos.PRECO_SOM
	som_eventos.pressed.connect(func() -> void:
		SomDoEventos.comprar()
		_atualizar())
	_acoes.add_child(som_eventos)
	var palco_eventos := Button.new()
	palco_eventos.text = "PALCO DO EVENTOS (R$ %d) — cada visita rende +R$11 o palco que subia na rua em uma tarde" % PalcoDoEventos.PRECO_PALCO
	palco_eventos.disabled = PalcoDoEventos.comprada or Grana.grana < PalcoDoEventos.PRECO_PALCO
	palco_eventos.pressed.connect(func() -> void:
		PalcoDoEventos.comprar()
		_atualizar())
	_acoes.add_child(palco_eventos)
	var bandeirinha_eventos := Button.new()
	bandeirinha_eventos.text = "BANDEIRINHA DO EVENTOS (R$ %d) — cada visita rende +R$11 a bandeirinha que anunciava a festa de longe" % BandeirinhaDoEventos.PRECO_BANDEIRINHA
	bandeirinha_eventos.disabled = BandeirinhaDoEventos.comprada or Grana.grana < BandeirinhaDoEventos.PRECO_BANDEIRINHA
	bandeirinha_eventos.pressed.connect(func() -> void:
		BandeirinhaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(bandeirinha_eventos)
	var farol_eventos := Button.new()
	farol_eventos.text = "FAROL DO EVENTOS (R$ %d) — cada visita rende +R$11 o farol que marcava onde a festa era" % FarolDoEventos.PRECO_FAROL
	farol_eventos.disabled = FarolDoEventos.comprada or Grana.grana < FarolDoEventos.PRECO_FAROL
	farol_eventos.pressed.connect(func() -> void:
		FarolDoEventos.comprar()
		_atualizar())
	_acoes.add_child(farol_eventos)
	var selo_rifa := Button.new()
	selo_rifa.text = "SELO DA RIFA (R$ %d) — cada visita rende +R$11 da confianca do apostador autenticado" % SeloDaRifa.PRECO_SELO
	selo_rifa.disabled = SeloDaRifa.comprada or Grana.grana < SeloDaRifa.PRECO_SELO
	selo_rifa.pressed.connect(func() -> void:
		SeloDaRifa.comprar()
		_atualizar())
	_acoes.add_child(selo_rifa)
	var bola_cristal_rifa := Button.new()
	bola_cristal_rifa.text = "BOLA DE CRISTAL DA RIFA (R$ %d) — cada visita rende +R$11 da fila dos curiosos do futuro" % BolaDeCristalDaRifa.PRECO_CRISTAL
	bola_cristal_rifa.disabled = BolaDeCristalDaRifa.comprada or Grana.grana < BolaDeCristalDaRifa.PRECO_CRISTAL
	bola_cristal_rifa.pressed.connect(func() -> void:
		BolaDeCristalDaRifa.comprar()
		_atualizar())
	_acoes.add_child(bola_cristal_rifa)
	var tambor_rifa := Button.new()
	tambor_rifa.text = "TAMBOR DA RIFA (R$ %d) — cada visita rende +R$11 do suspense da bolinha que sobe" % TamborDaRifa.PRECO_TAMBOR
	tambor_rifa.disabled = TamborDaRifa.comprada or Grana.grana < TamborDaRifa.PRECO_TAMBOR
	tambor_rifa.pressed.connect(func() -> void:
		TamborDaRifa.comprar()
		_atualizar())
	_acoes.add_child(tambor_rifa)
	var bilhete_premio := Button.new()
	bilhete_premio.text = "BILHETE DO PRÊMIO (R$ %d) — cada visita rende +R$11 do número que dá sorte" % BilheteDoPremio.PRECO_BILHETE
	bilhete_premio.disabled = BilheteDoPremio.comprada or Grana.grana < BilheteDoPremio.PRECO_BILHETE
	bilhete_premio.pressed.connect(func() -> void:
		BilheteDoPremio.comprar()
		_atualizar())
	_acoes.add_child(bilhete_premio)
	var anel_chefao := Button.new()
	anel_chefao.text = "ANEL DO CHEFAO (R$ %d) — cada visita rende +R$11 do respeito do sinete brilhando" % AnelDoChefao.PRECO_ANEL
	anel_chefao.disabled = AnelDoChefao.comprada or Grana.grana < AnelDoChefao.PRECO_ANEL
	anel_chefao.pressed.connect(func() -> void:
		AnelDoChefao.comprar()
		_atualizar())
	_acoes.add_child(anel_chefao)
	var charuto_chefao := Button.new()
	charuto_chefao.text = "CHARUTO DO CHEFAO (R$ %d) — cada visita rende +R$11 do respeito da fumaça sorrindo" % CharutoDoChefao.PRECO_CHARUTO
	charuto_chefao.disabled = CharutoDoChefao.comprada or Grana.grana < CharutoDoChefao.PRECO_CHARUTO
	charuto_chefao.pressed.connect(func() -> void:
		CharutoDoChefao.comprar()
		_atualizar())
	_acoes.add_child(charuto_chefao)
	var caveira_chefao := Button.new()
	caveira_chefao.text = "CAVEIRA DO CHEFAO (R$ %d) — cada visita rende +R$11 do medo que virou respeito" % CaveiraDoChefao.PRECO_CAVEIRA
	caveira_chefao.disabled = CaveiraDoChefao.comprada or Grana.grana < CaveiraDoChefao.PRECO_CAVEIRA
	caveira_chefao.pressed.connect(func() -> void:
		CaveiraDoChefao.comprar()
		_atualizar())
	_acoes.add_child(caveira_chefao)
	var chapeu_chefao := Button.new()
	chapeu_chefao.text = "CHAPÉU DO CHEFAO (R$ %d) — cada visita rende +R$11 da entrada que fazia a mesa calar" % ChapeuDoChefao.PRECO_CHAPEU
	chapeu_chefao.disabled = ChapeuDoChefao.comprada or Grana.grana < ChapeuDoChefao.PRECO_CHAPEU
	chapeu_chefao.pressed.connect(func() -> void:
		ChapeuDoChefao.comprar()
		_atualizar())
	_acoes.add_child(chapeu_chefao)
	var fita_chefao := Button.new()
	fita_chefao.text = "FITA DO CHEFAO (R$ %d) — cada visita rende +R$11 a fita que fechava o mes sem" % FitaDoChefao.PRECO_FITA
	fita_chefao.disabled = FitaDoChefao.comprada or Grana.grana < FitaDoChefao.PRECO_FITA
	fita_chefao.pressed.connect(func() -> void:
		FitaDoChefao.comprar()
		_atualizar())
	_acoes.add_child(fita_chefao)
	var cadeira_chefao := Button.new()
	cadeira_chefao.text = "CADEIRA DO CHEFAO (R$ %d) — cada visita rende +R$11 a cadeira que ficava de frente pra porta" % CadeiraDoChefao.PRECO_CADEIRA
	cadeira_chefao.disabled = CadeiraDoChefao.comprada or Grana.grana < CadeiraDoChefao.PRECO_CADEIRA
	cadeira_chefao.pressed.connect(func() -> void:
		CadeiraDoChefao.comprar()
		_atualizar())
	_acoes.add_child(cadeira_chefao)
	var cinzeiro_chefao := Button.new()
	cinzeiro_chefao.text = "CINZEIRO DO CHEFAO (R$ %d) — cada visita rende +R$11 o cinzeiro que marcava as decisoes da mesa" % CinzeiroDoChefao.PRECO_CINZEIRO
	cinzeiro_chefao.disabled = CinzeiroDoChefao.comprada or Grana.grana < CinzeiroDoChefao.PRECO_CINZEIRO
	cinzeiro_chefao.pressed.connect(func() -> void:
		CinzeiroDoChefao.comprar()
		_atualizar())
	_acoes.add_child(cinzeiro_chefao)
	var relogio_chefao := Button.new()
	relogio_chefao.text = "RELOGIO DO CHEFAO (R$ %d) — cada visita rende +R$11 o relogio que atrasava na hora do pagamento" % RelogioDoChefao.PRECO_RELOGIO
	relogio_chefao.disabled = RelogioDoChefao.comprada or Grana.grana < RelogioDoChefao.PRECO_RELOGIO
	relogio_chefao.pressed.connect(func() -> void:
		RelogioDoChefao.comprar()
		_atualizar())
	_acoes.add_child(relogio_chefao)
	var fraque_chefao := Button.new()
	fraque_chefao.text = "FRAQUE DO CHEFÃO (R$ %d) — cada visita rende +R$11 da reverência da mesa dos pesados" % FraqueDoChefao.PRECO_FRAQUE
	fraque_chefao.disabled = FraqueDoChefao.comprada or Grana.grana < FraqueDoChefao.PRECO_FRAQUE
	fraque_chefao.pressed.connect(func() -> void:
		FraqueDoChefao.comprar()
		_atualizar())
	_acoes.add_child(fraque_chefao)
	var bandeirola_ponto := Button.new()
	bandeirola_ponto.text = "BANDEIROLA DO PONTO (R$ %d) — cada visita rende +R$11 da alegria das bandeirinhas ao vento" % BandeirolaDoPonto.PRECO_BANDEIROLA
	bandeirola_ponto.disabled = BandeirolaDoPonto.comprada or Grana.grana < BandeirolaDoPonto.PRECO_BANDEIROLA
	bandeirola_ponto.pressed.connect(func() -> void:
		BandeirolaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(bandeirola_ponto)
	var luminoso_ponto := Button.new()
	luminoso_ponto.text = "LUMINOSO DO PONTO (R$ %d) — cada visita rende +R$11 do fregues que viu a luz da esquina" % LuminosoDoPonto.PRECO_LUMINOSO
	luminoso_ponto.disabled = LuminosoDoPonto.comprada or Grana.grana < LuminosoDoPonto.PRECO_LUMINOSO
	luminoso_ponto.pressed.connect(func() -> void:
		LuminosoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(luminoso_ponto)
	var ampola_ponto := Button.new()
	ampola_ponto.text = "AMPOLA DO PONTO (R$ %d) — cada visita rende +R$11 do brilho que não deixa ninguém passar reto" % AmpolaDoPonto.PRECO_AMPOLA
	ampola_ponto.disabled = AmpolaDoPonto.comprada or Grana.grana < AmpolaDoPonto.PRECO_AMPOLA
	ampola_ponto.pressed.connect(func() -> void:
		AmpolaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(ampola_ponto)
	var letreiro_ponto := Button.new()
	letreiro_ponto.text = "LETREIRO DO PONTO (R$ %d) — cada visita rende +R$11 do nome que brilha longe" % LetreiroDoPonto.PRECO_LETREIRO
	letreiro_ponto.disabled = LetreiroDoPonto.comprada or Grana.grana < LetreiroDoPonto.PRECO_LETREIRO
	letreiro_ponto.pressed.connect(func() -> void:
		LetreiroDoPonto.comprar()
		_atualizar())
	_acoes.add_child(letreiro_ponto)
	var cerca_quintal := Button.new()
	cerca_quintal.text = "CERCA DO QUINTAL (R$ %d) — cada visita rende +R$11 do cuidado da horta cercada" % CercaDoQuintal.PRECO_CERCA
	cerca_quintal.disabled = CercaDoQuintal.comprada or Grana.grana < CercaDoQuintal.PRECO_CERCA
	cerca_quintal.pressed.connect(func() -> void:
		CercaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(cerca_quintal)
	var tanque_quintal := Button.new()
	tanque_quintal.text = "TANQUE DO QUINTAL (R$ %d) — cada visita rende +R$11 da rega garantida no dia de sol" % TanqueDoQuintal.PRECO_TANQUE
	tanque_quintal.disabled = TanqueDoQuintal.comprada or Grana.grana < TanqueDoQuintal.PRECO_TANQUE
	tanque_quintal.pressed.connect(func() -> void:
		TanqueDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(tanque_quintal)
	var estufa_quintal := Button.new()
	estufa_quintal.text = "ESTUFA DO QUINTAL (R$ %d) — cada visita rende +R$11 da colheita que chega antes do tempo" % EstufaDoQuintal.PRECO_ESTUFA
	estufa_quintal.disabled = EstufaDoQuintal.comprada or Grana.grana < EstufaDoQuintal.PRECO_ESTUFA
	estufa_quintal.pressed.connect(func() -> void:
		EstufaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(estufa_quintal)
	var bancada_quintal := Button.new()
	bancada_quintal.text = "BANCADA DO QUINTAL (R$ %d) — cada visita rende +R$11 do jeitinho que a mão faz" % BancadaDoQuintal.PRECO_BANCADA
	bancada_quintal.disabled = BancadaDoQuintal.comprada or Grana.grana < BancadaDoQuintal.PRECO_BANCADA
	bancada_quintal.pressed.connect(func() -> void:
		BancadaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(bancada_quintal)
	var torneira_sede := Button.new()
	torneira_sede.text = "TORNEIRA DA SEDE (R$ %d) — cada visita rende +R$11 do alivio da agua fresquinha" % TorneiraDaSede.PRECO_TORNEIRA
	torneira_sede.disabled = TorneiraDaSede.comprada or Grana.grana < TorneiraDaSede.PRECO_TORNEIRA
	torneira_sede.pressed.connect(func() -> void:
		TorneiraDaSede.comprar()
		_atualizar())
	_acoes.add_child(torneira_sede)
	var bebedouro_sede := Button.new()
	bebedouro_sede.text = "BEBEDOURO DA SEDE (R$ %d) — cada visita rende +R$11 da fila do copo gelado" % BebedouroDaSede.PRECO_BEBEDOURO
	bebedouro_sede.disabled = BebedouroDaSede.comprada or Grana.grana < BebedouroDaSede.PRECO_BEBEDOURO
	bebedouro_sede.pressed.connect(func() -> void:
		BebedouroDaSede.comprar()
		_atualizar())
	_acoes.add_child(bebedouro_sede)
	var cantil_sede := Button.new()
	cantil_sede.text = "CANTIL DA SEDE (R$ %d) — cada visita rende +R$11 do gole que salva o serviço parado" % CantilDaSede.PRECO_CANTIL
	cantil_sede.disabled = CantilDaSede.comprada or Grana.grana < CantilDaSede.PRECO_CANTIL
	cantil_sede.pressed.connect(func() -> void:
		CantilDaSede.comprar()
		_atualizar())
	_acoes.add_child(cantil_sede)
	var jarra_sede := Button.new()
	jarra_sede.text = "JARRA DA SEDE (R$ %d) — cada visita rende +R$11 da água que nunca acaba" % JarraDaSede.PRECO_JARRA
	jarra_sede.disabled = JarraDaSede.comprada or Grana.grana < JarraDaSede.PRECO_JARRA
	jarra_sede.pressed.connect(func() -> void:
		JarraDaSede.comprar()
		_atualizar())
	_acoes.add_child(jarra_sede)
	var geladeira_sede := Button.new()
	geladeira_sede.text = "GELADEIRA DA SEDE (R$ %d) — cada visita rende +R$11 do copo que chega estalando" % GeladeiraDaSede.PRECO_GELADEIRA
	geladeira_sede.disabled = GeladeiraDaSede.comprada or Grana.grana < GeladeiraDaSede.PRECO_GELADEIRA
	geladeira_sede.pressed.connect(func() -> void:
		GeladeiraDaSede.comprar()
		_atualizar())
	_acoes.add_child(geladeira_sede)
	var copo_sede := Button.new()
	copo_sede.text = "COPO DA SEDE (R$ %d) — cada visita rende +R$11 o copo que ninguem deixava pela metade" % CopoDaSede.PRECO_COPO
	copo_sede.disabled = CopoDaSede.comprada or Grana.grana < CopoDaSede.PRECO_COPO
	copo_sede.pressed.connect(func() -> void:
		CopoDaSede.comprar()
		_atualizar())
	_acoes.add_child(copo_sede)
	var toalha_sede := Button.new()
	toalha_sede.text = "TOALHA DA SEDE (R$ %d) — cada visita rende +R$11 a toalha que so saia nos dias grandes" % ToalhaDaSede.PRECO_TOALHA
	toalha_sede.disabled = ToalhaDaSede.comprada or Grana.grana < ToalhaDaSede.PRECO_TOALHA
	toalha_sede.pressed.connect(func() -> void:
		ToalhaDaSede.comprar()
		_atualizar())
	_acoes.add_child(toalha_sede)
	var cardapio_sede := Button.new()
	cardapio_sede.text = "CARDAPIO DA SEDE (R$ %d) — cada visita rende +R$11 o cardapio escrito na porta com giz" % CardapioDaSede.PRECO_CARDAPIO
	cardapio_sede.disabled = CardapioDaSede.comprada or Grana.grana < CardapioDaSede.PRECO_CARDAPIO
	cardapio_sede.pressed.connect(func() -> void:
		CardapioDaSede.comprar()
		_atualizar())
	_acoes.add_child(cardapio_sede)
	var balcao_sede := Button.new()
	balcao_sede.text = "BALCAO DA SEDE (R$ %d) — cada visita rende +R$11 o balcao onde a conversa rendia mais que a TV" % BalcaoDaSede.PRECO_BALCAO_SEDE
	balcao_sede.disabled = BalcaoDaSede.comprada or Grana.grana < BalcaoDaSede.PRECO_BALCAO_SEDE
	balcao_sede.pressed.connect(func() -> void:
		BalcaoDaSede.comprar()
		_atualizar())
	_acoes.add_child(balcao_sede)
	var lapiseira_boletim := Button.new()
	lapiseira_boletim.text = "LAPISEIRA DO BOLETIM (R$ %d) — cada visita rende +R$11 da nota do marcador sem rasura" % LapiseiraDoBoletim.PRECO_LAPISEIRA
	lapiseira_boletim.disabled = LapiseiraDoBoletim.comprada or Grana.grana < LapiseiraDoBoletim.PRECO_LAPISEIRA
	lapiseira_boletim.pressed.connect(func() -> void:
		LapiseiraDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(lapiseira_boletim)
	var grafite_boletim := Button.new()
	grafite_boletim.text = "POTE DE GRAFITE DO BOLETIM (R$ %d) — cada visita rende +R$11 da risada que sai no rascunho" % GrafiteDoBoletim.PRECO_GRAFITE
	grafite_boletim.disabled = GrafiteDoBoletim.comprada or Grana.grana < GrafiteDoBoletim.PRECO_GRAFITE
	grafite_boletim.pressed.connect(func() -> void:
		GrafiteDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(grafite_boletim)
	var borracha_boletim := Button.new()
	borracha_boletim.text = "BORRACHA DO BOLETIM (R$ %d) — cada visita rende +R$11 da segunda chance que salva a prova" % BorrachaDoBoletim.PRECO_BORRACHA
	borracha_boletim.disabled = BorrachaDoBoletim.comprada or Grana.grana < BorrachaDoBoletim.PRECO_BORRACHA
	borracha_boletim.pressed.connect(func() -> void:
		BorrachaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(borracha_boletim)
	var corretivo_boletim := Button.new()
	corretivo_boletim.text = "CORRETIVO DO BOLETIM (R$ %d) — cada visita rende +R$11 da nota que volta limpa" % CorretivoDoBoletim.PRECO_CORRETIVO
	corretivo_boletim.disabled = CorretivoDoBoletim.comprada or Grana.grana < CorretivoDoBoletim.PRECO_CORRETIVO
	corretivo_boletim.pressed.connect(func() -> void:
		CorretivoDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(corretivo_boletim)
	var giz_boletim := Button.new()
	giz_boletim.text = "GIZ DO BOLETIM (R$ %d) — cada visita rende +R$11 do quadro que ganha vida de novo" % GizDoBoletim.PRECO_GIZ
	giz_boletim.disabled = GizDoBoletim.comprada or Grana.grana < GizDoBoletim.PRECO_GIZ
	giz_boletim.pressed.connect(func() -> void:
		GizDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(giz_boletim)
	var lancheira_boletim := Button.new()
	lancheira_boletim.text = "LANCHEIRA DO BOLETIM (R$ %d) — cada visita rende +R$11 a lancheira que voltava vazia todo dia" % LancheiraDoBoletim.PRECO_LANCHEIRA
	lancheira_boletim.disabled = LancheiraDoBoletim.comprada or Grana.grana < LancheiraDoBoletim.PRECO_LANCHEIRA
	lancheira_boletim.pressed.connect(func() -> void:
		LancheiraDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(lancheira_boletim)
	var estojo_boletim := Button.new()
	estojo_boletim.text = "ESTOJO DO BOLETIM (R$ %d) — cada visita rende +R$11 o estojo que ninguem devolvia emprestado" % EstojoDoBoletim.PRECO_ESTOJO
	estojo_boletim.disabled = EstojoDoBoletim.comprada or Grana.grana < EstojoDoBoletim.PRECO_ESTOJO
	estojo_boletim.pressed.connect(func() -> void:
		EstojoDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(estojo_boletim)
	var capa_boletim := Button.new()
	capa_boletim.text = "CAPA DO BOLETIM (R$ %d) — cada visita rende +R$11 a capa que escondia a nota da mae" % CapaDoBoletim.PRECO_CAPA
	capa_boletim.disabled = CapaDoBoletim.comprada or Grana.grana < CapaDoBoletim.PRECO_CAPA
	capa_boletim.pressed.connect(func() -> void:
		CapaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(capa_boletim)
	var mochila_boletim := Button.new()
	mochila_boletim.text = "MOCHILA DO BOLETIM (R$ %d) — cada visita rende +R$11 a mochila que carregava o ano inteiro" % MochilaDoBoletim.PRECO_MOCHILA
	mochila_boletim.disabled = MochilaDoBoletim.comprada or Grana.grana < MochilaDoBoletim.PRECO_MOCHILA
	mochila_boletim.pressed.connect(func() -> void:
		MochilaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(mochila_boletim)
	var degustador_adega := Button.new()
	degustador_adega.text = "DEGUSTADOR DA ADEGA (R$ %d) — cada visita rende +R$11 da estimacao da dose provada" % DegustadorDaAdega.PRECO_DEGUSTADOR
	degustador_adega.disabled = DegustadorDaAdega.comprada or Grana.grana < DegustadorDaAdega.PRECO_DEGUSTADOR
	degustador_adega.pressed.connect(func() -> void:
		DegustadorDaAdega.comprar()
		_atualizar())
	_acoes.add_child(degustador_adega)
	var barril_adega := Button.new()
	barril_adega.text = "BARRIL DA ADEGA (R$ %d) — cada visita rende +R$11 do cheiro da madeira no porao" % BarrilDaAdega.PRECO_BARRIL
	barril_adega.disabled = BarrilDaAdega.comprada or Grana.grana < BarrilDaAdega.PRECO_BARRIL
	barril_adega.pressed.connect(func() -> void:
		BarrilDaAdega.comprar()
		_atualizar())
	_acoes.add_child(barril_adega)
	var tonel_adega := Button.new()
	tonel_adega.text = "TONEL DA ADEGA (R$ %d) — cada visita rende +R$11 da coluna que não deixa a casa secar" % TonelDaAdega.PRECO_TONEL
	tonel_adega.disabled = TonelDaAdega.comprada or Grana.grana < TonelDaAdega.PRECO_TONEL
	tonel_adega.pressed.connect(func() -> void:
		TonelDaAdega.comprar()
		_atualizar())
	_acoes.add_child(tonel_adega)
	var cave_adega := Button.new()
	cave_adega.text = "CAVE DA ADEGA (R$ %d) — cada visita rende +R$11 da garrafa que espera o momento" % CaveDaAdega.PRECO_CAVE
	cave_adega.disabled = CaveDaAdega.comprada or Grana.grana < CaveDaAdega.PRECO_CAVE
	cave_adega.pressed.connect(func() -> void:
		CaveDaAdega.comprar()
		_atualizar())
	_acoes.add_child(cave_adega)
	var guarda_vinho := Button.new()
	guarda_vinho.text = "GUARDA VINHO (R$ %d) — cada visita rende +R$11 da colar que nunca perde a conta" % GuardaVinho.PRECO_GUARDA
	guarda_vinho.disabled = GuardaVinho.comprada or Grana.grana < GuardaVinho.PRECO_GUARDA
	guarda_vinho.pressed.connect(func() -> void:
		GuardaVinho.comprar()
		_atualizar())
	_acoes.add_child(guarda_vinho)
	var copo_adega := Button.new()
	copo_adega.text = "COPO DA ADEGA (R$ %d) — cada visita rende +R$11 o copo que so entrava na boa hora" % CopoDaAdega.PRECO_COPO_ADEGA
	copo_adega.disabled = CopoDaAdega.comprada or Grana.grana < CopoDaAdega.PRECO_COPO_ADEGA
	copo_adega.pressed.connect(func() -> void:
		CopoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(copo_adega)
	var rodada_adega := Button.new()
	rodada_adega.text = "RODADA DA ADEGA (R$ %d) — cada visita rende +R$11 a rodada que ninguem deixava passar" % RodadaDaAdega.PRECO_RODADA
	rodada_adega.disabled = RodadaDaAdega.comprada or Grana.grana < RodadaDaAdega.PRECO_RODADA
	rodada_adega.pressed.connect(func() -> void:
		RodadaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(rodada_adega)
	var concha_adega := Button.new()
	concha_adega.text = "CONCHA DA ADEGA (R$ %d) — cada visita rende +R$11 a concha que servia o caldo da madrugada" % ConchaDaAdega.PRECO_CONCHA
	concha_adega.disabled = ConchaDaAdega.comprada or Grana.grana < ConchaDaAdega.PRECO_CONCHA
	concha_adega.pressed.connect(func() -> void:
		ConchaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(concha_adega)
	var pano_adega := Button.new()
	pano_adega.text = "PANO DA ADEGA (R$ %d) — cada visita rende +R$11 o pano que limpava a mesa antes do proximo" % PanoDaAdega.PRECO_PANO_ADEGA
	pano_adega.disabled = PanoDaAdega.comprada or Grana.grana < PanoDaAdega.PRECO_PANO_ADEGA
	pano_adega.pressed.connect(func() -> void:
		PanoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(pano_adega)
	var letreiro_placa := Button.new()
	letreiro_placa.text = "LETREIRO DA PLACA (R$ %d) — cada visita rende +R$11 da leitura do nome bonito" % LetreiroDaPlaca.PRECO_LETREIRO
	letreiro_placa.disabled = LetreiroDaPlaca.comprada or Grana.grana < LetreiroDaPlaca.PRECO_LETREIRO
	letreiro_placa.pressed.connect(func() -> void:
		LetreiroDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(letreiro_placa)
	var neon_ponto := Button.new()
	neon_ponto.text = "NEON DO PONTO (R$ %d) — cada visita rende +R$11 da esquina que ninguem esquece" % NeonDoPonto.PRECO_NEON
	neon_ponto.disabled = NeonDoPonto.comprada or Grana.grana < NeonDoPonto.PRECO_NEON
	neon_ponto.pressed.connect(func() -> void:
		NeonDoPonto.comprar()
		_atualizar())
	_acoes.add_child(neon_ponto)
	var toldo_ponto := Button.new()
	toldo_ponto.text = "TOLDO DO PONTO (R$ %d) — cada visita rende +R$11 o toldo que dava sombra na fila" % ToldoDoPonto.PRECO_TOLDO
	toldo_ponto.disabled = ToldoDoPonto.comprada or Grana.grana < ToldoDoPonto.PRECO_TOLDO
	toldo_ponto.pressed.connect(func() -> void:
		ToldoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(toldo_ponto)
	var banca_ponto := Button.new()
	banca_ponto.text = "BANCA DO PONTO (R$ %d) — cada visita rende +R$11 a banca que abria antes do sol" % BancaDoPonto.PRECO_BANCA
	banca_ponto.disabled = BancaDoPonto.comprada or Grana.grana < BancaDoPonto.PRECO_BANCA
	banca_ponto.pressed.connect(func() -> void:
		BancaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(banca_ponto)
	var corda_ponto := Button.new()
	corda_ponto.text = "CORDA DO PONTO (R$ %d) — cada visita rende +R$11 a corda que fechava a rua na festa" % CordaDoPonto.PRECO_CORDA
	corda_ponto.disabled = CordaDoPonto.comprada or Grana.grana < CordaDoPonto.PRECO_CORDA
	corda_ponto.pressed.connect(func() -> void:
		CordaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(corda_ponto)
	var gaveta_ponto := Button.new()
	gaveta_ponto.text = "GAVETA DO PONTO (R$ %d) — cada visita rende +R$11 a gaveta que guardava o troco da feira" % GavetaDoPonto.PRECO_GAVETA
	gaveta_ponto.disabled = GavetaDoPonto.comprada or Grana.grana < GavetaDoPonto.PRECO_GAVETA
	gaveta_ponto.pressed.connect(func() -> void:
		GavetaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(gaveta_ponto)
	var pintura_placa := Button.new()
	pintura_placa.text = "PINTURA DA PLACA (R$ %d) — cada visita rende +R$11 do fregues que reconheceu a cor nova" % PinturaDaPlaca.PRECO_PINTURA
	pintura_placa.disabled = PinturaDaPlaca.comprada or Grana.grana < PinturaDaPlaca.PRECO_PINTURA
	pintura_placa.pressed.connect(func() -> void:
		PinturaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(pintura_placa)
	var verniz_placa := Button.new()
	verniz_placa.text = "VERNIZ DA PLACA (R$ %d) — cada visita rende +R$11 do brilho que faz o nome durar" % VernizDaPlaca.PRECO_VERNIZ
	verniz_placa.disabled = VernizDaPlaca.comprada or Grana.grana < VernizDaPlaca.PRECO_VERNIZ
	verniz_placa.pressed.connect(func() -> void:
		VernizDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(verniz_placa)
	var pincel_placa := Button.new()
	pincel_placa.text = "PINCEL DA PLACA (R$ %d) — cada visita rende +R$11 o pincel que devolvia a cor do letreiro" % PincelDaPlaca.PRECO_PINCEL
	pincel_placa.disabled = PincelDaPlaca.comprada or Grana.grana < PincelDaPlaca.PRECO_PINCEL
	pincel_placa.pressed.connect(func() -> void:
		PincelDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(pincel_placa)
	var letra_placa := Button.new()
	letra_placa.text = "LETRA DA PLACA (R$ %d) — cada visita rende +R$11 a letra que ficava torta de proposito" % LetraDaPlaca.PRECO_LETRA
	letra_placa.disabled = LetraDaPlaca.comprada or Grana.grana < LetraDaPlaca.PRECO_LETRA
	letra_placa.pressed.connect(func() -> void:
		LetraDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(letra_placa)
	var corda_placa := Button.new()
	corda_placa.text = "CORDA DA PLACA (R$ %d) — cada visita rende +R$11 a corda que pendurava o anuncio novo" % CordaDaPlaca.PRECO_CORDA_PLACA
	corda_placa.disabled = CordaDaPlaca.comprada or Grana.grana < CordaDaPlaca.PRECO_CORDA_PLACA
	corda_placa.pressed.connect(func() -> void:
		CordaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(corda_placa)
	var gancho_placa := Button.new()
	gancho_placa.text = "GANCHO DA PLACA (R$ %d) — cada visita rende +R$11 o gancho que nunca deixou a placa cair" % GanchoDaPlaca.PRECO_GANCHO
	gancho_placa.disabled = GanchoDaPlaca.comprada or Grana.grana < GanchoDaPlaca.PRECO_GANCHO
	gancho_placa.pressed.connect(func() -> void:
		GanchoDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(gancho_placa)
	var madeira_placa := Button.new()
	madeira_placa.text = "MADEIRA DA PLACA (R$ %d) — cada visita rende +R$11 da placa que não apodrece" % MadeiraDaPlaca.PRECO_MADEIRA
	madeira_placa.disabled = MadeiraDaPlaca.comprada or Grana.grana < MadeiraDaPlaca.PRECO_MADEIRA
	madeira_placa.pressed.connect(func() -> void:
		MadeiraDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(madeira_placa)
	var prego_placa := Button.new()
	prego_placa.text = "PREGO DA PLACA (R$ %d) — cada visita rende +R$11 da placa que fica firme no muro" % PregoDaPlaca.PRECO_PREGO
	prego_placa.disabled = PregoDaPlaca.comprada or Grana.grana < PregoDaPlaca.PRECO_PREGO
	prego_placa.pressed.connect(func() -> void:
		PregoDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(prego_placa)
	var ronda := Button.new()
	ronda.text = "VIZINHO DA RONDA (R$ %d) — a palmada sai por R$7 o ponto em vez de R$10" % RondaDaVila.PRECO_RONDA
	ronda.disabled = RondaDaVila.comprado or Grana.grana < RondaDaVila.PRECO_RONDA
	ronda.pressed.connect(func() -> void:
		RondaDaVila.comprar()
		_atualizar())
	_acoes.add_child(ronda)
	var taca := Button.new()
	taca.text = "TAÇA DO CRISTAL (R$ %d) — o premium do baile paga 20%% a mais" % TacaDoCristal.PRECO_TACA
	taca.disabled = TacaDoCristal.na_prateleira or Grana.grana < TacaDoCristal.PRECO_TACA
	taca.pressed.connect(func() -> void:
		TacaDoCristal.comprar()
		_atualizar())
	_acoes.add_child(taca)
	var suco := Button.new()
	suco.text = "SUCO DA VÓ (R$ %d) — o kit médico cura 80 em vez de 50" % SucoDaVo.PRECO_SUCO
	suco.disabled = SucoDaVo.na_bolsa or Grana.grana < SucoDaVo.PRECO_SUCO
	suco.pressed.connect(func() -> void:
		SucoDaVo.comprar()
		_atualizar())
	_acoes.add_child(suco)
	var radio_carro := Button.new()
	radio_carro.text = "RÁDIO DO CARRO (R$ %d) — cada entrega da Smokeway paga +R$40 sujo" % RadioDoCarro.PRECO_RADIO
	radio_carro.disabled = RadioDoCarro.instalado or Grana.grana < RadioDoCarro.PRECO_RADIO
	radio_carro.pressed.connect(func() -> void:
		RadioDoCarro.comprar()
		_atualizar())
	_acoes.add_child(radio_carro)
	var pingente := Button.new()
	pingente.text = "PINGENTE DE OURO (R$ %d) — o combo da boca sobe 15%% por elo, teto +60%%" % PingenteDeOuro.PRECO_PINGENTE
	pingente.disabled = PingenteDeOuro.no_pescoco or Grana.grana < PingenteDeOuro.PRECO_PINGENTE
	pingente.pressed.connect(func() -> void:
		PingenteDeOuro.comprar()
		_atualizar())
	_acoes.add_child(pingente)
	var incenso := Button.new()
	incenso.text = "INCENSO DO SETE (R$ %d) — com a vela, o Calor esfria 40%% em vez de 25%%" % IncensoDoSete.PRECO_INCENSO
	incenso.disabled = IncensoDoSete.aceso or Grana.grana < IncensoDoSete.PRECO_INCENSO
	incenso.pressed.connect(func() -> void:
		IncensoDoSete.comprar()
		_atualizar())
	_acoes.add_child(incenso)
	var carimbo := Button.new()
	carimbo.text = "CARIMBO DO BAIRRO (R$ %d) — gorjeta do fiel sai R$70 em vez de R$40" % CarimboDoBairro.PRECO_CARIMBO
	carimbo.disabled = CarimboDoBairro.carimbado or Grana.grana < CarimboDoBairro.PRECO_CARIMBO
	carimbo.pressed.connect(func() -> void:
		CarimboDoBairro.comprar()
		_atualizar())
	_acoes.add_child(carimbo)
	var esponja := Button.new()
	esponja.text = "PALHA DE ACO DA VO (R$ %d) — com a luva, a faxina esfrega 28 de Calor em vez de 20" % EsponjaDeAco.PRECO_ESPONJA
	esponja.disabled = EsponjaDeAco.comprada or Grana.grana < EsponjaDeAco.PRECO_ESPONJA
	esponja.pressed.connect(func() -> void:
		EsponjaDeAco.comprar()
		_atualizar())
	_acoes.add_child(esponja)
	var lenco := Button.new()
	lenco.text = "LENCO DO PESCOCO (R$ %d) — com o capuz, a venda gera 20%% menos Calor em vez de 10%%" % LencoDoPescoco.PRECO_LENCO
	lenco.disabled = LencoDoPescoco.comprado or Grana.grana < LencoDoPescoco.PRECO_LENCO
	lenco.pressed.connect(func() -> void:
		LencoDoPescoco.comprar()
		_atualizar())
	_acoes.add_child(lenco)
	var binoculo := Button.new()
	binoculo.text = "BINOCULO DO VIGIA (R$ %d) — com o apito, o vigia corta 80%% do Calor em vez de 65%%" % BinoculoDoVigia.PRECO_BINOCULO
	binoculo.disabled = BinoculoDoVigia.comprado or Grana.grana < BinoculoDoVigia.PRECO_BINOCULO
	binoculo.pressed.connect(func() -> void:
		BinoculoDoVigia.comprar()
		_atualizar())
	_acoes.add_child(binoculo)
	var refri := Button.new()
	refri.text = "REFRI GELADO DA VO (R$ %d) — com a marmita, o corpo regenera +8 vida/s em vez de +5" % RefriGeladoDaVo.PRECO_REFRI
	refri.disabled = RefriGeladoDaVo.comprado or Grana.grana < RefriGeladoDaVo.PRECO_REFRI
	refri.pressed.connect(func() -> void:
		RefriGeladoDaVo.comprar()
		_atualizar())
	_acoes.add_child(refri)
	var badalo := Button.new()
	badalo.text = "BADALO GRANDE (R$ %d) — com o sino, venda dupla em 25%% das vezes em vez de 15%%" % BadaloGrande.PRECO_BADALO
	badalo.disabled = BadaloGrande.comprado or Grana.grana < BadaloGrande.PRECO_BADALO
	badalo.pressed.connect(func() -> void:
		BadaloGrande.comprar()
		_atualizar())
	_acoes.add_child(badalo)
	var colar := Button.new()
	colar.text = "COLAR DE BOTOES (R$ %d) — com a gravata, gorjeta do som em 70%% das vendas em vez de 50%%" % ColarDeBotoes.PRECO_COLAR
	colar.disabled = ColarDeBotoes.comprado or Grana.grana < ColarDeBotoes.PRECO_COLAR
	colar.pressed.connect(func() -> void:
		ColarDeBotoes.comprar()
		_atualizar())
	_acoes.add_child(colar)
	var megafone := Button.new()
	megafone.text = "MEGAFONE DA PRACA (R$ %d) — com o grito, o rush paga 100%% a mais em vez de 80%%" % MegafoneDaPraca.PRECO_MEGAFONE
	megafone.disabled = MegafoneDaPraca.comprado or Grana.grana < MegafoneDaPraca.PRECO_MEGAFONE
	megafone.pressed.connect(func() -> void:
		MegafoneDaPraca.comprar()
		_atualizar())
	_acoes.add_child(megafone)
	var vaso := Button.new()
	vaso.text = "VASO DE SAMAMBAIA (R$ %d) — com o tapete, a cobrança leva 20%% da brisa em vez de 30%%" % VasoDaPorta.PRECO_VASO
	vaso.disabled = VasoDaPorta.comprado or Grana.grana < VasoDaPorta.PRECO_VASO
	vaso.pressed.connect(func() -> void:
		VasoDaPorta.comprar()
		_atualizar())
	_acoes.add_child(vaso)
	var moletom := Button.new()
	moletom.text = "MOLETOM FECHADO (R$ %d) — com o boné, a patrulha corre 20%% mais devagar em vez de 10%%" % MoletomFechado.PRECO_MOLETOM
	moletom.disabled = MoletomFechado.comprado or Grana.grana < MoletomFechado.PRECO_MOLETOM
	moletom.pressed.connect(func() -> void:
		MoletomFechado.comprar()
		_atualizar())
	_acoes.add_child(moletom)
	var toada := Button.new()
	toada.text = "TOADA DO BLOCO (R$ %d) — com o radinho, a demanda volta 3x mais rapido" % ToadaDoBloco.PRECO_TOADA
	toada.disabled = ToadaDoBloco.comprada or Grana.grana < ToadaDoBloco.PRECO_TOADA
	toada.pressed.connect(func() -> void:
		ToadaDoBloco.comprar()
		_atualizar())
	_acoes.add_child(toada)
	var palpite := Button.new()
	palpite.text = "PALPITE DO CARA (R$ %d) — com o bilhete, o sorteio do set paga 55%% em vez de 40%%" % PalpiteDoCara.PRECO_PALPITE
	palpite.disabled = PalpiteDoCara.comprado or Grana.grana < PalpiteDoCara.PRECO_PALPITE
	palpite.pressed.connect(func() -> void:
		PalpiteDoCara.comprar()
		_atualizar())
	_acoes.add_child(palpite)
	var costura := Button.new()
	costura.text = "COSTURA DO TAXISTA (R$ %d) — com o cartão, a corrida sai R$8 em vez de R$12" % CosturaDoTaxista.PRECO_COSTURA
	costura.disabled = CosturaDoTaxista.comprada or Grana.grana < CosturaDoTaxista.PRECO_COSTURA
	costura.pressed.connect(func() -> void:
		CosturaDoTaxista.comprar()
		_atualizar())
	_acoes.add_child(costura)
	var lente := Button.new()
	lente.text = "LENTE CRISTALINA (R$ %d) — com o farol, a gorjeta da madrugada ganha +R$10" % LenteCristalina.PRECO_LENTE
	lente.disabled = LenteCristalina.comprada or Grana.grana < LenteCristalina.PRECO_LENTE
	lente.pressed.connect(func() -> void:
		LenteCristalina.comprar()
		_atualizar())
	_acoes.add_child(lente)
	var cd := Button.new()
	cd.text = "CD QUEIMADO (R$ %d) — com a caixa de gelo, a gorjeta do som ganha +R$15" % CdQueimado.PRECO_CD
	cd.disabled = CdQueimado.comprado or Grana.grana < CdQueimado.PRECO_CD
	cd.pressed.connect(func() -> void:
		CdQueimado.comprar()
		_atualizar())
	_acoes.add_child(cd)
	var banquinho := Button.new()
	banquinho.text = "BANQUINHO DOBRAVEL (R$ %d) — com o copo, o premium do baile sobe pra 30%% em vez de 20%%" % BanquinhoDobravel.PRECO_BANQUINHO
	banquinho.disabled = BanquinhoDobravel.comprado or Grana.grana < BanquinhoDobravel.PRECO_BANQUINHO
	banquinho.pressed.connect(func() -> void:
		BanquinhoDobravel.comprar()
		_atualizar())
	_acoes.add_child(banquinho)
	var escapamento := Button.new()
	escapamento.text = "ESCAPAMENTO RASGADO (R$ %d) — com o nitro, a força do motor sobe pra 100 em vez de 85" % EscapamentoRasgado.PRECO_ESCAPAMENTO
	escapamento.disabled = EscapamentoRasgado.comprado or Grana.grana < EscapamentoRasgado.PRECO_ESCAPAMENTO
	escapamento.pressed.connect(func() -> void:
		EscapamentoRasgado.comprar()
		_atualizar())
	_acoes.add_child(escapamento)
	var vassoura := Button.new()
	vassoura.text = "VASSOURA DA GALERA (R$ %d) — com o lanche, o mutirão lava 53 de Calor em vez de 45" % VassouraDaGalera.PRECO_VASSOURA
	vassoura.disabled = VassouraDaGalera.comprada or Grana.grana < VassouraDaGalera.PRECO_VASSOURA
	vassoura.pressed.connect(func() -> void:
		VassouraDaGalera.comprar()
		_atualizar())
	_acoes.add_child(vassoura)
	var regador := Button.new()
	regador.text = "REGADOR DE LATINHA (R$ %d) — com a luva, o cuidador tira 3 de brisa por ciclo em vez de 2" % RegadorDeLatinha.PRECO_REGADOR
	regador.disabled = RegadorDeLatinha.comprado or Grana.grana < RegadorDeLatinha.PRECO_REGADOR
	regador.pressed.connect(func() -> void:
		RegadorDeLatinha.comprar()
		_atualizar())
	_acoes.add_child(regador)
	var gorro_cuidador := Button.new()
	gorro_cuidador.text = "GORRO DO CUIDADOR (R$ %d) — cada cuidador da gangue rende +2 de brisa extra por ciclo" % GorroDoCuidador.PRECO_GORRO
	gorro_cuidador.disabled = GorroDoCuidador.comprada or Grana.grana < GorroDoCuidador.PRECO_GORRO
	gorro_cuidador.pressed.connect(func() -> void:
		GorroDoCuidador.comprar()
		_atualizar())
	_acoes.add_child(gorro_cuidador)
	var cantil_rocado := Button.new()
	cantil_rocado.text = "CANTIL DO ROÇADO (R$ %d) — cada cuidador da gangue rende +1 de brisa extra por ciclo" % CantilDoRoçado.PRECO_CANTIL
	cantil_rocado.disabled = CantilDoRoçado.comprada or Grana.grana < CantilDoRoçado.PRECO_CANTIL
	cantil_rocado.pressed.connect(func() -> void:
		CantilDoRoçado.comprar()
		_atualizar())
	_acoes.add_child(cantil_rocado)
	var espantalho_rocado := Button.new()
	espantalho_rocado.text = "ESPANTALHO DO ROÇADO (R$ %d) — cada cuidador da gangue rende +1 de brisa extra por ciclo" % EspantalhoDoRoçado.PRECO_ESPANTALHO
	espantalho_rocado.disabled = EspantalhoDoRoçado.comprada or Grana.grana < EspantalhoDoRoçado.PRECO_ESPANTALHO
	espantalho_rocado.pressed.connect(func() -> void:
		EspantalhoDoRoçado.comprar()
		_atualizar())
	_acoes.add_child(espantalho_rocado)
	var tambor := Button.new()
	tambor.text = "TAMBOR DO BLOCO (R$ %d) — briga vencida com a Maré tira 55 de pressão em vez de 40" % TamborDoBloco.PRECO_TAMBOR
	tambor.disabled = TamborDoBloco.comprado or Grana.grana < TamborDoBloco.PRECO_TAMBOR
	tambor.pressed.connect(func() -> void:
		TamborDoBloco.comprar()
		_atualizar())
	_acoes.add_child(tambor)
	var coracao := Button.new()
	coracao.text = "CORACAO DO CORREDOR (R$ %d) — com a caderneta, os juros do fiado caem pra 1.05 em vez de 1.10" % CoracaoDoCorredor.PRECO_CORACAO
	coracao.disabled = CoracaoDoCorredor.comprado or Grana.grana < CoracaoDoCorredor.PRECO_CORACAO
	coracao.pressed.connect(func() -> void:
		CoracaoDoCorredor.comprar()
		_atualizar())
	_acoes.add_child(coracao)
	var caneta := Button.new()
	caneta.text = "CANETA PRETA (R$ %d) — com a apostila, o bico de cartao paga R$340 em vez de R$300" % CanetaPreta.PRECO_CANETA
	caneta.disabled = CanetaPreta.comprada or Grana.grana < CanetaPreta.PRECO_CANETA
	caneta.pressed.connect(func() -> void:
		CanetaPreta.comprar()
		_atualizar())
	_acoes.add_child(caneta)
	var chave_bau := Button.new()
	chave_bau.text = "CHAVE DO BAU (R$ %d) — o baú da laje soma +R$500 no teto do cofre" % ChaveDoBau.PRECO_CHAVE
	chave_bau.disabled = ChaveDoBau.comprada or Grana.grana < ChaveDoBau.PRECO_CHAVE
	chave_bau.pressed.connect(func() -> void:
		ChaveDoBau.comprar()
		_atualizar())
	_acoes.add_child(chave_bau)
	var gelo_premium := Button.new()
	gelo_premium.text = "GELO PREMIUM DA FESTA (R$ %d) — com o gelo seco, a gelada sai por R$60 em vez de R$45" % GeloPremiumDaFesta.PRECO_PREMIUM
	gelo_premium.disabled = GeloPremiumDaFesta.comprado or Grana.grana < GeloPremiumDaFesta.PRECO_PREMIUM
	gelo_premium.pressed.connect(func() -> void:
		GeloPremiumDaFesta.comprar()
		_atualizar())
	_acoes.add_child(gelo_premium)
	var tinta := Button.new()
	tinta.text = "TINTA DO LETREIRO (R$ %d) — com o cartaz, a venda paga 30%% a mais em vez de 15%%" % TintaDoLetreiro.PRECO_TINTA
	tinta.disabled = TintaDoLetreiro.comprada or Grana.grana < TintaDoLetreiro.PRECO_TINTA
	tinta.pressed.connect(func() -> void:
		TintaDoLetreiro.comprar()
		_atualizar())
	_acoes.add_child(tinta)
	var ficha_casa := Button.new()
	ficha_casa.text = "FICHA DA CASA (R$ %d) — com o dado, o dobra ou nada cai cara em 65%% em vez de 55%%" % FichaDaCasa.PRECO_FICHA
	ficha_casa.disabled = FichaDaCasa.comprada or Grana.grana < FichaDaCasa.PRECO_FICHA
	ficha_casa.pressed.connect(func() -> void:
		FichaDaCasa.comprar()
		_atualizar())
	_acoes.add_child(ficha_casa)
	var capa_termo := Button.new()
	capa_termo.text = "CAPA DO TERMOMETRO (R$ %d) — com o termômetro, o Calor desce 45%% mais rápido em vez de 20%%" % CapaDoTermometro.PRECO_CAPA
	capa_termo.disabled = CapaDoTermometro.comprada or Grana.grana < CapaDoTermometro.PRECO_CAPA
	capa_termo.pressed.connect(func() -> void:
		CapaDoTermometro.comprar()
		_atualizar())
	_acoes.add_child(capa_termo)
	var engradado := Button.new()
	engradado.text = "ENGRADADO DA BANCA (R$ %d) — no banquete, cada servidor sobe 2 pontos de vínculo em vez de 1" % EngradadoDaBanca.PRECO_ENGRADADO
	engradado.disabled = EngradadoDaBanca.comprada or Grana.grana < EngradadoDaBanca.PRECO_ENGRADADO
	engradado.pressed.connect(func() -> void:
		EngradadoDaBanca.comprar()
		_atualizar())
	_acoes.add_child(engradado)
	var chaveiro_sind := Button.new()
	chaveiro_sind.text = "CHAVEIRO DO SINDICATO DO FRETE (R$ %d) — frete no prazo paga R$10 a mais de gorjeta suja" % ChaveiroDoSindicatoDoFrete.PRECO_CHAVEIRO
	chaveiro_sind.disabled = ChaveiroDoSindicatoDoFrete.comprada or Grana.grana < ChaveiroDoSindicatoDoFrete.PRECO_CHAVEIRO
	chaveiro_sind.pressed.connect(func() -> void:
		ChaveiroDoSindicatoDoFrete.comprar()
		_atualizar())
	_acoes.add_child(chaveiro_sind)
	var tampa := Button.new()
	tampa.text = "TAMPA DA PANELA (R$ %d) — o óleo do baile paga R$10 a mais por unidade" % TampaDaPanela.PRECO_TAMPA
	tampa.disabled = TampaDaPanela.comprada or Grana.grana < TampaDaPanela.PRECO_TAMPA
	tampa.pressed.connect(func() -> void:
		TampaDaPanela.comprar()
		_atualizar())
	_acoes.add_child(tampa)
	var copo_duplo := Button.new()
	copo_duplo.text = "COPO DO DOSE DUPLA (R$ %d) — com o sino, a venda dupla cai em 25%% em vez de 15%%" % CopoDoDoseDupla.PRECO_COPO
	copo_duplo.disabled = CopoDoDoseDupla.comprada or Grana.grana < CopoDoDoseDupla.PRECO_COPO
	copo_duplo.pressed.connect(func() -> void:
		CopoDoDoseDupla.comprar()
		_atualizar())
	_acoes.add_child(copo_duplo)
	var retrato := Button.new()
	retrato.text = "RETRATO DO COMENDADOR (R$ %d) — cada marca de respeito rende +1 ponto no baile" % RetratoDoComendador.PRECO_RETRATO
	retrato.disabled = RetratoDoComendador.comprada or Grana.grana < RetratoDoComendador.PRECO_RETRATO
	retrato.pressed.connect(func() -> void:
		RetratoDoComendador.comprar()
		_atualizar())
	_acoes.add_child(retrato)
	var lancheira := Button.new()
	lancheira.text = "LANCHEIRA DA VO (R$ %d) — a marmita dura 5 min em vez de 3" % LancheiraDaVo.PRECO_LANCHEIRA
	lancheira.disabled = LancheiraDaVo.comprada or Grana.grana < LancheiraDaVo.PRECO_LANCHEIRA
	lancheira.pressed.connect(func() -> void:
		LancheiraDaVo.comprar()
		_atualizar())
	_acoes.add_child(lancheira)
	var fonao := Button.new()
	fonao.text = "FONAO DO CAMAROTE (R$ %d) — a gorjeta do som sobe mais R$20" % FonaoDoCamarote.PRECO_FONAO
	fonao.disabled = FonaoDoCamarote.comprada or Grana.grana < FonaoDoCamarote.PRECO_FONAO
	fonao.pressed.connect(func() -> void:
		FonaoDoCamarote.comprar()
		_atualizar())
	_acoes.add_child(fonao)
	var manjericao := Button.new()
	manjericao.text = "VASO DE MANJERICAO (R$ %d) — cada colheita do quintal rende +1 brisa" % VasoDeManjericao.PRECO_MANJERICAO
	manjericao.disabled = VasoDeManjericao.comprada or Grana.grana < VasoDeManjericao.PRECO_MANJERICAO
	manjericao.pressed.connect(func() -> void:
		VasoDeManjericao.comprar()
		_atualizar())
	_acoes.add_child(manjericao)
	var lanterna := Button.new()
	lanterna.text = "LANTERNA DA BICICLETA (R$ %d) — com a capa, a entrega fria paga R$10 a mais" % LanternaDaBicicleta.PRECO_LANTERNA
	lanterna.disabled = LanternaDaBicicleta.comprada or Grana.grana < LanternaDaBicicleta.PRECO_LANTERNA
	lanterna.pressed.connect(func() -> void:
		LanternaDaBicicleta.comprar()
		_atualizar())
	_acoes.add_child(lanterna)
	var toalha := Button.new()
	toalha.text = "TOALHA DO ISOPOR (R$ %d) — cada pacote da adega rende +1 gelada" % ToalhaDoIsopor.PRECO_TOALHA
	toalha.disabled = ToalhaDoIsopor.comprada or Grana.grana < ToalhaDoIsopor.PRECO_TOALHA
	toalha.pressed.connect(func() -> void:
		ToalhaDoIsopor.comprar()
		_atualizar())
	_acoes.add_child(toalha)
	var porta_retrato := Button.new()
	porta_retrato.text = "PORTA-RETRATO DA LAJE (R$ %d) — a palmada da ronda sai por R$6 o ponto em vez de R$7" % PortaRetratoDaLaje.PRECO_PORTA
	porta_retrato.disabled = PortaRetratoDaLaje.comprada or Grana.grana < PortaRetratoDaLaje.PRECO_PORTA
	porta_retrato.pressed.connect(func() -> void:
		PortaRetratoDaLaje.comprar()
		_atualizar())
	_acoes.add_child(porta_retrato)
	var encardedor := Button.new()
	encardedor.text = "ENCARDEDOR DO FIO (R$ %d) — com o bilhete premiado, a rifa cai em 45%% em vez de 40%%" % EncardedorDoFio.PRECO_ENCARGEIRO
	encardedor.disabled = EncardedorDoFio.comprada or Grana.grana < EncardedorDoFio.PRECO_ENCARGEIRO
	encardedor.pressed.connect(func() -> void:
		EncardedorDoFio.comprar()
		_atualizar())
	_acoes.add_child(encardedor)
	var canudo := Button.new()
	canudo.text = "CANUDO DO SALGADO (R$ %d) — com o lanche, o mutirão lava 55 de Calor em vez de 45" % CanudoDoSalgado.PRECO_CANUDO
	canudo.disabled = CanudoDoSalgado.comprada or Grana.grana < CanudoDoSalgado.PRECO_CANUDO
	canudo.pressed.connect(func() -> void:
		CanudoDoSalgado.comprar()
		_atualizar())
	_acoes.add_child(canudo)
	var almofada := Button.new()
	almofada.text = "ALMOFADA DO BANCO DE TRAS (R$ %d) — cada venda sai com +1 unidade de brisa" % AlmofadaDoBanco.PRECO_ALMOFADA
	almofada.disabled = AlmofadaDoBanco.comprada or Grana.grana < AlmofadaDoBanco.PRECO_ALMOFADA
	almofada.pressed.connect(func() -> void:
		AlmofadaDoBanco.comprar()
		_atualizar())
	_acoes.add_child(almofada)
	var copo_termico := Button.new()
	copo_termico.text = "COPO TERMICO DO BAILE (R$ %d) — com o copo do pandao, a brisa premium paga 30%% a mais em vez de 20%%" % CopoTermicoDoBaile.PRECO_COPO
	copo_termico.disabled = CopoTermicoDoBaile.comprada or Grana.grana < CopoTermicoDoBaile.PRECO_COPO
	copo_termico.pressed.connect(func() -> void:
		CopoTermicoDoBaile.comprar()
		_atualizar())
	_acoes.add_child(copo_termico)
	var comanda := Button.new()
	comanda.text = "COMANDA DO BALCAO (R$ %d) — cada pedido fechado no baile sobe +1 de vínculo da equipe" % ComandaDoBalcao.PRECO_COMANDA
	comanda.disabled = ComandaDoBalcao.comprada or Grana.grana < ComandaDoBalcao.PRECO_COMANDA
	comanda.pressed.connect(func() -> void:
		ComandaDoBalcao.comprar()
		_atualizar())
	_acoes.add_child(comanda)
	var faixa := Button.new()
	faixa.text = "FAIXA DO CORREDOR (R$ %d) — com a fita de piso, a fila do ponto anda mais 0.05 mais rápido" % FaixaDoCorredor.PRECO_FAIXA
	faixa.disabled = FaixaDoCorredor.comprada or Grana.grana < FaixaDoCorredor.PRECO_FAIXA
	faixa.pressed.connect(func() -> void:
		FaixaDoCorredor.comprar()
		_atualizar())
	_acoes.add_child(faixa)
	var bilhete_caixa := Button.new()
	bilhete_caixa.text = "BILHETE DO CAIXA (R$ %d) — a rifa paga R$15 a mais de prêmio" % BilheteDoCaixa.PRECO_BILHETE
	bilhete_caixa.disabled = BilheteDoCaixa.comprada or Grana.grana < BilheteDoCaixa.PRECO_BILHETE
	bilhete_caixa.pressed.connect(func() -> void:
		BilheteDoCaixa.comprar()
		_atualizar())
	_acoes.add_child(bilhete_caixa)
	var prensa_rifa := Button.new()
	prensa_rifa.text = "PRENSA DA RIFA (R$ %d) — cada visita rende +R$11 do numero que saia autenticado" % PrensaDaRifa.PRECO_PRENSA
	prensa_rifa.disabled = PrensaDaRifa.comprada or Grana.grana < PrensaDaRifa.PRECO_PRENSA
	prensa_rifa.pressed.connect(func() -> void:
		PrensaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(prensa_rifa)
	var cartela_rifa := Button.new()
	cartela_rifa.text = "CARTELA DA RIFA (R$ %d) — cada visita rende +R$11 da marca que nunca sai do lapis" % CartelaDaRifa.PRECO_CARTELA
	cartela_rifa.disabled = CartelaDaRifa.comprada or Grana.grana < CartelaDaRifa.PRECO_CARTELA
	cartela_rifa.pressed.connect(func() -> void:
		CartelaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(cartela_rifa)
	var bola_rifa := Button.new()
	bola_rifa.text = "BOLA DA RIFA (R$ %d) — cada visita rende +R$11 a bolinha que decidia a semana" % BolaDaRifa.PRECO_BOLA
	bola_rifa.disabled = BolaDaRifa.comprada or Grana.grana < BolaDaRifa.PRECO_BOLA
	bola_rifa.pressed.connect(func() -> void:
		BolaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(bola_rifa)
	var globo_rifa := Button.new()
	globo_rifa.text = "GLOBO DA RIFA (R$ %d) — cada visita rende +R$11 o globo que embaralhava o destino" % GloboDaRifa.PRECO_GLOBO
	globo_rifa.disabled = GloboDaRifa.comprada or Grana.grana < GloboDaRifa.PRECO_GLOBO
	globo_rifa.pressed.connect(func() -> void:
		GloboDaRifa.comprar()
		_atualizar())
	_acoes.add_child(globo_rifa)
	var banquinho_rifa := Button.new()
	banquinho_rifa.text = "BANQUINHO DA RIFA (R$ %d) — cada visita rende +R$11 o banquinho onde a tia vendia o bilhete" % BanquinhoDaRifa.PRECO_BANQUINHO
	banquinho_rifa.disabled = BanquinhoDaRifa.comprada or Grana.grana < BanquinhoDaRifa.PRECO_BANQUINHO
	banquinho_rifa.pressed.connect(func() -> void:
		BanquinhoDaRifa.comprar()
		_atualizar())
	_acoes.add_child(banquinho_rifa)
	var titulo_rifa := Button.new()
	titulo_rifa.text = "TITULO DA RIFA (R$ %d) — cada visita rende +R$11 o titulo que so saia quando dava" % TituloDaRifa.PRECO_TITULO
	titulo_rifa.disabled = TituloDaRifa.comprada or Grana.grana < TituloDaRifa.PRECO_TITULO
	titulo_rifa.pressed.connect(func() -> void:
		TituloDaRifa.comprar()
		_atualizar())
	_acoes.add_child(titulo_rifa)
	var bengala_chefao := Button.new()
	bengala_chefao.text = "BENGALA DO CHEFAO (R$ %d) — cada visita rende +R$11 a bengala que media o passo do Comendador" % BengalaDoChefao.PRECO_BENGALA
	bengala_chefao.disabled = BengalaDoChefao.comprada or Grana.grana < BengalaDoChefao.PRECO_BENGALA
	bengala_chefao.pressed.connect(func() -> void:
		BengalaDoChefao.comprar()
		_atualizar())
	_acoes.add_child(bengala_chefao)
	var cronometro_ponto := Button.new()
	cronometro_ponto.text = "CRONOMETRO DO PONTO (R$ %d) — cada visita rende +R$11 o cronometro que media o segundo da banca" % CronometroDoPonto.PRECO_CRONOMETRO
	cronometro_ponto.disabled = CronometroDoPonto.comprada or Grana.grana < CronometroDoPonto.PRECO_CRONOMETRO
	cronometro_ponto.pressed.connect(func() -> void:
		CronometroDoPonto.comprar()
		_atualizar())
	_acoes.add_child(cronometro_ponto)
	var enxada_quintal := Button.new()
	enxada_quintal.text = "ENXADA DO QUINTAL (R$ %d) — cada visita rende +R$11 a enxada que abria o cavo da horta" % EnxadaDoQuintal.PRECO_ENXADA
	enxada_quintal.disabled = EnxadaDoQuintal.comprada or Grana.grana < EnxadaDoQuintal.PRECO_ENXADA
	enxada_quintal.pressed.connect(func() -> void:
		EnxadaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(enxada_quintal)
	var gamela_sede := Button.new()
	gamela_sede.text = "GAMELA DA SEDE (R$ %d) — cada visita rende +R$11 a gamela que refrescava a agua da roda" % GamelaDaSede.PRECO_GAMELA
	gamela_sede.disabled = GamelaDaSede.comprada or Grana.grana < GamelaDaSede.PRECO_GAMELA
	gamela_sede.pressed.connect(func() -> void:
		GamelaDaSede.comprar()
		_atualizar())
	_acoes.add_child(gamela_sede)
	var tinteiro_boletim := Button.new()
	tinteiro_boletim.text = "TINTEIRO DO BOLETIM (R$ %d) — cada visita rende +R$11 o tinteiro que firmava a assinatura no fim da pagina" % TinteiroDoBoletim.PRECO_TINTEIRO
	tinteiro_boletim.disabled = TinteiroDoBoletim.comprada or Grana.grana < TinteiroDoBoletim.PRECO_TINTEIRO
	tinteiro_boletim.pressed.connect(func() -> void:
		TinteiroDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(tinteiro_boletim)
	var sacarolhas_adega := Button.new()
	sacarolhas_adega.text = "SACAROLHAS DA ADEGA (R$ %d) — cada visita rende +R$11 o saca-rolhas que abria a garrafa sem quebrar a festa" % SacaRolhasDaAdega.PRECO_SACAROLHAS
	sacarolhas_adega.disabled = SacaRolhasDaAdega.comprada or Grana.grana < SacaRolhasDaAdega.PRECO_SACAROLHAS
	sacarolhas_adega.pressed.connect(func() -> void:
		SacaRolhasDaAdega.comprar()
		_atualizar())
	_acoes.add_child(sacarolhas_adega)
	var parafuso_placa := Button.new()
	parafuso_placa.text = "PARAFUSO DA PLACA (R$ %d) — cada visita rende +R$11 o parafuso que prendia a placa direitinho no muro" % ParafusoDaPlaca.PRECO_PARAFUSO
	parafuso_placa.disabled = ParafusoDaPlaca.comprada or Grana.grana < ParafusoDaPlaca.PRECO_PARAFUSO
	parafuso_placa.pressed.connect(func() -> void:
		ParafusoDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(parafuso_placa)
	var alicate_oleo := Button.new()
	alicate_oleo.text = "ALICATE DO OLEO (R$ %d) — cada visita rende +R$11 o alicate que apertava o que ninguem conseguia" % AlicateDoOleo.PRECO_ALICATE
	alicate_oleo.disabled = AlicateDoOleo.comprada or Grana.grana < AlicateDoOleo.PRECO_ALICATE
	alicate_oleo.pressed.connect(func() -> void:
		AlicateDoOleo.comprar()
		_atualizar())
	_acoes.add_child(alicate_oleo)
	var extintor_seguro := Button.new()
	extintor_seguro.text = "EXTINTOR DO SEGURO (R$ %d) — cada visita rende +R$11 o extintor que apagava o susto antes de virar historia" % ExtintorDoSeguro.PRECO_EXTINTOR
	extintor_seguro.disabled = ExtintorDoSeguro.comprada or Grana.grana < ExtintorDoSeguro.PRECO_EXTINTOR
	extintor_seguro.pressed.connect(func() -> void:
		ExtintorDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(extintor_seguro)
	var estrela_sorte := Button.new()
	estrela_sorte.text = "ESTRELA DA SORTE (R$ %d) — cada visita rende +R$11 a estrela que brilhava na hora de apostar" % EstrelaDaSorte.PRECO_ESTRELA
	estrela_sorte.disabled = EstrelaDaSorte.comprada or Grana.grana < EstrelaDaSorte.PRECO_ESTRELA
	estrela_sorte.pressed.connect(func() -> void:
		EstrelaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(estrela_sorte)
	var poltrona_vip := Button.new()
	poltrona_vip.text = "POLTRONA DO VIP (R$ %d) — cada visita rende +R$11 a poltrona que emborcava a noite inteira no camarote" % PoltronaDoVip.PRECO_POLTRONA
	poltrona_vip.disabled = PoltronaDoVip.comprada or Grana.grana < PoltronaDoVip.PRECO_POLTRONA
	poltrona_vip.pressed.connect(func() -> void:
		PoltronaDoVip.comprar()
		_atualizar())
	_acoes.add_child(poltrona_vip)
	var tenda_eventos := Button.new()
	tenda_eventos.text = "TENDA DO EVENTOS (R$ %d) — cada visita rende +R$11 a tenda que abrigava a festa quando o ceu virava" % TendaDoEventos.PRECO_TENDA
	tenda_eventos.disabled = TendaDoEventos.comprada or Grana.grana < TendaDoEventos.PRECO_TENDA
	tenda_eventos.pressed.connect(func() -> void:
		TendaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(tenda_eventos)
	var cofrinho_rifa := Button.new()
	cofrinho_rifa.text = "COFRINHO DA RIFA (R$ %d) — cada visita rende +R$11 o cofrinho que guardava o troco que voltava pro premio" % CofrinhoDaRifa.PRECO_COFRINHO
	cofrinho_rifa.disabled = CofrinhoDaRifa.comprada or Grana.grana < CofrinhoDaRifa.PRECO_COFRINHO
	cofrinho_rifa.pressed.connect(func() -> void:
		CofrinhoDaRifa.comprar()
		_atualizar())
	_acoes.add_child(cofrinho_rifa)
	var medalha_chefao := Button.new()
	medalha_chefao.text = "MEDALHA DO CHEFAO (R$ %d) — cada visita rende +R$11 a medalha que pesava mais que qualquer discurso" % MedalhaDoChefao.PRECO_MEDALHA
	medalha_chefao.disabled = MedalhaDoChefao.comprada or Grana.grana < MedalhaDoChefao.PRECO_MEDALHA
	medalha_chefao.pressed.connect(func() -> void:
		MedalhaDoChefao.comprar()
		_atualizar())
	_acoes.add_child(medalha_chefao)
	var guardasol_ponto := Button.new()
	guardasol_ponto.text = "GUARDASOL DO PONTO (R$ %d) — cada visita rende +R$11 o guarda-sol que segurou o sol da tarde inteira" % GuardaSolDoPonto.PRECO_GUARDASOL
	guardasol_ponto.disabled = GuardaSolDoPonto.comprada or Grana.grana < GuardaSolDoPonto.PRECO_GUARDASOL
	guardasol_ponto.pressed.connect(func() -> void:
		GuardaSolDoPonto.comprar()
		_atualizar())
	_acoes.add_child(guardasol_ponto)
	var covo_quintal := Button.new()
	covo_quintal.text = "COVO DO QUINTAL (R$ %d) — cada visita rende +R$11 o covo rende o caranguejo que entrava sem pedir licenca" % CovoDoQuintal.PRECO_COVO
	covo_quintal.disabled = CovoDoQuintal.comprada or Grana.grana < CovoDoQuintal.PRECO_COVO
	covo_quintal.pressed.connect(func() -> void:
		CovoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(covo_quintal)
	var moringa_sede := Button.new()
	moringa_sede.text = "MORINGA DA SEDE (R$ %d) — cada visita rende +R$11 a moringa de barro que mantinha a agua fresca da manha a noite" % MoringaDaSede.PRECO_MORINGA
	moringa_sede.disabled = MoringaDaSede.comprada or Grana.grana < MoringaDaSede.PRECO_MORINGA
	moringa_sede.pressed.connect(func() -> void:
		MoringaDaSede.comprar()
		_atualizar())
	_acoes.add_child(moringa_sede)
	var lousa_boletim := Button.new()
	lousa_boletim.text = "LOUSA DO BOLETIM (R$ %d) — cada visita rende +R$11 a lousa onde a nota aparecia antes de virar papel" % LousaDoBoletim.PRECO_LOUSA
	lousa_boletim.disabled = LousaDoBoletim.comprada or Grana.grana < LousaDoBoletim.PRECO_LOUSA
	lousa_boletim.pressed.connect(func() -> void:
		LousaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(lousa_boletim)
	var alambique_adega := Button.new()
	alambique_adega.text = "ALAMBIQUE DA ADEGA (R$ %d) — cada visita rende +R$11 o alambique que destilava o que a roda pedia" % AlambiqueDaAdega.PRECO_ALAMBIQUE
	alambique_adega.disabled = AlambiqueDaAdega.comprada or Grana.grana < AlambiqueDaAdega.PRECO_ALAMBIQUE
	alambique_adega.pressed.connect(func() -> void:
		AlambiqueDaAdega.comprar()
		_atualizar())
	_acoes.add_child(alambique_adega)
	var trena_placa := Button.new()
	trena_placa.text = "TRENA DA PLACA (R$ %d) — cada visita rende +R$11 a trena que media a placa certa na primeira vez" % TrenaDaPlaca.PRECO_TRENA
	trena_placa.disabled = TrenaDaPlaca.comprada or Grana.grana < TrenaDaPlaca.PRECO_TRENA
	trena_placa.pressed.connect(func() -> void:
		TrenaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(trena_placa)
	var junta_oleo := Button.new()
	junta_oleo.text = "JUNTA DO OLEO (R$ %d) — cada visita rende +R$11 a junta que segurava o oleo no lugar dele" % JuntaDoOleo.PRECO_JUNTA
	junta_oleo.disabled = JuntaDoOleo.comprada or Grana.grana < JuntaDoOleo.PRECO_JUNTA
	junta_oleo.pressed.connect(func() -> void:
		JuntaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(junta_oleo)
	var macaco_seguro := Button.new()
	macaco_seguro.text = "MACACO DO SEGURO (R$ %d) — cada visita rende +R$11 o macaco que erguia o carro quando o pneu dava o adeus" % MacacoDoSeguro.PRECO_MACACO
	macaco_seguro.disabled = MacacoDoSeguro.comprada or Grana.grana < MacacoDoSeguro.PRECO_MACACO
	macaco_seguro.pressed.connect(func() -> void:
		MacacoDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(macaco_seguro)
	var cravo_sorte := Button.new()
	cravo_sorte.text = "CRAVO DA SORTE (R$ %d) — cada visita rende +R$11 o cravo que ficava no peito na hora da aposta" % CravoDaSorte.PRECO_CRAVO
	cravo_sorte.disabled = CravoDaSorte.comprada or Grana.grana < CravoDaSorte.PRECO_CRAVO
	cravo_sorte.pressed.connect(func() -> void:
		CravoDaSorte.comprar()
		_atualizar())
	_acoes.add_child(cravo_sorte)
	var cristaleira_vip := Button.new()
	cristaleira_vip.text = "CRISTALEIRA DO VIP (R$ %d) — cada visita rende +R$11 a cristaleira que guardava os trofeus do camarote" % CristaleiraDoVip.PRECO_CRISTALEIRA
	cristaleira_vip.disabled = CristaleiraDoVip.comprada or Grana.grana < CristaleiraDoVip.PRECO_CRISTALEIRA
	cristaleira_vip.pressed.connect(func() -> void:
		CristaleiraDoVip.comprar()
		_atualizar())
	_acoes.add_child(cristaleira_vip)
	var eco_eventos := Button.new()
	eco_eventos.text = "ECO DO EVENTOS (R$ %d) — cada visita rende +R$11 o eco da festa que voltava do palco" % EcoDoEventos.PRECO_ECO
	eco_eventos.disabled = EcoDoEventos.comprada or Grana.grana < EcoDoEventos.PRECO_ECO
	eco_eventos.pressed.connect(func() -> void:
		EcoDoEventos.comprar()
		_atualizar())
	_acoes.add_child(eco_eventos)
	var raspadinha_rifa := Button.new()
	raspadinha_rifa.text = "RASPADINHA DA RIFA (R$ %d) — cada visita rende +R$11 a raspadinha que saia com a moeda do troco" % RaspadinhaDaRifa.PRECO_RASPADINHA
	raspadinha_rifa.disabled = RaspadinhaDaRifa.comprada or Grana.grana < RaspadinhaDaRifa.PRECO_RASPADINHA
	raspadinha_rifa.pressed.connect(func() -> void:
		RaspadinhaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(raspadinha_rifa)
	var gravata_chefao := Button.new()
	gravata_chefao.text = "GRAVATA DO CHEFAO (R$ %d) — cada visita rende +R$11 a gravata que fechava o acordo com um no" % GravataDoChefao.PRECO_GRAVATA
	gravata_chefao.disabled = GravataDoChefao.comprada or Grana.grana < GravataDoChefao.PRECO_GRAVATA
	gravata_chefao.pressed.connect(func() -> void:
		GravataDoChefao.comprar()
		_atualizar())
	_acoes.add_child(gravata_chefao)
	var leque_ponto := Button.new()
	leque_ponto.text = "LEQUE DO PONTO (R$ %d) — cada visita rende +R$11 o leque que refrescava a fila no sol do meio-dia" % LequeDoPonto.PRECO_LEQUE
	leque_ponto.disabled = LequeDoPonto.comprada or Grana.grana < LequeDoPonto.PRECO_LEQUE
	leque_ponto.pressed.connect(func() -> void:
		LequeDoPonto.comprar()
		_atualizar())
	_acoes.add_child(leque_ponto)
	var borrifador_quintal := Button.new()
	borrifador_quintal.text = "BORRIFADOR DO QUINTAL (R$ %d) — cada visita rende +R$11 o borrifador que acordava a planta antes do sol" % BorrifadorDoQuintal.PRECO_BORRIFADOR
	borrifador_quintal.disabled = BorrifadorDoQuintal.comprada or Grana.grana < BorrifadorDoQuintal.PRECO_BORRIFADOR
	borrifador_quintal.pressed.connect(func() -> void:
		BorrifadorDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(borrifador_quintal)
	var garrafao_sede := Button.new()
	garrafao_sede.text = "GARRAFAO DA SEDE (R$ %d) — cada visita rende +R$11 o garrafao que sustentava a mesa no calor da tarde" % GarrafaoDaSede.PRECO_GARRAFAO
	garrafao_sede.disabled = GarrafaoDaSede.comprada or Grana.grana < GarrafaoDaSede.PRECO_GARRAFAO
	garrafao_sede.pressed.connect(func() -> void:
		GarrafaoDaSede.comprar()
		_atualizar())
	_acoes.add_child(garrafao_sede)
	var pauta_boletim := Button.new()
	pauta_boletim.text = "PAUTA DO BOLETIM (R$ %d) — cada visita rende +R$11 a pauta que mantinha a conta alinhada na lousa" % PautaDoBoletim.PRECO_PAUTA
	pauta_boletim.disabled = PautaDoBoletim.comprada or Grana.grana < PautaDoBoletim.PRECO_PAUTA
	pauta_boletim.pressed.connect(func() -> void:
		PautaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(pauta_boletim)
	var destilado_adega := Button.new()
	destilado_adega.text = "DESTILADO DA ADEGA (R$ %d) — cada visita rende +R$11 o destilado que a roda inteira reconhecia pelo nome" % DestiladoDaAdega.PRECO_DESTILADO
	destilado_adega.disabled = DestiladoDaAdega.comprada or Grana.grana < DestiladoDaAdega.PRECO_DESTILADO
	destilado_adega.pressed.connect(func() -> void:
		DestiladoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(destilado_adega)
	var esquadro_placas := Button.new()
	esquadro_placas.text = "ESQUADRO DA PLACA (R$ %d) — cada visita rende +R$11 o esquadro que deixava a letra de joelhos de tão reta" % EsquadroDaPlaca.PRECO_ESQUADRO
	esquadro_placas.disabled = EsquadroDaPlaca.comprada or Grana.grana < EsquadroDaPlaca.PRECO_ESQUADRO
	esquadro_placas.pressed.connect(func() -> void:
		EsquadroDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(esquadro_placas)
	var dosador_oleo := Button.new()
	dosador_oleo.text = "DOSADOR DO OLEO (R$ %d) — cada visita rende +R$11 o dosador que media a gota certa sem desperdicio" % DosadorDoOleo.PRECO_DOSADOR
	dosador_oleo.disabled = DosadorDoOleo.comprada or Grana.grana < DosadorDoOleo.PRECO_DOSADOR
	dosador_oleo.pressed.connect(func() -> void:
		DosadorDoOleo.comprar()
		_atualizar())
	_acoes.add_child(dosador_oleo)
	var capacete_seguro := Button.new()
	capacete_seguro.text = "CAPACETE DO SEGURO (R$ %d) — cada visita rende +R$11 o capacete que ia junto na guinada sem pedir nada" % CapaceteDoSeguro.PRECO_CAPACETE
	capacete_seguro.disabled = CapaceteDoSeguro.comprada or Grana.grana < CapaceteDoSeguro.PRECO_CAPACETE
	capacete_seguro.pressed.connect(func() -> void:
		CapaceteDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(capacete_seguro)
	var figa_sorte := Button.new()
	figa_sorte.text = "FIGA DA SORTE (R$ %d) — cada visita rende +R$11 a figa que fechava o corpo contra o azar do dado" % FigaDaSorte.PRECO_FIGA
	figa_sorte.disabled = FigaDaSorte.comprada or Grana.grana < FigaDaSorte.PRECO_FIGA
	figa_sorte.pressed.connect(func() -> void:
		FigaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(figa_sorte)
	var alcapa_vip := Button.new()
	alcapa_vip.text = "ALCAPA DO VIP (R$ %d) — cada visita rende +R$11 a alcapa que segurava o casaco da Dona Sol no camarote" % AlcapaDoVip.PRECO_ALCAPA
	alcapa_vip.disabled = AlcapaDoVip.comprada or Grana.grana < AlcapaDoVip.PRECO_ALCAPA
	alcapa_vip.pressed.connect(func() -> void:
		AlcapaDoVip.comprar()
		_atualizar())
	_acoes.add_child(alcapa_vip)
	var holofote_eventos := Button.new()
	holofote_eventos.text = "HOLOFOTE DO EVENTOS (R$ %d) — cada visita rende +R$11 o holofote que riscava o ceu chamando a rua inteira" % HolofoteDoEventos.PRECO_HOLOFOTE
	holofote_eventos.disabled = HolofoteDoEventos.comprada or Grana.grana < HolofoteDoEventos.PRECO_HOLOFOTE
	holofote_eventos.pressed.connect(func() -> void:
		HolofoteDoEventos.comprar()
		_atualizar())
	_acoes.add_child(holofote_eventos)
	var pandeiro_rifa := Button.new()
	pandeiro_rifa.text = "PANDEIRO DA RIFA (R$ %d) — cada visita rende +R$11 o pandeiro que tocava a roda ate o bilhete esgotar" % PandeiroDaRifa.PRECO_PANDEIRO
	pandeiro_rifa.disabled = PandeiroDaRifa.comprada or Grana.grana < PandeiroDaRifa.PRECO_PANDEIRO
	pandeiro_rifa.pressed.connect(func() -> void:
		PandeiroDaRifa.comprar()
		_atualizar())
	_acoes.add_child(pandeiro_rifa)
	var tramela_chefao := Button.new()
	tramela_chefao.text = "TRAMELA DO CHEFAO (R$ %d) — cada visita rende +R$11 a tramela que abria a porta fechada da mesa grande" % TramelaDoChefao.PRECO_TRAMELA
	tramela_chefao.disabled = TramelaDoChefao.comprada or Grana.grana < TramelaDoChefao.PRECO_TRAMELA
	tramela_chefao.pressed.connect(func() -> void:
		TramelaDoChefao.comprar()
		_atualizar())
	_acoes.add_child(tramela_chefao)
	var banqueta_ponto := Button.new()
	banqueta_ponto.text = "BANQUETA DO PONTO (R$ %d) — cada visita rende +R$11 a banqueta que descansava a perna do fregues fiel" % BanquetaDoPonto.PRECO_BANQUETA
	banqueta_ponto.disabled = BanquetaDoPonto.comprada or Grana.grana < BanquetaDoPonto.PRECO_BANQUETA
	banqueta_ponto.pressed.connect(func() -> void:
		BanquetaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(banqueta_ponto)
	var galinheiro_quintal := Button.new()
	galinheiro_quintal.text = "GALINHEIRO DO QUINTAL (R$ %d) — cada visita rende +R$11 o galinheiro que acordava o quintal com o ovo do dia" % GalinheiroDoQuintal.PRECO_GALINHEIRO
	galinheiro_quintal.disabled = GalinheiroDoQuintal.comprada or Grana.grana < GalinheiroDoQuintal.PRECO_GALINHEIRO
	galinheiro_quintal.pressed.connect(func() -> void:
		GalinheiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(galinheiro_quintal)
	var quartinha_sede := Button.new()
	quartinha_sede.text = "QUARTINHA DA SEDE (R$ %d) — cada visita rende +R$11 a quartinha que deixava a agua no ponto pro fregues" % QuartinhaDaSede.PRECO_QUARTINHA
	quartinha_sede.disabled = QuartinhaDaSede.comprada or Grana.grana < QuartinhaDaSede.PRECO_QUARTINHA
	quartinha_sede.pressed.connect(func() -> void:
		QuartinhaDaSede.comprar()
		_atualizar())
	_acoes.add_child(quartinha_sede)
	var clampo_boletim := Button.new()
	clampo_boletim.text = "CLAMPO DO BOLETIM (R$ %d) — cada visita rende +R$11 o clampo que juntava as notas que nao podiam se perder" % ClampoDoBoletim.PRECO_CLAMPO
	clampo_boletim.disabled = ClampoDoBoletim.comprada or Grana.grana < ClampoDoBoletim.PRECO_CLAMPO
	clampo_boletim.pressed.connect(func() -> void:
		ClampoDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(clampo_boletim)
	var pipa_adega := Button.new()
	pipa_adega.text = "PIPA DA ADEGA (R$ %d) — cada visita rende +R$11 a pipa de vinho que guardava o melhor da safra" % PipaDaAdega.PRECO_PIPA
	pipa_adega.disabled = PipaDaAdega.comprada or Grana.grana < PipaDaAdega.PRECO_PIPA
	pipa_adega.pressed.connect(func() -> void:
		PipaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(pipa_adega)
	var broca_placa := Button.new()
	broca_placa.text = "BROCA DA PLACA (R$ %d) — cada visita rende +R$11 a broca que furava a parede sem rachar o letreiro" % BrocaDaPlaca.PRECO_BROCA
	broca_placa.disabled = BrocaDaPlaca.comprada or Grana.grana < BrocaDaPlaca.PRECO_BROCA
	broca_placa.pressed.connect(func() -> void:
		BrocaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(broca_placa)
	var carter_oleo := Button.new()
	carter_oleo.text = "CARTER DO OLEO (R$ %d) — cada visita rende +R$11 o carter que segurava o oleo sem vazar na garagem" % CarterDoOleo.PRECO_CARTER
	carter_oleo.disabled = CarterDoOleo.comprada or Grana.grana < CarterDoOleo.PRECO_CARTER
	carter_oleo.pressed.connect(func() -> void:
		CarterDoOleo.comprar()
		_atualizar())
	_acoes.add_child(carter_oleo)
	var airbag_seguro := Button.new()
	airbag_seguro.text = "AIRBAG DO SEGURO (R$ %d) — cada visita rende +R$11 o airbag que abria na hora certa e salvava a corrida" % AirbagDoSeguro.PRECO_AIRBAG
	airbag_seguro.disabled = AirbagDoSeguro.comprada or Grana.grana < AirbagDoSeguro.PRECO_AIRBAG
	airbag_seguro.pressed.connect(func() -> void:
		AirbagDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(airbag_seguro)
	var medalhinha_sorte := Button.new()
	medalhinha_sorte.text = "MEDALHINHA DA SORTE (R$ %d) — cada visita rende +R$11 a medalhinha que o craque beijava antes de apostar" % MedalhinhaDaSorte.PRECO_MEDALHINHA
	medalhinha_sorte.disabled = MedalhinhaDaSorte.comprada or Grana.grana < MedalhinhaDaSorte.PRECO_MEDALHINHA
	medalhinha_sorte.pressed.connect(func() -> void:
		MedalhinhaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(medalhinha_sorte)
	var xicara_vip := Button.new()
	xicara_vip.text = "XICARA DO VIP (R$ %d) — cada visita rende +R$11 a xicara de porcelana que o camarote servia sem pedir" % XicaraDoVip.PRECO_XICARA
	xicara_vip.disabled = XicaraDoVip.comprada or Grana.grana < XicaraDoVip.PRECO_XICARA
	xicara_vip.pressed.connect(func() -> void:
		XicaraDoVip.comprar()
		_atualizar())
	_acoes.add_child(xicara_vip)
	var salgadinho_vip := Button.new()
	salgadinho_vip.text = "SALGADINHO DO VIP (R$ %d) — cada visita rende +R$11 o salgadinho quente que chegava na mesa sem ninguem pedir" % SalgadinhoDoVip.PRECO_SALGADINHO
	salgadinho_vip.disabled = SalgadinhoDoVip.comprada or Grana.grana < SalgadinhoDoVip.PRECO_SALGADINHO
	salgadinho_vip.pressed.connect(func() -> void:
		SalgadinhoDoVip.comprar()
		_atualizar())
	_acoes.add_child(salgadinho_vip)
	var coquetel_vip := Button.new()
	coquetel_vip.text = "COQUETEL DO VIP (R$ %d) — cada visita rende +R$11 o coquetel com dois guardanapos que so o camarote servia" % CoquetelDoVip.PRECO_COQUETEL
	coquetel_vip.disabled = CoquetelDoVip.comprada or Grana.grana < CoquetelDoVip.PRECO_COQUETEL
	coquetel_vip.pressed.connect(func() -> void:
		CoquetelDoVip.comprar()
		_atualizar())
	_acoes.add_child(coquetel_vip)
	var torradinha_vip := Button.new()
	torradinha_vip.text = "TORRADINHA DO VIP (R$ %d) — cada visita rende +R$11 a torradinha que vinha do lado do coquetel e ninguem pedia a conta" % TorradinhaDoVip.PRECO_TORRADINHA
	torradinha_vip.disabled = TorradinhaDoVip.comprada or Grana.grana < TorradinhaDoVip.PRECO_TORRADINHA
	torradinha_vip.pressed.connect(func() -> void:
		TorradinhaDoVip.comprar()
		_atualizar())
	_acoes.add_child(torradinha_vip)
	var microfone_eventos := Button.new()
	microfone_eventos.text = "MICROFONE DO EVENTOS (R$ %d) — cada visita rende +R$11 o microfone que anunciava o sorteio e a rua parava pra ouvir" % MicrofoneDoEventos.PRECO_MICROFONE
	microfone_eventos.disabled = MicrofoneDoEventos.comprada or Grana.grana < MicrofoneDoEventos.PRECO_MICROFONE
	microfone_eventos.pressed.connect(func() -> void:
		MicrofoneDoEventos.comprar()
		_atualizar())
	_acoes.add_child(microfone_eventos)
	var mastro_eventos := Button.new()
	mastro_eventos.text = "MASTRO DO EVENTOS (R$ %d) — cada visita rende +R$11 o mastro que erguia a bandeira da festa e a rua inteira via de longe" % MastroDoEventos.PRECO_MASTRO
	mastro_eventos.disabled = MastroDoEventos.comprada or Grana.grana < MastroDoEventos.PRECO_MASTRO
	mastro_eventos.pressed.connect(func() -> void:
		MastroDoEventos.comprar()
		_atualizar())
	_acoes.add_child(mastro_eventos)
	var palanque_eventos := Button.new()
	palanque_eventos.text = "PALANQUE DO EVENTOS (R$ %d) — cada visita rende +R$11 o palanque de madeira onde a festa inteira cabia pra ver o premio" % PalanqueDoEventos.PRECO_PALANQUE
	palanque_eventos.disabled = PalanqueDoEventos.comprada or Grana.grana < PalanqueDoEventos.PRECO_PALANQUE
	palanque_eventos.pressed.connect(func() -> void:
		PalanqueDoEventos.comprar()
		_atualizar())
	_acoes.add_child(palanque_eventos)
	var tocha_eventos := Button.new()
	tocha_eventos.text = "TOCHA DO EVENTOS (R$ %d) — cada visita rende +R$11 a tocha que iluminava a entrada e anunciava que a festa começou" % TochaDoEventos.PRECO_TOCHA
	tocha_eventos.disabled = TochaDoEventos.comprada or Grana.grana < TochaDoEventos.PRECO_TOCHA
	tocha_eventos.pressed.connect(func() -> void:
		TochaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(tocha_eventos)
	var almofadinha_rifa := Button.new()
	almofadinha_rifa.text = "ALMOFADINHA DA RIFA (R$ %d) — cada visita rende +R$11 a almofadinha que era o premio que todo mundo queria tirar" % AlmofadinhaDaRifa.PRECO_ALMOFADINHA
	almofadinha_rifa.disabled = AlmofadinhaDaRifa.comprada or Grana.grana < AlmofadinhaDaRifa.PRECO_ALMOFADINHA
	almofadinha_rifa.pressed.connect(func() -> void:
		AlmofadinhaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(almofadinha_rifa)
	var roleta_rifa := Button.new()
	roleta_rifa.text = "ROLETA DA RIFA (R$ %d) — cada visita rende +R$11 a roleta de madeira que girava no meio da festa e todo mundo aposta" % RoletaDaRifa.PRECO_ROLETA
	roleta_rifa.disabled = RoletaDaRifa.comprada or Grana.grana < RoletaDaRifa.PRECO_ROLETA
	roleta_rifa.pressed.connect(func() -> void:
		RoletaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(roleta_rifa)
	var cesta_rifa := Button.new()
	cesta_rifa.text = "CESTA DA RIFA (R$ %d) — cada visita rende +R$11 a cesta cheia de quitutes que virava o premio principal da rifa" % CestaDaRifa.PRECO_CESTA
	cesta_rifa.disabled = CestaDaRifa.comprada or Grana.grana < CestaDaRifa.PRECO_CESTA
	cesta_rifa.pressed.connect(func() -> void:
		CestaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(cesta_rifa)
	var cordinha_rifa := Button.new()
	cordinha_rifa.text = "CORDINHA DA RIFA (R$ %d) — cada visita rende +R$11 a cordinha que pendurava os numeros e o sorteio ficava na vista de todos" % CordinhaDaRifa.PRECO_CORDINHA
	cordinha_rifa.disabled = CordinhaDaRifa.comprada or Grana.grana < CordinhaDaRifa.PRECO_CORDINHA
	cordinha_rifa.pressed.connect(func() -> void:
		CordinhaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(cordinha_rifa)
	var panama_chefao := Button.new()
	panama_chefao.text = "PANAMA DO CHEFAO (R$ %d) — cada visita rende +R$11 o chapéu panamá que o chefe so tirava pra cumprimentar" % PanamaDoChefao.PRECO_PANAMA
	panama_chefao.disabled = PanamaDoChefao.comprada or Grana.grana < PanamaDoChefao.PRECO_PANAMA
	panama_chefao.pressed.connect(func() -> void:
		PanamaDoChefao.comprar()
		_atualizar())
	_acoes.add_child(panama_chefao)
	var bigode_chefao := Button.new()
	bigode_chefao.text = "BIGODE DO CHEFAO (R$ %d) — cada visita rende +R$11 o bigode aparado que impunha respeito antes de qualquer aperto de mao" % BigodeDoChefao.PRECO_BIGODE
	bigode_chefao.disabled = BigodeDoChefao.comprada or Grana.grana < BigodeDoChefao.PRECO_BIGODE
	bigode_chefao.pressed.connect(func() -> void:
		BigodeDoChefao.comprar()
		_atualizar())
	_acoes.add_child(bigode_chefao)
	var abotoadura_chefao := Button.new()
	abotoadura_chefao.text = "ABOTOADURA DO CHEFAO (R$ %d) — cada visita rende +R$11 a abotoadura de prata que fechava a manga do terno de quem manda" % AbotoaduraDoChefao.PRECO_ABOTOADURA
	abotoadura_chefao.disabled = AbotoaduraDoChefao.comprada or Grana.grana < AbotoaduraDoChefao.PRECO_ABOTOADURA
	abotoadura_chefao.pressed.connect(func() -> void:
		AbotoaduraDoChefao.comprar()
		_atualizar())
	_acoes.add_child(abotoadura_chefao)
	var cavanhaque_chefao := Button.new()
	cavanhaque_chefao.text = "CAVANHAQUE DO CHEFAO (R$ %d) — cada visita rende +R$11 o cavanhaque que o chefao aparava todo domingo e virava respeito" % CavanhaqueDoChefao.PRECO_CAVANHAQUE
	cavanhaque_chefao.disabled = CavanhaqueDoChefao.comprada or Grana.grana < CavanhaqueDoChefao.PRECO_CAVANHAQUE
	cavanhaque_chefao.pressed.connect(func() -> void:
		CavanhaqueDoChefao.comprar()
		_atualizar())
	_acoes.add_child(cavanhaque_chefao)
	var quiosque_ponto := Button.new()
	quiosque_ponto.text = "QUIOSQUE DO PONTO (R$ %d) — cada visita rende +R$11 o quiosque que dava sombra e clientela pro ponto inteiro" % QuiosqueDoPonto.PRECO_QUIOSQUE
	quiosque_ponto.disabled = QuiosqueDoPonto.comprada or Grana.grana < QuiosqueDoPonto.PRECO_QUIOSQUE
	quiosque_ponto.pressed.connect(func() -> void:
		QuiosqueDoPonto.comprar()
		_atualizar())
	_acoes.add_child(quiosque_ponto)
	var palhinha_ponto := Button.new()
	palhinha_ponto.text = "PALHINHA DO PONTO (R$ %d) — cada visita rende +R$11 a palhinha remendada do banco que segurava o expediente inteiro" % PalhinhaDoPonto.PRECO_PALHINHA
	palhinha_ponto.disabled = PalhinhaDoPonto.comprada or Grana.grana < PalhinhaDoPonto.PRECO_PALHINHA
	palhinha_ponto.pressed.connect(func() -> void:
		PalhinhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(palhinha_ponto)
	var vassourinha_ponto := Button.new()
	vassourinha_ponto.text = "VASSOURINHA DO PONTO (R$ %d) — cada visita rende +R$11 a vassourinha que deixava o ponto limpo antes da primeira clientela" % VassourinhaDoPonto.PRECO_VASSOURINHA
	vassourinha_ponto.disabled = VassourinhaDoPonto.comprada or Grana.grana < VassourinhaDoPonto.PRECO_VASSOURINHA
	vassourinha_ponto.pressed.connect(func() -> void:
		VassourinhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(vassourinha_ponto)
	var plantinha_ponto := Button.new()
	plantinha_ponto.text = "PLANTINHA DO PONTO (R$ %d) — cada visita rende +R$11 a plantinha na janela que fazia o ponto parecer casa de gente" % PlantinhaDoPonto.PRECO_PLANTINHA
	plantinha_ponto.disabled = PlantinhaDoPonto.comprada or Grana.grana < PlantinhaDoPonto.PRECO_PLANTINHA
	plantinha_ponto.pressed.connect(func() -> void:
		PlantinhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(plantinha_ponto)
	var sarrafo_quintal := Button.new()
	sarrafo_quintal.text = "SARRAFO DO QUINTAL (R$ %d) — cada visita rende +R$11 o sarrafo que cercou a horta e protegeu a mudinha do vento" % SarrafoDoQuintal.PRECO_SARRAFO
	sarrafo_quintal.disabled = SarrafoDoQuintal.comprada or Grana.grana < SarrafoDoQuintal.PRECO_SARRAFO
	sarrafo_quintal.pressed.connect(func() -> void:
		SarrafoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(sarrafo_quintal)
	var adubinho_quintal := Button.new()
	adubinho_quintal.text = "ADUBINHO DO QUINTAL (R$ %d) — cada visita rende +R$11 o adubinho que fazia a horta render o dobro na temporada" % AdubinhoDoQuintal.PRECO_ADUBINHO
	adubinho_quintal.disabled = AdubinhoDoQuintal.comprada or Grana.grana < AdubinhoDoQuintal.PRECO_ADUBINHO
	adubinho_quintal.pressed.connect(func() -> void:
		AdubinhoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(adubinho_quintal)
	var girassol_quintal := Button.new()
	girassol_quintal.text = "GIRASSOL DO QUINTAL (R$ %d) — cada visita rende +R$11 o girassol que virava pro sol e alegrava o quintal todo" % GirassolDoQuintal.PRECO_GIRASSOL
	girassol_quintal.disabled = GirassolDoQuintal.comprada or Grana.grana < GirassolDoQuintal.PRECO_GIRASSOL
	girassol_quintal.pressed.connect(func() -> void:
		GirassolDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(girassol_quintal)
	var pe_de_cabra_quintal := Button.new()
	pe_de_cabra_quintal.text = "PE DE CABRA DO QUINTAL (R$ %d) — cada visita rende +R$11 o pe de cabra que arrancava toco e abria espaco pra horta crescer" % PeDeCabraDoQuintal.PRECO_PEDECABRA
	pe_de_cabra_quintal.disabled = PeDeCabraDoQuintal.comprada or Grana.grana < PeDeCabraDoQuintal.PRECO_PEDECABRA
	pe_de_cabra_quintal.pressed.connect(func() -> void:
		PeDeCabraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(pe_de_cabra_quintal)
	var mateira_sede := Button.new()
	mateira_sede.text = "MATEIRA DA SEDE (R$ %d) — cada visita rende +R$11 a mateira que mantinha a agua quente pro chimarrao da roda" % MateiraDaSede.PRECO_MATEIRA
	mateira_sede.disabled = MateiraDaSede.comprada or Grana.grana < MateiraDaSede.PRECO_MATEIRA
	mateira_sede.pressed.connect(func() -> void:
		MateiraDaSede.comprar()
		_atualizar())
	_acoes.add_child(mateira_sede)
	var suqueira_sede := Button.new()
	suqueira_sede.text = "SUQUEIRA DA SEDE (R$ %d) — cada visita rende +R$11 a suqueira gelada que ficava na porta e todo mundo tomava um gole" % SuqueiraDaSede.PRECO_SUQUEIRA
	suqueira_sede.disabled = SuqueiraDaSede.comprada or Grana.grana < SuqueiraDaSede.PRECO_SUQUEIRA
	suqueira_sede.pressed.connect(func() -> void:
		SuqueiraDaSede.comprar()
		_atualizar())
	_acoes.add_child(suqueira_sede)
	var cervejeira_sede := Button.new()
	cervejeira_sede.text = "CERVEJEIRA DA SEDE (R$ %d) — cada visita rende +R$11 a cervejeira que gelava a loira que fechava o dia no balcao" % CervejeiraDaSede.PRECO_CERVEJEIRA
	cervejeira_sede.disabled = CervejeiraDaSede.comprada or Grana.grana < CervejeiraDaSede.PRECO_CERVEJEIRA
	cervejeira_sede.pressed.connect(func() -> void:
		CervejeiraDaSede.comprar()
		_atualizar())
	_acoes.add_child(cervejeira_sede)
	var pipoquinha_sede := Button.new()
	pipoquinha_sede.text = "PIPOQUINHA DA SEDE (R$ %d) — cada visita rende +R$11 a pipoquinha que estourava no fogao e a roda ficava ate tarde" % PipoquinhaDaSede.PRECO_PIPOQUINHA
	pipoquinha_sede.disabled = PipoquinhaDaSede.comprada or Grana.grana < PipoquinhaDaSede.PRECO_PIPOQUINHA
	pipoquinha_sede.pressed.connect(func() -> void:
		PipoquinhaDaSede.comprar()
		_atualizar())
	_acoes.add_child(pipoquinha_sede)
	var agenda_boletim := Button.new()
	agenda_boletim.text = "AGENDA DO BOLETIM (R$ %d) — cada visita rende +R$11 a agenda que anotava quem devia e quando voltava" % AgendaDoBoletim.PRECO_AGENDA
	agenda_boletim.disabled = AgendaDoBoletim.comprada or Grana.grana < AgendaDoBoletim.PRECO_AGENDA
	agenda_boletim.pressed.connect(func() -> void:
		AgendaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(agenda_boletim)
	var borrao_boletim := Button.new()
	borrao_boletim.text = "BORRÃO DO BOLETIM (R$ %d) — cada visita rende +R$11 o borrão de tinta que riscava o fiado pago e virava marca de confiança" % BorraoDoBoletim.PRECO_BORRAO
	borrao_boletim.disabled = BorraoDoBoletim.comprada or Grana.grana < BorraoDoBoletim.PRECO_BORRAO
	borrao_boletim.pressed.connect(func() -> void:
		BorraoDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(borrao_boletim)
	var carimbo_boletim := Button.new()
	carimbo_boletim.text = "CARIMBO DO BOLETIM (R$ %d) — cada visita rende +R$11 o carimbo que selava o fiado pago e ninguem discutia mais" % CarimboDoBoletim.PRECO_CARIMBO
	carimbo_boletim.disabled = CarimboDoBoletim.comprada or Grana.grana < CarimboDoBoletim.PRECO_CARIMBO
	carimbo_boletim.pressed.connect(func() -> void:
		CarimboDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(carimbo_boletim)
	var duplicata_boletim := Button.new()
	duplicata_boletim.text = "DUPLICATA DO BOLETIM (R$ %d) — cada visita rende +R$11 a duplicata em duas vias que acabou com a discussao do fiado" % DuplicataDoBoletim.PRECO_DUPLICATA
	duplicata_boletim.disabled = DuplicataDoBoletim.comprada or Grana.grana < DuplicataDoBoletim.PRECO_DUPLICATA
	duplicata_boletim.pressed.connect(func() -> void:
		DuplicataDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(duplicata_boletim)
	var garrafeira_adega := Button.new()
	garrafeira_adega.text = "GARRAFEIRA DA ADEGA (R$ %d) — cada visita rende +R$11 a garrafeira que guardava a garrafa boa pro dia de festa" % GarrafeiraDaAdega.PRECO_GARRAFEIRA
	garrafeira_adega.disabled = GarrafeiraDaAdega.comprada or Grana.grana < GarrafeiraDaAdega.PRECO_GARRAFEIRA
	garrafeira_adega.pressed.connect(func() -> void:
		GarrafeiraDaAdega.comprar()
		_atualizar())
	_acoes.add_child(garrafeira_adega)
	var cocho_adega := Button.new()
	cocho_adega.text = "COCHO DA ADEGA (R$ %d) — cada visita rende +R$11 o cocho de barro onde a cerveja gelava e a roda ficava ate tarde" % CochoDaAdega.PRECO_COCHO
	cocho_adega.disabled = CochoDaAdega.comprada or Grana.grana < CochoDaAdega.PRECO_COCHO
	cocho_adega.pressed.connect(func() -> void:
		CochoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(cocho_adega)
	var conhaque_adega := Button.new()
	conhaque_adega.text = "CONHAQUE DA ADEGA (R$ %d) — cada visita rende +R$11 o conhaque que espantava o frio da madrugada na adega" % ConhaqueDaAdega.PRECO_CONHAQUE
	conhaque_adega.disabled = ConhaqueDaAdega.comprada or Grana.grana < ConhaqueDaAdega.PRECO_CONHAQUE
	conhaque_adega.pressed.connect(func() -> void:
		ConhaqueDaAdega.comprar()
		_atualizar())
	_acoes.add_child(conhaque_adega)
	var licor_adega := Button.new()
	licor_adega.text = "LICOR DA ADEGA (R$ %d) — cada visita rende +R$11 o licor caseiro que a vovinha deixava descansando no fundo da adega" % LicorDaAdega.PRECO_LICOR
	licor_adega.disabled = LicorDaAdega.comprada or Grana.grana < LicorDaAdega.PRECO_LICOR
	licor_adega.pressed.connect(func() -> void:
		LicorDaAdega.comprar()
		_atualizar())
	_acoes.add_child(licor_adega)
	var bucha_placa := Button.new()
	bucha_placa.text = "BUCHA DA PLACA (R$ %d) — cada visita rende +R$11 a bucha que segurava o parafuso e a placa no lugar" % BuchaDaPlaca.PRECO_BUCHA
	bucha_placa.disabled = BuchaDaPlaca.comprada or Grana.grana < BuchaDaPlaca.PRECO_BUCHA
	bucha_placa.pressed.connect(func() -> void:
		BuchaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(bucha_placa)
	var rebite_placa := Button.new()
	rebite_placa.text = "REBITE DA PLACA (R$ %d) — cada visita rende +R$11 o rebite de cobre que segurava a placa contra vento e tempo" % RebiteDaPlaca.PRECO_REBITE
	rebite_placa.disabled = RebiteDaPlaca.comprada or Grana.grana < RebiteDaPlaca.PRECO_REBITE
	rebite_placa.pressed.connect(func() -> void:
		RebiteDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(rebite_placa)
	var lixa_placa := Button.new()
	lixa_placa.text = "LIXA DA PLACA (R$ %d) — cada visita rende +R$11 a lixa que deixava a placa lisa e pronta pro verniz novo" % LixaDaPlaca.PRECO_LIXA
	lixa_placa.disabled = LixaDaPlaca.comprada or Grana.grana < LixaDaPlaca.PRECO_LIXA
	lixa_placa.pressed.connect(func() -> void:
		LixaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(lixa_placa)
	var esmeril_placa := Button.new()
	esmeril_placa.text = "ESMERIL DA PLACA (R$ %d) — cada visita rende +R$11 o esmeril que deixava a placa brilhando igual espelho na banca" % EsmerilDaPlaca.PRECO_ESMERIL
	esmeril_placa.disabled = EsmerilDaPlaca.comprada or Grana.grana < EsmerilDaPlaca.PRECO_ESMERIL
	esmeril_placa.pressed.connect(func() -> void:
		EsmerilDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(esmeril_placa)
	var graxa_oleo := Button.new()
	graxa_oleo.text = "GRAXA DO OLEO (R$ %d) — cada visita rende +R$11 a graxa que fazia o motor girar macio ate de madrugada" % GraxaDoOleo.PRECO_GRAXA
	graxa_oleo.disabled = GraxaDoOleo.comprada or Grana.grana < GraxaDoOleo.PRECO_GRAXA
	graxa_oleo.pressed.connect(func() -> void:
		GraxaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(graxa_oleo)
	var parabrisa_seguro := Button.new()
	parabrisa_seguro.text = "PARABRISA DO SEGURO (R$ %d) — cada visita rende +R$11 o parabrisa novo que o seguro cobriu sem chororo" % ParabrisaDoSeguro.PRECO_PARABRISA
	parabrisa_seguro.disabled = ParabrisaDoSeguro.comprada or Grana.grana < ParabrisaDoSeguro.PRECO_PARABRISA
	parabrisa_seguro.pressed.connect(func() -> void:
		ParabrisaDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(parabrisa_seguro)
	var ferradurinha_sorte := Button.new()
	ferradurinha_sorte.text = "FERRADURINHA DA SORTE (R$ %d) — cada visita rende +R$11 a ferradurinha na porta que o povo dizia que puxava freguesia" % FerradurinhaDaSorte.PRECO_FERRADURINHA
	ferradurinha_sorte.disabled = FerradurinhaDaSorte.comprada or Grana.grana < FerradurinhaDaSorte.PRECO_FERRADURINHA
	ferradurinha_sorte.pressed.connect(func() -> void:
		FerradurinhaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(ferradurinha_sorte)
	var sorvetinho_vip := Button.new()
	sorvetinho_vip.text = "SORVETINHO DO VIP (R$ %d) — cada visita rende +R$11 o sorvetinho que a casa oferecia pro cliente VIP no calor" % SorvetinhoDoVip.PRECO_SORVETINHO
	sorvetinho_vip.disabled = SorvetinhoDoVip.comprada or Grana.grana < SorvetinhoDoVip.PRECO_SORVETINHO
	sorvetinho_vip.pressed.connect(func() -> void:
		SorvetinhoDoVip.comprar()
		_atualizar())
	_acoes.add_child(sorvetinho_vip)
	var cotufa_eventos := Button.new()
	cotufa_eventos.text = "COTUFA DO EVENTOS (R$ %d) — cada visita rende +R$11 a pipoca da cotufa que o povo petiscava de mao em mao na festa" % CotufaDoEventos.PRECO_COTUFA
	cotufa_eventos.disabled = CotufaDoEventos.comprada or Grana.grana < CotufaDoEventos.PRECO_COTUFA
	cotufa_eventos.pressed.connect(func() -> void:
		CotufaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(cotufa_eventos)
	var fichinha_rifa := Button.new()
	fichinha_rifa.text = "FICHA DA RIFA (R$ %d) — cada visita rende +R$11 a fichinha numerada que a vizinhanca comprava fiado no caderno" % FichinhaDaRifa.PRECO_FICHA
	fichinha_rifa.disabled = FichinhaDaRifa.comprada or Grana.grana < FichinhaDaRifa.PRECO_FICHA
	fichinha_rifa.pressed.connect(func() -> void:
		FichinhaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(fichinha_rifa)
	var cartola_chefao := Button.new()
	cartola_chefao.text = "CARTOLA DO CHEFAO (R$ %d) — cada visita rende +R$11 a cartola que o chefe tirava do cabecote quando chegava gente grande" % CartolaDoChefao.PRECO_CARTOLA
	cartola_chefao.disabled = CartolaDoChefao.comprada or Grana.grana < CartolaDoChefao.PRECO_CARTOLA
	cartola_chefao.pressed.connect(func() -> void:
		CartolaDoChefao.comprar()
		_atualizar())
	_acoes.add_child(cartola_chefao)
	var palmeira_ponto := Button.new()
	palmeira_ponto.text = "PALMEIRA DO PONTO (R$ %d) — cada visita rende +R$11 a palmeirinha de vaso que dava jeito de litoral na entrada do ponto" % PalmeiraDoPonto.PRECO_PALMEIRA
	palmeira_ponto.disabled = PalmeiraDoPonto.comprada or Grana.grana < PalmeiraDoPonto.PRECO_PALMEIRA
	palmeira_ponto.pressed.connect(func() -> void:
		PalmeiraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(palmeira_ponto)
	var cipo_quintal := Button.new()
	cipo_quintal.text = "CIPO DO QUINTAL (R$ %d) — cada visita rende +R$11 o cipo que subiu no sarrafo e deu sombra de graca pro quintal" % CipoDoQuintal.PRECO_CIPO
	cipo_quintal.disabled = CipoDoQuintal.comprada or Grana.grana < CipoDoQuintal.PRECO_CIPO
	cipo_quintal.pressed.connect(func() -> void:
		CipoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(cipo_quintal)
	var trempe_sede := Button.new()
	trempe_sede.text = "TREMPE DA SEDE (R$ %d) — cada visita rende +R$11 o trempe de ferro que segurava a panela grande no fogo da sede" % TrempeDaSede.PRECO_TREMPE
	trempe_sede.disabled = TrempeDaSede.comprada or Grana.grana < TrempeDaSede.PRECO_TREMPE
	trempe_sede.pressed.connect(func() -> void:
		TrempeDaSede.comprar()
		_atualizar())
	_acoes.add_child(trempe_sede)
	var etiquetinha_boletim := Button.new()
	etiquetinha_boletim.text = "ETIQUETINHA DO BOLETIM (R$ %d) — cada visita rende +R$11 a etiquetinha colada na via que ninguem mais confundia a conta" % EtiquetinhaDoBoletim.PRECO_ETIQUETA
	etiquetinha_boletim.disabled = EtiquetinhaDoBoletim.comprada or Grana.grana < EtiquetinhaDoBoletim.PRECO_ETIQUETA
	etiquetinha_boletim.pressed.connect(func() -> void:
		EtiquetinhaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(etiquetinha_boletim)
	var absinto_adega := Button.new()
	absinto_adega.text = "ABSINTO DA ADEGA (R$ %d) — cada visita rende +R$11 o absinto verde que o compositor pedia e ninguem entendia" % AbsintoDaAdega.PRECO_ABSINTO
	absinto_adega.disabled = AbsintoDaAdega.comprada or Grana.grana < AbsintoDaAdega.PRECO_ABSINTO
	absinto_adega.pressed.connect(func() -> void:
		AbsintoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(absinto_adega)
	var sulco_placa := Button.new()
	sulco_placa.text = "SULCO DA PLACA (R$ %d) — cada visita rende +R$11 o sulco gravado na placa que o sol nao apagava mais" % SulcoDaPlaca.PRECO_SULCO
	sulco_placa.disabled = SulcoDaPlaca.comprada or Grana.grana < SulcoDaPlaca.PRECO_SULCO
	sulco_placa.pressed.connect(func() -> void:
		SulcoDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(sulco_placa)
	var bisnaga_oleo := Button.new()
	bisnaga_oleo.text = "BISNAGA DO OLEO (R$ %d) — cada visita rende +R$11 a bisnaga de graxa que o mecanico espremia no dente da engrenagem" % BisnagaDoOleo.PRECO_BISNAGA
	bisnaga_oleo.disabled = BisnagaDoOleo.comprada or Grana.grana < BisnagaDoOleo.PRECO_BISNAGA
	bisnaga_oleo.pressed.connect(func() -> void:
		BisnagaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(bisnaga_oleo)
	var lampana_placas := Button.new()
	lampana_placas.text = "LAMPANA DA PLACA (R$ %d) — cada visita rende +R$11 a lampana que ilumina a placa de noite" % LampanaDaPlaca.PRECO_LAMPANA
	lampana_placas.disabled = LampanaDaPlaca.comprada or Grana.grana < LampanaDaPlaca.PRECO_LAMPANA
	lampana_placas.pressed.connect(func() -> void:
		LampanaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(lampana_placas)
	var bigodeira_seguro := Button.new()
	bigodeira_seguro.text = "BIGODEIRA DO SEGURO (R$ %d) — cada visita rende +R$11 a bigodeira que amassou no estacionamento e voltou nova" % BigodeiraDoSeguro.PRECO_BIGODEIRA
	bigodeira_seguro.disabled = BigodeiraDoSeguro.comprada or Grana.grana < BigodeiraDoSeguro.PRECO_BIGODEIRA
	bigodeira_seguro.pressed.connect(func() -> void:
		BigodeiraDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(bigodeira_seguro)
	var figuinha_sorte := Button.new()
	figuinha_sorte.text = "FIGUINHA DA SORTE (R$ %d) — cada visita rende +R$11 a figuinha que vira a sorte do avesso" % FiguinhaDaSorte.PRECO_FIGUINHA
	figuinha_sorte.disabled = FiguinhaDaSorte.comprada or Grana.grana < FiguinhaDaSorte.PRECO_FIGUINHA
	figuinha_sorte.pressed.connect(func() -> void:
		FiguinhaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(figuinha_sorte)
	var coquinho_vip := Button.new()
	coquinho_vip.text = "COQUINHO DO VIP (R$ %d) — cada visita rende +R$11 o coquinho gelado que o vip bebia no sofá" % CoquinhoDoVip.PRECO_COQUINHO
	coquinho_vip.disabled = CoquinhoDoVip.comprada or Grana.grana < CoquinhoDoVip.PRECO_COQUINHO
	coquinho_vip.pressed.connect(func() -> void:
		CoquinhoDoVip.comprar()
		_atualizar())
	_acoes.add_child(coquinho_vip)
	var pandeirinho_eventos := Button.new()
	pandeirinho_eventos.text = "PANDEIRINHO DO EVENTOS (R$ %d) — cada visita rende +R$11 o pandeirinho que puxava o forro ate o fresta passar" % PandeirinhoDoEventos.PRECO_PANDEIRINHO
	pandeirinho_eventos.disabled = PandeirinhoDoEventos.comprada or Grana.grana < PandeirinhoDoEventos.PRECO_PANDEIRINHO
	pandeirinho_eventos.pressed.connect(func() -> void:
		PandeirinhoDoEventos.comprar()
		_atualizar())
	_acoes.add_child(pandeirinho_eventos)
	var patazinha_rifa := Button.new()
	patazinha_rifa.text = "PATAZINHA DA RIFA (R$ %d) — cada visita rende +R$11 a patazinha de galinha que ciscava o numero sorteado" % PatazinhaDaRifa.PRECO_PATAZINHA
	patazinha_rifa.disabled = PatazinhaDaRifa.comprada or Grana.grana < PatazinhaDaRifa.PRECO_PATAZINHA
	patazinha_rifa.pressed.connect(func() -> void:
		PatazinhaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(patazinha_rifa)
	var chumaco_chefao := Button.new()
	chumaco_chefao.text = "CHUMACO DO CHEFAO (R$ %d) — cada visita rende +R$11 o chumaco de notas que o chefao soltava por conta" % ChumacoDoChefao.PRECO_CHUMACO
	chumaco_chefao.disabled = ChumacoDoChefao.comprada or Grana.grana < ChumacoDoChefao.PRECO_CHUMACO
	chumaco_chefao.pressed.connect(func() -> void:
		ChumacoDoChefao.comprar()
		_atualizar())
	_acoes.add_child(chumaco_chefao)
	var tapetinho_ponto := Button.new()
	tapetinho_ponto.text = "TAPETINHO DO PONTO (R$ %d) — cada visita rende +R$11 o tapetinho de capim que recebia na entrada do ponto" % TapetinhoDoPonto.PRECO_TAPETINHO
	tapetinho_ponto.disabled = TapetinhoDoPonto.comprada or Grana.grana < TapetinhoDoPonto.PRECO_TAPETINHO
	tapetinho_ponto.pressed.connect(func() -> void:
		TapetinhoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(tapetinho_ponto)
	var gambiarra_quintal := Button.new()
	gambiarra_quintal.text = "GAMBIARRA DO QUINTAL (R$ %d) — cada visita rende +R$11 a gambiarra de fio e sarrafo que segurava o quintal em pe" % GambiarraDoQuintal.PRECO_GAMBIARRA
	gambiarra_quintal.disabled = GambiarraDoQuintal.comprada or Grana.grana < GambiarraDoQuintal.PRECO_GAMBIARRA
	gambiarra_quintal.pressed.connect(func() -> void:
		GambiarraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(gambiarra_quintal)
	var cangote_sede := Button.new()
	cangote_sede.text = "CANGOTE DA SEDE (R$ %d) — cada visita rende +R$11 o cangote de pano molhado que aliviava o calor na fila da sede" % CangoteDaSede.PRECO_CANGOTE
	cangote_sede.disabled = CangoteDaSede.comprada or Grana.grana < CangoteDaSede.PRECO_CANGOTE
	cangote_sede.pressed.connect(func() -> void:
		CangoteDaSede.comprar()
		_atualizar())
	_acoes.add_child(cangote_sede)
	var cartazzinho_boletim := Button.new()
	cartazzinho_boletim.text = "CARTAZZINHO DO BOLETIM (R$ %d) — cada visita rende +R$11 o cartazzinho de papel pardo que anunciava o boletim na porta" % CartazzinhoDoBoletim.PRECO_CARTAZZINHO
	cartazzinho_boletim.disabled = CartazzinhoDoBoletim.comprada or Grana.grana < CartazzinhoDoBoletim.PRECO_CARTAZZINHO
	cartazzinho_boletim.pressed.connect(func() -> void:
		CartazzinhoDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(cartazzinho_boletim)
	var lorgon_adega := Button.new()
	lorgon_adega.text = "LORGON DA ADEGA (R$ %d) — cada visita rende +R$11 o lorgon de bico que lia o rotulo gasto da garrafa" % LorgonDaAdega.PRECO_LORGON
	lorgon_adega.disabled = LorgonDaAdega.comprada or Grana.grana < LorgonDaAdega.PRECO_LORGON
	lorgon_adega.pressed.connect(func() -> void:
		LorgonDaAdega.comprar()
		_atualizar())
	_acoes.add_child(lorgon_adega)
	var fantasia_placas := Button.new()
	fantasia_placas.text = "FANTASIA DA PLACA (R$ %d) — cada visita rende +R$11 a fantasia de papel crepom que a placa vestia na folia" % FantasiaDaPlaca.PRECO_FANTASIA
	fantasia_placas.disabled = FantasiaDaPlaca.comprada or Grana.grana < FantasiaDaPlaca.PRECO_FANTASIA
	fantasia_placas.pressed.connect(func() -> void:
		FantasiaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(fantasia_placas)
	var botija_oleo := Button.new()
	botija_oleo.text = "BOTIJA DO OLEO (R$ %d) — cada visita rende +R$11 a botija de oleo escondida atras da porta do motor" % BotijaDoOleo.PRECO_BOTIJA
	botija_oleo.disabled = BotijaDoOleo.comprada or Grana.grana < BotijaDoOleo.PRECO_BOTIJA
	botija_oleo.pressed.connect(func() -> void:
		BotijaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botija_oleo)
	var jericoca_seguro := Button.new()
	jericoca_seguro.text = "JERICOCA DO SEGURO (R$ %d) — cada visita rende +R$11 a jericoca esquecida no porta-luas do seguro" % JericocaDoSeguro.PRECO_JERICOCA
	jericoca_seguro.disabled = JericocaDoSeguro.comprada or Grana.grana < JericocaDoSeguro.PRECO_JERICOCA
	jericoca_seguro.pressed.connect(func() -> void:
		JericocaDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(jericoca_seguro)
	var costeleta_sorte := Button.new()
	costeleta_sorte.text = "COSTELETA DA SORTE (R$ %d) — cada visita rende +R$11 a costeleta que o açougueiro guardava pro freguizinho da sorte" % CosteletaDaSorte.PRECO_COSTELETA
	costeleta_sorte.disabled = CosteletaDaSorte.comprada or Grana.grana < CosteletaDaSorte.PRECO_COSTELETA
	costeleta_sorte.pressed.connect(func() -> void:
		CosteletaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(costeleta_sorte)
	var guarana_vip := Button.new()
	guarana_vip.text = "GUARANA DO VIP (R$ %d) — cada visita rende +R$11 o guaraninha gelado que so o vip da cadeira boa recebia" % GuaranaDoVip.PRECO_GUARANA
	guarana_vip.disabled = GuaranaDoVip.comprada or Grana.grana < GuaranaDoVip.PRECO_GUARANA
	guarana_vip.pressed.connect(func() -> void:
		GuaranaDoVip.comprar()
		_atualizar())
	_acoes.add_child(guarana_vip)
	var cavaco_eventos := Button.new()
	cavaco_eventos.text = "CAVACO DO EVENTOS (R$ %d) — cada visita rende +R$11 o cavaquinho desafinado que animava o arrastape de domingo" % CavacoDoEventos.PRECO_CAVACO
	cavaco_eventos.disabled = CavacoDoEventos.comprada or Grana.grana < CavacoDoEventos.PRECO_CAVACO
	cavaco_eventos.pressed.connect(func() -> void:
		CavacoDoEventos.comprar()
		_atualizar())
	_acoes.add_child(cavaco_eventos)
	var rolinho_rifa := Button.new()
	rolinho_rifa.text = "ROLINHO DA RIFA (R$ %d) — cada visita rende +R$11 o rolinho de papel onde a dona anotava os numeros da rifa a lapis" % RolinhoDaRifa.PRECO_ROLINHO
	rolinho_rifa.disabled = RolinhoDaRifa.comprada or Grana.grana < RolinhoDaRifa.PRECO_ROLINHO
	rolinho_rifa.pressed.connect(func() -> void:
		RolinhoDaRifa.comprar()
		_atualizar())
	_acoes.add_child(rolinho_rifa)
	var acendedor_chefao := Button.new()
	acendedor_chefao.text = "ACENDEDOR DO CHEFAO (R$ %d) — cada visita rende +R$11 o acendedor que acendia o cigarro do chefao antes dele pedir" % AcendedorDoChefao.PRECO_ACENDEDOR
	acendedor_chefao.disabled = AcendedorDoChefao.comprada or Grana.grana < AcendedorDoChefao.PRECO_ACENDEDOR
	acendedor_chefao.pressed.connect(func() -> void:
		AcendedorDoChefao.comprar()
		_atualizar())
	_acoes.add_child(acendedor_chefao)
	var cadeirinha_ponto := Button.new()
	cadeirinha_ponto.text = "CADEIRINHA DO PONTO (R$ %d) — cada visita rende +R$11 a cadeirinha de plastico que a dona punha pra quem esperava no ponto" % CadeirinhaDoPonto.PRECO_CADEIRINHA
	cadeirinha_ponto.disabled = CadeirinhaDoPonto.comprada or Grana.grana < CadeirinhaDoPonto.PRECO_CADEIRINHA
	cadeirinha_ponto.pressed.connect(func() -> void:
		CadeirinhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(cadeirinha_ponto)
	var jalapao_quintal := Button.new()
	jalapao_quintal.text = "JALAPAO DO QUINTAL (R$ %d) — cada visita rende +R$11 o jalapao amarelo que florava no canto do quintal sem ninguem plantar" % JalapaoDoQuintal.PRECO_JALAPAO
	jalapao_quintal.disabled = JalapaoDoQuintal.comprada or Grana.grana < JalapaoDoQuintal.PRECO_JALAPAO
	jalapao_quintal.pressed.connect(func() -> void:
		JalapaoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(jalapao_quintal)
	var geladinho_sede := Button.new()
	geladinho_sede.text = "GELADINHO DA SEDE (R$ %d) — cada visita rende +R$11 o geladinho de saquinho que a dona escondia no freezer pra hora da sede" % GeladinhoDaSede.PRECO_GELADINHO
	geladinho_sede.disabled = GeladinhoDaSede.comprada or Grana.grana < GeladinhoDaSede.PRECO_GELADINHO
	geladinho_sede.pressed.connect(func() -> void:
		GeladinhoDaSede.comprar()
		_atualizar())
	_acoes.add_child(geladinho_sede)
	var edital_boletim := Button.new()
	edital_boletim.text = "EDITAL DO BOLETIM (R$ %d) — cada visita rende +R$11 o edital datilografado que o sindico fixava no meio do boletim" % EditalDoBoletim.PRECO_EDITAL
	edital_boletim.disabled = EditalDoBoletim.comprada or Grana.grana < EditalDoBoletim.PRECO_EDITAL
	edital_boletim.pressed.connect(func() -> void:
		EditalDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(edital_boletim)
	var torneirinha_adega := Button.new()
	torneirinha_adega.text = "TORNEIRINHA DA ADEGA (R$ %d) — cada visita rende +R$11 a torneirinha de latão que servia o girao sem derramar uma gota" % TorneirinhaDaAdega.PRECO_TORNEIRINHA
	torneirinha_adega.disabled = TorneirinhaDaAdega.comprada or Grana.grana < TorneirinhaDaAdega.PRECO_TORNEIRINHA
	torneirinha_adega.pressed.connect(func() -> void:
		TorneirinhaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(torneirinha_adega)
	var estencil_placa := Button.new()
	estencil_placa.text = "ESTENCIL DA PLACA (R$ %d) — cada visita rende +R$11 o estencil de cartolina que deixava a letra da placa toda igual" % EstencilDaPlaca.PRECO_ESTENCIL
	estencil_placa.disabled = EstencilDaPlaca.comprada or Grana.grana < EstencilDaPlaca.PRECO_ESTENCIL
	estencil_placa.pressed.connect(func() -> void:
		EstencilDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(estencil_placa)
	var meguinha_oleo := Button.new()
	meguinha_oleo.text = "MEGUINHA DO OLEO (R$ %d) — cada visita rende +R$11 a meguinha que o dono espremia e jogava a ultima gota no motor" % MeguinhaDoOleo.PRECO_MEGUINHA
	meguinha_oleo.disabled = MeguinhaDoOleo.comprada or Grana.grana < MeguinhaDoOleo.PRECO_MEGUINHA
	meguinha_oleo.pressed.connect(func() -> void:
		MeguinhaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(meguinha_oleo)
	var sabonete_seguro := Button.new()
	sabonete_seguro.text = "SABONETE DO SEGURO (R$ %d) — cada visita rende +R$11 o sabonete de coco que lavava a mao cheia de graxa depois de assinar a apolice" % SaboneteDoSeguro.PRECO_SABONETE
	sabonete_seguro.disabled = SaboneteDoSeguro.comprada or Grana.grana < SaboneteDoSeguro.PRECO_SABONETE
	sabonete_seguro.pressed.connect(func() -> void:
		SaboneteDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(sabonete_seguro)
	var trevozinho_sorte := Button.new()
	trevozinho_sorte.text = "TREVOZINHO DA SORTE (R$ %d) — cada visita rende +R$11 o trevozinho de plástico que a vovó deixava no painel pra sorte nunca sair do carro" % TrevozinhoDaSorte.PRECO_TREVOZINHO
	trevozinho_sorte.disabled = TrevozinhoDaSorte.comprada or Grana.grana < TrevozinhoDaSorte.PRECO_TREVOZINHO
	trevozinho_sorte.pressed.connect(func() -> void:
		TrevozinhoDaSorte.comprar()
		_atualizar())
	_acoes.add_child(trevozinho_sorte)
	var abanico_vip := Button.new()
	abanico_vip.text = "ABANICO DO VIP (R$ %d) — cada visita rende +R$11 o abanico de palha que o vip da cadeira boa abanava enquanto o vento não vinha" % AbanicoDoVip.PRECO_ABANICO
	abanico_vip.disabled = AbanicoDoVip.comprada or Grana.grana < AbanicoDoVip.PRECO_ABANICO
	abanico_vip.pressed.connect(func() -> void:
		AbanicoDoVip.comprar()
		_atualizar())
	_acoes.add_child(abanico_vip)
	var pescaria_eventos := Button.new()
	pescaria_eventos.text = "PESCARIA DO EVENTOS (R$ %d) — cada visita rende +R$11 a pescaria da banquinha onde todo peixinho de papel dava um prêmio da vovó" % PescariaDoEventos.PRECO_PESCARIA
	pescaria_eventos.disabled = PescariaDoEventos.comprada or Grana.grana < PescariaDoEventos.PRECO_PESCARIA
	pescaria_eventos.pressed.connect(func() -> void:
		PescariaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(pescaria_eventos)
	var tombola_rifa := Button.new()
	tombola_rifa.text = "TOMBOLA DA RIFA (R$ %d) — cada visita rende +R$11 a tombola de latão que girava os números e soltava a bolinha na mesinha" % TombolaDaRifa.PRECO_TOMBOLA
	tombola_rifa.disabled = TombolaDaRifa.comprada or Grana.grana < TombolaDaRifa.PRECO_TOMBOLA
	tombola_rifa.pressed.connect(func() -> void:
		TombolaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(tombola_rifa)
	var traguinho_chefao := Button.new()
	traguinho_chefao.text = "TRAGUINHO DO CHEFAO (R$ %d) — cada visita rende +R$11 o traguinho que o chefão tomava de brinde depois de fechar o negócio" % TraguinhoDoChefao.PRECO_TRAGUINHO
	traguinho_chefao.disabled = TraguinhoDoChefao.comprada or Grana.grana < TraguinhoDoChefao.PRECO_TRAGUINHO
	traguinho_chefao.pressed.connect(func() -> void:
		TraguinhoDoChefao.comprar()
		_atualizar())
	_acoes.add_child(traguinho_chefao)
	var pastelzinho_ponto := Button.new()
	pastelzinho_ponto.text = "PASTELZINHO DO PONTO (R$ %d) — cada visita rende +R$11 o pastelzinho de feira que o dono do ponto distribuía enquanto o serviço esperava" % PastelzinhoDoPonto.PRECO_PASTELZINHO
	pastelzinho_ponto.disabled = PastelzinhoDoPonto.comprada or Grana.grana < PastelzinhoDoPonto.PRECO_PASTELZINHO
	pastelzinho_ponto.pressed.connect(func() -> void:
		PastelzinhoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(pastelzinho_ponto)
	var bananeira_quintal := Button.new()
	bananeira_quintal.text = "BANANEIRA DO QUINTAL (R$ %d) — cada visita rende +R$11 a bananeira do fundo do quintal que dava o cacho pra vizinhança inteira" % BananeiraDoQuintal.PRECO_BANANEIRA
	bananeira_quintal.disabled = BananeiraDoQuintal.comprada or Grana.grana < BananeiraDoQuintal.PRECO_BANANEIRA
	bananeira_quintal.pressed.connect(func() -> void:
		AbacaxiDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(bananeira_quintal)
	var cajuzinho_sede := Button.new()
	cajuzinho_sede.text = "CAJUZINHO DA SEDE (R$ %d) — cada visita rende +R$11 o cajuzinho vermelho que a turma chupava devagar pra sede não voltar" % CajuzinhoDaSede.PRECO_CAJUZINHO
	cajuzinho_sede.disabled = CajuzinhoDaSede.comprada or Grana.grana < CajuzinhoDaSede.PRECO_CAJUZINHO
	cajuzinho_sede.pressed.connect(func() -> void:
		CajuzinhoDaSede.comprar()
		_atualizar())
	_acoes.add_child(cajuzinho_sede)
	var diario_boletim := Button.new()
	diario_boletim.text = "DIARIO DO BOLETIM (R$ %d) — cada visita rende +R$11 o diario de classe que a mãe assinava sem nem olhar a nota vermelha" % DiarioDoBoletim.PRECO_DIARIO
	diario_boletim.disabled = DiarioDoBoletim.comprada or Grana.grana < DiarioDoBoletim.PRECO_DIARIO
	diario_boletim.pressed.connect(func() -> void:
		DiarioDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(diario_boletim)
	var gotinha_adega := Button.new()
	gotinha_adega.text = "GOTINHA DA ADEGA (R$ %d) — cada visita rende +R$11 a gotinha que o dono da adega guardava no fundo da garrafa pro freguês da confiança" % GotinhaDaAdega.PRECO_GOTINHA
	gotinha_adega.disabled = GotinhaDaAdega.comprada or Grana.grana < GotinhaDaAdega.PRECO_GOTINHA
	gotinha_adega.pressed.connect(func() -> void:
		GotinhaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(gotinha_adega)
	var letrinha_placa := Button.new()
	letrinha_placa.text = "LETRINHA DA PLACA (R$ %d) — cada visita rende +R$11 a letrinha que o pintor caprichava no canto da placa pra ninguém dizer que foi pressa" % LetrinhaDaPlaca.PRECO_LETRINHA
	letrinha_placa.disabled = LetrinhaDaPlaca.comprada or Grana.grana < LetrinhaDaPlaca.PRECO_LETRINHA
	letrinha_placa.pressed.connect(func() -> void:
		LetrinhaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(letrinha_placa)
	var esponjinha_oleo := Button.new()
	esponjinha_oleo.text = "ESPONJINHA DO OLEO (R$ %d) — cada visita rende +R$11 a esponjinha que secava a pingadeira do óleo antes de manchar o chão da oficina" % EsponjinhaDoOleo.PRECO_ESPONJINHA
	esponjinha_oleo.disabled = EsponjinhaDoOleo.comprada or Grana.grana < EsponjinhaDoOleo.PRECO_ESPONJINHA
	esponjinha_oleo.pressed.connect(func() -> void:
		EsponjinhaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(esponjinha_oleo)
	var guardinha_da_entrada := Button.new()
	guardinha_da_entrada.text = "GUARDINHA DA ENTRADA (R$ %d) — cada visita rende +R$11 o guardinha que vigiava a porta da seguradora enquanto a apolice era digitada" % GuardinhaDaEntrada.PRECO_GUARDINHA
	guardinha_da_entrada.disabled = GuardinhaDaEntrada.comprada or Grana.grana < GuardinhaDaEntrada.PRECO_GUARDINHA
	guardinha_da_entrada.pressed.connect(func() -> void:
		GuardinhaDaEntrada.comprar()
		_atualizar())
	_acoes.add_child(guardinha_da_entrada)
	var dominho_da_fifa := Button.new()
	dominho_da_fifa.text = "DOMINHO DA FIFA (R$ %d) — cada visita rende +R$11 o dominho que rolava na mesa do bar enquanto a sorte era decidida" % DominhoDaFifa.PRECO_DOMINHO
	dominho_da_fifa.disabled = DominhoDaFifa.comprada or Grana.grana < DominhoDaFifa.PRECO_DOMINHO
	dominho_da_fifa.pressed.connect(func() -> void:
		DominhoDaFifa.comprar()
		_atualizar())
	_acoes.add_child(dominho_da_fifa)
	var litrinha_do_cadeirao := Button.new()
	litrinha_do_cadeirao.text = "LITRINHA DO CADEIRAO (R$ %d) — cada visita rende +R$11 a litrinha de refresco que o cadeirao do vip tomava antes do proximo fregues" % LitrinhaDoCadeirao.PRECO_LITRINHA
	litrinha_do_cadeirao.disabled = LitrinhaDoCadeirao.comprada or Grana.grana < LitrinhaDoCadeirao.PRECO_LITRINHA
	litrinha_do_cadeirao.pressed.connect(func() -> void:
		LitrinhaDoCadeirao.comprar()
		_atualizar())
	_acoes.add_child(litrinha_do_cadeirao)
	var siriguela_do_toldo := Button.new()
	siriguela_do_toldo.text = "SIRIGUELA DO TOLDO (R$ %d) — cada visita rende +R$11 a siriguela gelada que o toldo do eventos vendia no kilo durante a festa" % SiriguelaDoToldo.PRECO_SIRIGUELA
	siriguela_do_toldo.disabled = SiriguelaDoToldo.comprada or Grana.grana < SiriguelaDoToldo.PRECO_SIRIGUELA
	siriguela_do_toldo.pressed.connect(func() -> void:
		SiriguelaDoToldo.comprar()
		_atualizar())
	_acoes.add_child(siriguela_do_toldo)
	var pitanga_da_rifa := Button.new()
	pitanga_da_rifa.text = "PITANGA DA RIFA (R$ %d) — cada visita rende +R$11 o saquinho de pitanga que a vovó entregava junto com o bilhete premiado da rifa" % PitangaDaRifa.PRECO_PITANGA
	pitanga_da_rifa.disabled = PitangaDaRifa.comprada or Grana.grana < PitangaDaRifa.PRECO_PITANGA
	pitanga_da_rifa.pressed.connect(func() -> void:
		PitangaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(pitanga_da_rifa)
	var tamarindo_do_chefao := Button.new()
	tamarindo_do_chefao.text = "TAMARINDO DO CHEFAO (R$ %d) — cada visita rende +R$11 o tamarindo doce que o chefao chupava enquanto conferia o troco duas vezes" % TamarindoDoChefao.PRECO_TAMARINDO
	tamarindo_do_chefao.disabled = TamarindoDoChefao.comprada or Grana.grana < TamarindoDoChefao.PRECO_TAMARINDO
	tamarindo_do_chefao.pressed.connect(func() -> void:
		TamarindoDoChefao.comprar()
		_atualizar())
	_acoes.add_child(tamarindo_do_chefao)
	var goiabinha_do_ponto := Button.new()
	goiabinha_do_ponto.text = "GOIABINHA DO PONTO (R$ %d) — cada visita rende +R$11 a goiabinha que o dono do ponto oferecia a quem esperava a vez no muro" % GoiabinhaDoPonto.PRECO_GOIABINHA
	goiabinha_do_ponto.disabled = GoiabinhaDoPonto.comprada or Grana.grana < GoiabinhaDoPonto.PRECO_GOIABINHA
	goiabinha_do_ponto.pressed.connect(func() -> void:
		GoiabinhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(goiabinha_do_ponto)
	var jaca_do_quintal := Button.new()
	jaca_do_quintal.text = "JACA DO QUINTAL (R$ %d) — cada visita rende +R$11 a jaca do quintal que caiu na laje do vizinho e virou sobremesa da rua" % JacaDoQuintal.PRECO_JACA
	jaca_do_quintal.disabled = JacaDoQuintal.comprada or Grana.grana < JacaDoQuintal.PRECO_JACA
	jaca_do_quintal.pressed.connect(func() -> void:
		JacaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(jaca_do_quintal)
	var mangaba_da_sede := Button.new()
	mangaba_da_sede.text = "MANGABA DA SEDE (R$ %d) — cada visita rende +R$11 a mangaba amarela que a sede guardava no pote pra quem chegasse de garganta seca" % MangabaDaSede.PRECO_MANGABA
	mangaba_da_sede.disabled = MangabaDaSede.comprada or Grana.grana < MangabaDaSede.PRECO_MANGABA
	mangaba_da_sede.pressed.connect(func() -> void:
		MangabaDaSede.comprar()
		_atualizar())
	_acoes.add_child(mangaba_da_sede)
	var coruja_do_boletim := Button.new()
	coruja_do_boletim.text = "CORUJA DO BOLETIM (R$ %d) — cada visita rende +R$11 a coruja de papel que pousou no canto do boletim vigiando as notas" % CorujaDoBoletim.PRECO_CORUJA
	coruja_do_boletim.disabled = CorujaDoBoletim.comprada or Grana.grana < CorujaDoBoletim.PRECO_CORUJA
	coruja_do_boletim.pressed.connect(func() -> void:
		CorujaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(coruja_do_boletim)
	var corote_da_adega := Button.new()
	corote_da_adega.text = "COROTE DA ADEGA (R$ %d) — cada visita rende +R$11 o corotinho gelado que a adega guardava pra quem voltava honrado pagar a fiado" % CoroteDaAdega.PRECO_COROTE
	corote_da_adega.disabled = CoroteDaAdega.comprada or Grana.grana < CoroteDaAdega.PRECO_COROTE
	corote_da_adega.pressed.connect(func() -> void:
		CoroteDaAdega.comprar()
		_atualizar())
	_acoes.add_child(corote_da_adega)
	var giz_da_placa := Button.new()
	giz_da_placa.text = "GIZ DA PLACA (R$ %d) — cada visita rende +R$11 o giz branco que riscava o preço na placa quando o estoque virava" % GizDaPlaca.PRECO_GIZ
	giz_da_placa.disabled = GizDaPlaca.comprada or Grana.grana < GizDaPlaca.PRECO_GIZ
	giz_da_placa.pressed.connect(func() -> void:
		GizDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(giz_da_placa)
	var golesinho_do_oleo := Button.new()
	golesinho_do_oleo.text = "GOLESINHO DO OLEO (R$ %d) — cada visita rende +R$11 o golesinho que matava a sede na oficina entre uma troca de óleo e outra" % GolesinhoDoOleo.PRECO_GOLESINHO
	golesinho_do_oleo.disabled = GolesinhoDoOleo.comprada or Grana.grana < GolesinhoDoOleo.PRECO_GOLESINHO
	golesinho_do_oleo.pressed.connect(func() -> void:
		GolesinhoDoOleo.comprar()
		_atualizar())
	_acoes.add_child(golesinho_do_oleo)
	var sambura_do_seguro := Button.new()
	sambura_do_seguro.text = "SAMBURA DO SEGURO (R$ %d) — cada visita rende +R$11 o sambura que segurava o lanche do cliente na porta da seguradora" % SamburaDoSeguro.PRECO_SAMBURA
	sambura_do_seguro.disabled = SamburaDoSeguro.comprada or Grana.grana < SamburaDoSeguro.PRECO_SAMBURA
	sambura_do_seguro.pressed.connect(func() -> void:
		SamburaDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(sambura_do_seguro)
	var deboas_da_sorte := Button.new()
	deboas_da_sorte.text = "DEBOAS DA SORTE (R$ %d) — cada visita rende +R$11 o deboas que sorria mesmo quando a sorte atrasava" % DeboasDaSorte.PRECO_DEBOAS
	deboas_da_sorte.disabled = DeboasDaSorte.comprada or Grana.grana < DeboasDaSorte.PRECO_DEBOAS
	deboas_da_sorte.pressed.connect(func() -> void:
		DeboasDaSorte.comprar()
		_atualizar())
	_acoes.add_child(deboas_da_sorte)
	var cotonete_do_vip := Button.new()
	cotonete_do_vip.text = "COTONETE DO VIP (R$ %d) — cada visita rende +R$11 o cotonete que arrumava o brilho de quem entra na fila do vip" % CotoneteDoVip.PRECO_COTONETE
	cotonete_do_vip.disabled = CotoneteDoVip.comprada or Grana.grana < CotoneteDoVip.PRECO_COTONETE
	cotonete_do_vip.pressed.connect(func() -> void:
		CotoneteDoVip.comprar()
		_atualizar())
	_acoes.add_child(cotonete_do_vip)
	var coqueiro_do_eventos := Button.new()
	coqueiro_do_eventos.text = "COQUEIRO DO EVENTOS (R$ %d) — cada visita rende +R$11 o coqueiro que dava sombra na praça durante a festa do evento" % CoqueiroDoEventos.PRECO_COQUEIRO
	coqueiro_do_eventos.disabled = CoqueiroDoEventos.comprada or Grana.grana < CoqueiroDoEventos.PRECO_COQUEIRO
	coqueiro_do_eventos.pressed.connect(func() -> void:
		CoqueiroDoEventos.comprar()
		_atualizar())
	_acoes.add_child(coqueiro_do_eventos)
	var manga_rosa_da_rifa := Button.new()
	manga_rosa_da_rifa.text = "MANGA ROSA DA RIFA (R$ %d) — cada visita rende +R$11 a manga rosa que enfeitava a mesa da rifa na feira" % MangaRosaDaRifa.PRECO_MANGA_ROSA
	manga_rosa_da_rifa.disabled = MangaRosaDaRifa.comprada or Grana.grana < MangaRosaDaRifa.PRECO_MANGA_ROSA
	manga_rosa_da_rifa.pressed.connect(func() -> void:
		MangaRosaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(manga_rosa_da_rifa)
	var charutinho_do_chefao := Button.new()
	charutinho_do_chefao.text = "CHARUTINHO DO CHEFAO (R$ %d) — cada visita rende +R$11 o charutinho que o chefao enrolava enquanto contava o caixa" % CharutinhoDoChefao.PRECO_CHARUTINHO
	charutinho_do_chefao.disabled = CharutinhoDoChefao.comprada or Grana.grana < CharutinhoDoChefao.PRECO_CHARUTINHO
	charutinho_do_chefao.pressed.connect(func() -> void:
		CharutinhoDoChefao.comprar()
		_atualizar())
	_acoes.add_child(charutinho_do_chefao)
	var pracinha_do_ponto := Button.new()
	pracinha_do_ponto.text = "PRACINHA DO PONTO (R$ %d) — cada visita rende +R$11 a pracinha em frente ao ponto onde o pessoal fazia fila sentada" % PracinhaDoPonto.PRECO_PRACINHA
	pracinha_do_ponto.disabled = PracinhaDoPonto.comprada or Grana.grana < PracinhaDoPonto.PRECO_PRACINHA
	pracinha_do_ponto.pressed.connect(func() -> void:
		PracinhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(pracinha_do_ponto)
	var limoeiro_do_quintal := Button.new()
	limoeiro_do_quintal.text = "LIMOEIRO DO QUINTAL (R$ %d) — cada visita rende +R$11 o limoeiro do quintal que abastecia a limonada da tarde inteira" % LimoeiroDoQuintal.PRECO_LIMOEIRO
	limoeiro_do_quintal.disabled = LimoeiroDoQuintal.comprada or Grana.grana < LimoeiroDoQuintal.PRECO_LIMOEIRO
	limoeiro_do_quintal.pressed.connect(func() -> void:
		LimoeiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(limoeiro_do_quintal)
	var goiaba_da_sede := Button.new()
	goiaba_da_sede.text = "GOIABA DA SEDE (R$ %d) — cada visita rende +R$11 a goiaba doce que matava a sede na volta da praça" % GoiabaDaSede.PRECO_GOIABA
	goiaba_da_sede.disabled = GoiabaDaSede.comprada or Grana.grana < GoiabaDaSede.PRECO_GOIABA
	goiaba_da_sede.pressed.connect(func() -> void:
		GoiabaDaSede.comprar()
		_atualizar())
	_acoes.add_child(goiaba_da_sede)
	var colinha_do_boletim := Button.new()
	colinha_do_boletim.text = "COLINHA DO BOLETIM (R$ %d) — cada visita rende +R$11 a colinha dobrada que salvava a media no fim do bimestre" % ColinhaDoBoletim.PRECO_COLINHA
	colinha_do_boletim.disabled = ColinhaDoBoletim.comprada or Grana.grana < ColinhaDoBoletim.PRECO_COLINHA
	colinha_do_boletim.pressed.connect(func() -> void:
		ColinhaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(colinha_do_boletim)
	var gargalo_da_adega := Button.new()
	gargalo_da_adega.text = "GARGALO DA ADEGA (R$ %d) — cada visita rende +R$11 o gargalo estreito que guardava a última gelada da adega" % GargaloDaAdega.PRECO_GARGALO
	gargalo_da_adega.disabled = GargaloDaAdega.comprada or Grana.grana < GargaloDaAdega.PRECO_GARGALO
	gargalo_da_adega.pressed.connect(func() -> void:
		GargaloDaAdega.comprar()
		_atualizar())
	_acoes.add_child(gargalo_da_adega)
	var gelinho_da_placa := Button.new()
	gelinho_da_placa.text = "GELINHO DA PLACA (R$ %d) — cada visita rende +R$11 o gelinho que derretia em cima da placa enquanto ninguem atualizava o preço" % GelinhoDaPlaca.PRECO_GELINHO
	gelinho_da_placa.disabled = GelinhoDaPlaca.comprada or Grana.grana < GelinhoDaPlaca.PRECO_GELINHO
	gelinho_da_placa.pressed.connect(func() -> void:
		GelinhoDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(gelinho_da_placa)
	var mentirinha_do_oleo := Button.new()
	mentirinha_do_oleo.text = "MENTIRINHA DO ÓLEO (R$ %d) — cada visita rende +R$11 a mentirinha que o mecânico contava para o freguês levar óleo a mais" % MentirinhaDoOleo.PRECO_MENTIRINHA
	mentirinha_do_oleo.disabled = MentirinhaDoOleo.comprada or Grana.grana < MentirinhaDoOleo.PRECO_MENTIRINHA
	mentirinha_do_oleo.pressed.connect(func() -> void:
		MentirinhaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(mentirinha_do_oleo)
	var pitangueira_do_seguro := Button.new()
	pitangueira_do_seguro.text = "PITANGUEIRA DO SEGURO (R$ %d) — cada visita rende +R$11 a pitangueira que dava sombra na fila da seguradora" % PitangueiraDoSeguro.PRECO_PITANGUEIRA
	pitangueira_do_seguro.disabled = PitangueiraDoSeguro.comprada or Grana.grana < PitangueiraDoSeguro.PRECO_PITANGUEIRA
	pitangueira_do_seguro.pressed.connect(func() -> void:
		PitangueiraDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(pitangueira_do_seguro)
	var carambola_da_sorte := Button.new()
	carambola_da_sorte.text = "CARAMBOLA DA SORTE (R$ %d) — cada visita rende +R$11 a carambola que o apontador riscava no caderno da sorte" % CarambolaDaSorte.PRECO_CARAMBOLA
	carambola_da_sorte.disabled = CarambolaDaSorte.comprada or Grana.grana < CarambolaDaSorte.PRECO_CARAMBOLA
	carambola_da_sorte.pressed.connect(func() -> void:
		CarambolaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(carambola_da_sorte)
	var melancia_do_vip := Button.new()
	melancia_do_vip.text = "MELANCIA DO VIP (R$ %d) — cada visita rende +R$11 a melancia gelada que o clube servia de cortesia para o vip" % MelanciaDoVip.PRECO_MELANCIA
	melancia_do_vip.disabled = MelanciaDoVip.comprada or Grana.grana < MelanciaDoVip.PRECO_MELANCIA
	melancia_do_vip.pressed.connect(func() -> void:
		MelanciaDoVip.comprar()
		_atualizar())
	_acoes.add_child(melancia_do_vip)
	var pitaia_do_eventos := Button.new()
	pitaia_do_eventos.text = "PITAIA DO EVENTOS (R$ %d) — cada visita rende +R$11 a pitaia exótica que rouba a cena na mesa do evento" % PitaiaDoEventos.PRECO_PITAIA
	pitaia_do_eventos.disabled = PitaiaDoEventos.comprada or Grana.grana < PitaiaDoEventos.PRECO_PITAIA
	pitaia_do_eventos.pressed.connect(func() -> void:
		PitaiaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(pitaia_do_eventos)
	var sertanejo_da_rifa := Button.new()
	sertanejo_da_rifa.text = "SERTANEJO DA RIFA (R$ %d) — cada visita rende +R$11 o sertanejo ao vivo que atraía gente para a mesa da rifa" % SertanejoDaRifa.PRECO_SERTANEJO
	sertanejo_da_rifa.disabled = SertanejoDaRifa.comprada or Grana.grana < SertanejoDaRifa.PRECO_SERTANEJO
	sertanejo_da_rifa.pressed.connect(func() -> void:
		SertanejoDaRifa.comprar()
		_atualizar())
	_acoes.add_child(sertanejo_da_rifa)
	var farofa_do_chefao := Button.new()
	farofa_do_chefao.text = "FAROFA DO CHEFAO (R$ %d) — cada visita rende +R$11 a farofa que o chefao distribuía no fecho do dia" % FarofaDoChefao.PRECO_FAROFA
	farofa_do_chefao.disabled = FarofaDoChefao.comprada or Grana.grana < FarofaDoChefao.PRECO_FAROFA
	farofa_do_chefao.pressed.connect(func() -> void:
		FarofaDoChefao.comprar()
		_atualizar())
	_acoes.add_child(farofa_do_chefao)
	var cajaa_do_ponto := Button.new()
	cajaa_do_ponto.text = "CAJÁ DO PONTO (R$ %d) — cada visita rende +R$11 o cajá que a vendedora oferecia na fila do ponto" % CajaaDoPonto.PRECO_CAJAA
	cajaa_do_ponto.disabled = CajaaDoPonto.comprada or Grana.grana < CajaaDoPonto.PRECO_CAJAA
	cajaa_do_ponto.pressed.connect(func() -> void:
		CajaaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(cajaa_do_ponto)
	var cajuinha_do_quintal := Button.new()
	cajuinha_do_quintal.text = "CAJUINHA DO QUINTAL (R$ %d) — cada visita rende +R$11 a cajuinha que caía do pé no canto do quintal" % CajuinhaDoQuintal.PRECO_CAJUINHA
	cajuinha_do_quintal.disabled = CajuinhaDoQuintal.comprada or Grana.grana < CajuinhaDoQuintal.PRECO_CAJUINHA
	cajuinha_do_quintal.pressed.connect(func() -> void:
		CajuinhaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(cajuinha_do_quintal)
	var ursinho_da_sede := Button.new()
	ursinho_da_sede.text = "URSINHO DA SEDE (R$ %d) — cada visita rende +R$11 o ursinho de pelúcia que aparecia na prateleira da sede" % UrsinhoDaSede.PRECO_URSINHO
	ursinho_da_sede.disabled = UrsinhoDaSede.comprada or Grana.grana < UrsinhoDaSede.PRECO_URSINHO
	ursinho_da_sede.pressed.connect(func() -> void:
		UrsinhoDaSede.comprar()
		_atualizar())
	_acoes.add_child(ursinho_da_sede)
	var tangerina_do_boletim := Button.new()
	tangerina_do_boletim.text = "TANGERINA DO BOLETIM (R$ %d) — cada visita rende +R$11 a tangerina descascada no recreio antes da prova do boletim" % TangerinaDoBoletim.PRECO_TANGERINA
	tangerina_do_boletim.disabled = TangerinaDoBoletim.comprada or Grana.grana < TangerinaDoBoletim.PRECO_TANGERINA
	tangerina_do_boletim.pressed.connect(func() -> void:
		TangerinaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(tangerina_do_boletim)
	var amendoim_da_adega := Button.new()
	amendoim_da_adega.text = "AMENDOIM DA ADEGA (R$ %d) — cada visita rende +R$11 o amendoim torrado que ficava no fundo da gaveta da adega" % AmendoimDaAdega.PRECO_AMENDOIM
	amendoim_da_adega.disabled = AmendoimDaAdega.comprada or Grana.grana < AmendoimDaAdega.PRECO_AMENDOIM
	amendoim_da_adega.pressed.connect(func() -> void:
		AmendoimDaAdega.comprar()
		_atualizar())
	_acoes.add_child(amendoim_da_adega)
	var xerife_da_placa := Button.new()
	xerife_da_placa.text = "XERIFE DA PLACA (R$ %d) — cada visita rende +R$11 a estrelinha de lata de xerife pregada na placa" % XerifeDaPlaca.PRECO_XERIFE
	xerife_da_placa.disabled = XerifeDaPlaca.comprada or Grana.grana < XerifeDaPlaca.PRECO_XERIFE
	xerife_da_placa.pressed.connect(func() -> void:
		XerifeDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(xerife_da_placa)
	var bujao_do_oleo := Button.new()
	bujao_do_oleo.text = "BUJAO DO OLEO (R$ %d) — cada visita rende +R$11 o bujao vazio que servia de banco na oficina" % BujaoDoOleo.PRECO_BUJAO
	bujao_do_oleo.disabled = BujaoDoOleo.comprada or Grana.grana < BujaoDoOleo.PRECO_BUJAO
	bujao_do_oleo.pressed.connect(func() -> void:
		BujaoDoOleo.comprar()
		_atualizar())
	_acoes.add_child(bujao_do_oleo)
	var ferrolho_do_seguro := Button.new()
	ferrolho_do_seguro.text = "FERROLHO DO SEGURO (R$ %d) — cada visita rende +R$11 o ferrolho enferrujado que fechava o cofre da apólice" % FerrolhoDoSeguro.PRECO_FERROLHO
	ferrolho_do_seguro.disabled = FerrolhoDoSeguro.comprada or Grana.grana < FerrolhoDoSeguro.PRECO_FERROLHO
	ferrolho_do_seguro.pressed.connect(func() -> void:
		FerrolhoDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(ferrolho_do_seguro)
	var candeia_da_sorte := Button.new()
	candeia_da_sorte.text = "CANDEIA DA SORTE (R$ %d) — cada visita rende +R$11 a candeia de querosene que alumbrava a mesa do jogo da sorte" % CandeiaDaSorte.PRECO_CANDEIA
	candeia_da_sorte.disabled = CandeiaDaSorte.comprada or Grana.grana < CandeiaDaSorte.PRECO_CANDEIA
	candeia_da_sorte.pressed.connect(func() -> void:
		CandeiaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(candeia_da_sorte)
	var luneta_do_vip := Button.new()
	luneta_do_vip.text = "LUNETA DO VIP (R$ %d) — cada visita rende +R$11 a luneta de papelao que vigiava a chegada do fregues vip" % LunetaDoVip.PRECO_LUNETA
	luneta_do_vip.disabled = LunetaDoVip.comprada or Grana.grana < LunetaDoVip.PRECO_LUNETA
	luneta_do_vip.pressed.connect(func() -> void:
		LunetaDoVip.comprar()
		_atualizar())
	_acoes.add_child(luneta_do_vip)
	var fogueira_do_eventos := Button.new()
	fogueira_do_eventos.text = "FOGUEIRA DO EVENTOS (R$ %d) — cada visita rende +R$11 a fogueira de sao joao que reunia a rua inteira no evento" % FogueiraDoEventos.PRECO_FOGUEIRA
	fogueira_do_eventos.disabled = FogueiraDoEventos.comprada or Grana.grana < FogueiraDoEventos.PRECO_FOGUEIRA
	fogueira_do_eventos.pressed.connect(func() -> void:
		FogueiraDoEventos.comprar()
		_atualizar())
	_acoes.add_child(fogueira_do_eventos)
	var galheta_da_rifa := Button.new()
	galheta_da_rifa.text = "GALHETA DA RIFA (R$ %d) — cada visita rende +R$11 a galheta de lata onde giravam os bilhetes da rifa" % GalhetaDaRifa.PRECO_GALHETA
	galheta_da_rifa.disabled = GalhetaDaRifa.comprada or Grana.grana < GalhetaDaRifa.PRECO_GALHETA
	galheta_da_rifa.pressed.connect(func() -> void:
		GalhetaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(galheta_da_rifa)
	var mocao_do_chefao := Button.new()
	mocao_do_chefao.text = "MOCAO DO CHEFAO (R$ %d) — cada visita rende +R$11 a mocao de respeito que acalmava o chefao antes da mesa cheia" % MocaoDoChefao.PRECO_MOCAO
	mocao_do_chefao.disabled = MocaoDoChefao.comprada or Grana.grana < MocaoDoChefao.PRECO_MOCAO
	mocao_do_chefao.pressed.connect(func() -> void:
		MocaoDoChefao.comprar()
		_atualizar())
	_acoes.add_child(mocao_do_chefao)
	var espinha_do_ponto := Button.new()
	espinha_do_ponto.text = "ESPINHA DO PONTO (R$ %d) — cada visita rende +R$11 a espinha de peixe que marcava a vez no ponto de fritura" % EspinhaDoPonto.PRECO_ESPINHA
	espinha_do_ponto.disabled = EspinhaDoPonto.comprada or Grana.grana < EspinhaDoPonto.PRECO_ESPINHA
	espinha_do_ponto.pressed.connect(func() -> void:
		EspinhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(espinha_do_ponto)
	var botao_sururu := Button.new()
	botao_sururu.text = "SURURU DO QUINTAL (R$ %d) — cada visita rende +R$11 direto do terreiro" % SururuDoQuintal.PRECO_SURURU
	botao_sururu.disabled = SururuDoQuintal.comprada or Grana.grana < SururuDoQuintal.PRECO_SURURU
	botao_sururu.pressed.connect(func() -> void:
		SururuDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_sururu)
	var botao_monoculo := Button.new()
	botao_monoculo.text = "MONÓCULO DA SEDE (R$ %d) — cada visita rende +R$11 vigiando o portão" % MonoculoDaSede.PRECO_MONOCULO
	botao_monoculo.disabled = MonoculoDaSede.comprada or Grana.grana < MonoculoDaSede.PRECO_MONOCULO
	botao_monoculo.pressed.connect(func() -> void:
		MonoculoDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_monoculo)
	var botao_pifano := Button.new()
	botao_pifano.text = "PIFANO DO BOLETIM (R$ %d) — cada visita rende +R$11 tocando no portao da escola" % PifanoDoBoletim.PRECO_PIFANO
	botao_pifano.disabled = PifanoDoBoletim.comprada or Grana.grana < PifanoDoBoletim.PRECO_PIFANO
	botao_pifano.pressed.connect(func() -> void:
		PifanoDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_pifano)
	var botao_pescoca := Button.new()
	botao_pescoca.text = "PESCOCA DA ADEGA (R$ %d) — cada visita rende +R$11 estalando no balcao" % PescocaDaAdega.PRECO_PESCOCA
	botao_pescoca.disabled = PescocaDaAdega.comprada or Grana.grana < PescocaDaAdega.PRECO_PESCOCA
	botao_pescoca.pressed.connect(func() -> void:
		PescocaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_pescoca)
	var botao_graveto := Button.new()
	botao_graveto.text = "GRAVETO DA PLACA (R$ %d) — cada visita rende +R$11 segurando a placa no lugar" % GravetoDaPlaca.PRECO_GRAVETO
	botao_graveto.disabled = GravetoDaPlaca.comprada or Grana.grana < GravetoDaPlaca.PRECO_GRAVETO
	botao_graveto.pressed.connect(func() -> void:
		GravetoDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_graveto)
	var botao_roseta := Button.new()
	botao_roseta.text = "ROSETA DO OLEO (R$ %d) — cada visita rende +R$11 vedando a tampa da lata" % RosetaDoOleo.PRECO_ROSETA
	botao_roseta.disabled = RosetaDoOleo.comprada or Grana.grana < RosetaDoOleo.PRECO_ROSETA
	botao_roseta.pressed.connect(func() -> void:
		RosetaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_roseta)
	var botao_tamboril := Button.new()
	botao_tamboril.text = "TAMBORIL DO SEGURO (R$ %d) — cada visita rende +R$11 vigiando a porta do cofre" % TamborilDoSeguro.PRECO_TAMBORIL
	botao_tamboril.disabled = TamborilDoSeguro.comprada or Grana.grana < TamborilDoSeguro.PRECO_TAMBORIL
	botao_tamboril.pressed.connect(func() -> void:
		TamborilDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_tamboril)
	var botao_breu := Button.new()
	botao_breu.text = "BREU DA SORTE (R$ %d) — cada visita rende +R$11 na penumbra da mesa de jogo" % BreuDaSorte.PRECO_BREU
	botao_breu.disabled = BreuDaSorte.comprada or Grana.grana < BreuDaSorte.PRECO_BREU
	botao_breu.pressed.connect(func() -> void:
		BreuDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_breu)
	var botao_torradeira := Button.new()
	botao_torradeira.text = "TORRADEIRA DO VIP (R$ %d) — cada visita rende +R$11 quentinha na sala reservada" % TorradeiraDoVip.PRECO_TORRADEIRA
	botao_torradeira.disabled = TorradeiraDoVip.comprada or Grana.grana < TorradeiraDoVip.PRECO_TORRADEIRA
	botao_torradeira.pressed.connect(func() -> void:
		TorradeiraDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_torradeira)
	var botao_rolamento := Button.new()
	botao_rolamento.text = "ROLAMENTO DO EVENTOS (R$ %d) — cada visita rende +R$11 rodando a carroca do arraial" % RolamentoDoEventos.PRECO_ROLAMENTO
	botao_rolamento.disabled = RolamentoDoEventos.comprada or Grana.grana < RolamentoDoEventos.PRECO_ROLAMENTO
	botao_rolamento.pressed.connect(func() -> void:
		RolamentoDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_rolamento)
	var botao_sereno := Button.new()
	botao_sereno.text = "SERENO DA RIFA (R$ %d) — cada visita rende +R$11 na fila que espera o sorteio" % SerenoDaRifa.PRECO_SERENO
	botao_sereno.disabled = SerenoDaRifa.comprada or Grana.grana < SerenoDaRifa.PRECO_SERENO
	botao_sereno.pressed.connect(func() -> void:
		SerenoDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_sereno)
	var botao_lenha := Button.new()
	botao_lenha.text = "LENHA DO CHEFAO (R$ %d) — cada visita rende +R$11 na brasa que esquentava a mesa sem fila" % LenhaDoChefao.PRECO_LENHA
	botao_lenha.disabled = LenhaDoChefao.comprada or Grana.grana < LenhaDoChefao.PRECO_LENHA
	botao_lenha.pressed.connect(func() -> void:
		LenhaDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_lenha)
	var botao_camboa := Button.new()
	botao_camboa.text = "CAMBOA DO PONTO (R$ %d) — cada visita rende +R$11 no cerco que guardava a esperma ate a vez chegar" % CamboaDoPonto.PRECO_CAMBOA
	botao_camboa.disabled = CamboaDoPonto.comprada or Grana.grana < CamboaDoPonto.PRECO_CAMBOA
	botao_camboa.pressed.connect(func() -> void:
		CamboaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_camboa)
	var botao_jangada := Button.new()
	botao_jangada.text = "JANGADA DO QUINTAL (R$ %d) — cada visita rende +R$11 no passeio que a maré solta no quintal" % JangadaDoQuintal.PRECO_JANGADA
	botao_jangada.disabled = JangadaDoQuintal.comprada or Grana.grana < JangadaDoQuintal.PRECO_JANGADA
	botao_jangada.pressed.connect(func() -> void:
		JangadaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_jangada)
	var botao_biruta := Button.new()
	botao_biruta.text = "BIRUTA DA SEDE (R$ %d) — cada visita rende +R$11 no vento que avisava que a sede tinha dono" % BirutaDaSede.PRECO_BIRUTA
	botao_biruta.disabled = BirutaDaSede.comprada or Grana.grana < BirutaDaSede.PRECO_BIRUTA
	botao_biruta.pressed.connect(func() -> void:
		BirutaDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_biruta)
	var botao_galeao := Button.new()
	botao_galeao.text = "GALEAO DO BOLETIM (R$ %d) — cada visita rende +R$11 no navio de papel que navegava a prova ate o fim" % GaleaoDoBoletim.PRECO_GALEAO
	botao_galeao.disabled = GaleaoDoBoletim.comprada or Grana.grana < GaleaoDoBoletim.PRECO_GALEAO
	botao_galeao.pressed.connect(func() -> void:
		GaleaoDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_galeao)
	var botao_boia := Button.new()
	botao_boia.text = "BOIA DA ADEGA (R$ %d) — cada visita rende +R$11 na boia que nao deixava ninguem afundar no balcao" % BoiaDaAdega.PRECO_BOIA
	botao_boia.disabled = BoiaDaAdega.comprada or Grana.grana < BoiaDaAdega.PRECO_BOIA
	botao_boia.pressed.connect(func() -> void:
		BoiaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_boia)
	var botao_ponte := Button.new()
	botao_ponte.text = "PONTE DA PLACA (R$ %d) — cada visita rende +R$11 na trave que segurava a placa firme na chuva" % PonteDaPlaca.PRECO_PONTE
	botao_ponte.disabled = PonteDaPlaca.comprada or Grana.grana < PonteDaPlaca.PRECO_PONTE
	botao_ponte.pressed.connect(func() -> void:
		PonteDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_ponte)
	var botao_canoa := Button.new()
	botao_canoa.text = "CANOA DO OLEO (R$ %d) — cada visita rende +R$11 na canoa que atravessava a poça sem emborcar" % CanoaDoOleo.PRECO_CANOA
	botao_canoa.disabled = CanoaDoOleo.comprada or Grana.grana < CanoaDoOleo.PRECO_CANOA
	botao_canoa.pressed.connect(func() -> void:
		CanoaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_canoa)
	var botao_candeeiro := Button.new()
	botao_candeeiro.text = "CANDEEIRO DO SEGURO (R$ %d) — cada visita rende +R$11 na luz que vigiava o cofre a noite toda" % CandeeiroDoSeguro.PRECO_CANDEEIRO
	botao_candeeiro.disabled = CandeeiroDoSeguro.comprada or Grana.grana < CandeeiroDoSeguro.PRECO_CANDEEIRO
	botao_candeeiro.pressed.connect(func() -> void:
		CandeeiroDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_candeeiro)
	var botao_guaiaca := Button.new()
	botao_guaiaca.text = "GUAIACA DA SORTE (R$ %d) — cada visita rende +R$11 na bolsa de couro que o bisavo apertava antes da carta" % GuaiacaDaSorte.PRECO_GUAIACA
	botao_guaiaca.disabled = GuaiacaDaSorte.comprada or Grana.grana < GuaiacaDaSorte.PRECO_GUAIACA
	botao_guaiaca.pressed.connect(func() -> void:
		GuaiacaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_guaiaca)
	var botao_gergelim := Button.new()
	botao_gergelim.text = "GERGELIM DO VIP (R$ %d) — cada visita rende +R$11 nas sementinhas crocantes do grao guardado na cutuca" % GergelimDoVip.PRECO_GERGELIM
	botao_gergelim.disabled = GergelimDoVip.comprada or Grana.grana < GergelimDoVip.PRECO_GERGELIM
	botao_gergelim.pressed.connect(func() -> void:
		GergelimDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_gergelim)
	var botao_moenda := Button.new()
	botao_moenda.text = "MOENDA DO EVENTOS (R$ %d) — cada visita rende +R$11 no caldo de cana que girava a moenda de viga" % MoendaDoEventos.PRECO_MOENDA
	botao_moenda.disabled = MoendaDoEventos.comprada or Grana.grana < MoendaDoEventos.PRECO_MOENDA
	botao_moenda.pressed.connect(func() -> void:
		MoendaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_moenda)
	var botao_jarrinha := Button.new()
	botao_jarrinha.text = "JARRINHA DA RIFA (R$ %d) — cada visita rende +R$11 no doce de leite que a vovó escondia da rifa" % JarrinhaDaRifa.PRECO_JARRINHA
	botao_jarrinha.disabled = JarrinhaDaRifa.comprada or Grana.grana < JarrinhaDaRifa.PRECO_JARRINHA
	botao_jarrinha.pressed.connect(func() -> void:
		JarrinhaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_jarrinha)
	var botao_xereta := Button.new()
	botao_xereta.text = "XERETA DO CHEFAO (R$ %d) — cada visita rende +R$11 no recado que passava de orelha em orelha na mesa do chefao" % XeretaDoChefao.PRECO_XERETA
	botao_xereta.disabled = XeretaDoChefao.comprada or Grana.grana < XeretaDoChefao.PRECO_XERETA
	botao_xereta.pressed.connect(func() -> void:
		XeretaDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_xereta)
	var botao_colmeia := Button.new()
	botao_colmeia.text = "COLMEIA DO PONTO (R$ %d) — cada visita rende +R$11 no mel que a vovó guardava pro cafe da folga" % ColmeiaDoPonto.PRECO_COLMEIA
	botao_colmeia.disabled = ColmeiaDoPonto.comprada or Grana.grana < ColmeiaDoPonto.PRECO_COLMEIA
	botao_colmeia.pressed.connect(func() -> void:
		ColmeiaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_colmeia)
	var botao_pe_de_manga := Button.new()
	botao_pe_de_manga.text = "PE DE MANGA DO QUINTAL (R$ %d) — cada visita rende +R$11 na sombra do mangueiral que dava manga doce o ano todo" % PeDeMangaDoQuintal.PRECO_PE_DE_MANGA
	botao_pe_de_manga.disabled = PeDeMangaDoQuintal.comprada or Grana.grana < PeDeMangaDoQuintal.PRECO_PE_DE_MANGA
	botao_pe_de_manga.pressed.connect(func() -> void:
		PeDeMangaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pe_de_manga)
	var botao_floreira := Button.new()
	botao_floreira.text = "FLOREIRA DA SEDE (R$ %d) — cada visita rende +R$11 nas flores que a vizinha regava na janela da sede" % FloreiraDaSede.PRECO_FLOREIRA
	botao_floreira.disabled = FloreiraDaSede.comprada or Grana.grana < FloreiraDaSede.PRECO_FLOREIRA
	botao_floreira.pressed.connect(func() -> void:
		FloreiraDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_floreira)
	var botao_brigadeiro := Button.new()
	botao_brigadeiro.text = "BRIGADEIRO DO BOLETIM (R$ %d) — cada visita rende +R$11 no doce que festejava a nota boa da escola" % BrigadeiroDoBoletim.PRECO_BRIGADEIRO
	botao_brigadeiro.disabled = BrigadeiroDoBoletim.comprada or Grana.grana < BrigadeiroDoBoletim.PRECO_BRIGADEIRO
	botao_brigadeiro.pressed.connect(func() -> void:
		BrigadeiroDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_brigadeiro)
	var botao_copo_raso := Button.new()
	botao_copo_raso.text = "COPO RASO DA ADEGA (R$ %d) — cada visita rende +R$11 na dose justa que o copo raso servia sem exagero" % CopoRasoDaAdega.PRECO_COPO_RASO
	botao_copo_raso.disabled = CopoRasoDaAdega.comprada or Grana.grana < CopoRasoDaAdega.PRECO_COPO_RASO
	botao_copo_raso.pressed.connect(func() -> void:
		CopoRasoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_copo_raso)
	var botao_baliza := Button.new()
	botao_baliza.text = "BALIZA DA PLACA (R$ %d) — cada visita rende +R$11 no marcador que avisava o fregues de longe onde era a placa" % BalizaDaPlaca.PRECO_BALIZA
	botao_baliza.disabled = BalizaDaPlaca.comprada or Grana.grana < BalizaDaPlaca.PRECO_BALIZA
	botao_baliza.pressed.connect(func() -> void:
		BalizaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_baliza)
	var botao_sirete := Button.new()
	botao_sirete.text = "SIRETE DO OLEO (R$ %d) — cada visita rende +R$11 a sirete que anunciava a chegada do fregues antes mesmo do motor ouvir" % SireteDoOleo.PRECO_SIRETE
	botao_sirete.disabled = SireteDoOleo.comprada or Grana.grana < SireteDoOleo.PRECO_SIRETE
	botao_sirete.pressed.connect(func() -> void:
		SireteDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_sirete)
	var botao_trigal := Button.new()
	botao_trigal.text = "TRIGAL DO SEGURO (R$ %d) — cada visita rende +R$11 o trigal que rendia a farinha que sustentava a sede do seguro" % TrigalDoSeguro.PRECO_TRIGAL
	botao_trigal.disabled = TrigalDoSeguro.comprada or Grana.grana < TrigalDoSeguro.PRECO_TRIGAL
	botao_trigal.pressed.connect(func() -> void:
		TrigalDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_trigal)
	var botao_fivela := Button.new()
	botao_fivela.text = "FIVELA DA SORTE (R$ %d) — cada visita rende +R$11 a fivela que segurava a guaiaca do bisavo enquanto ele apostava" % FivelaDaSorte.PRECO_FIVELA
	botao_fivela.disabled = FivelaDaSorte.comprada or Grana.grana < FivelaDaSorte.PRECO_FIVELA
	botao_fivela.pressed.connect(func() -> void:
		FivelaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_fivela)
	var botao_lapeleira := Button.new()
	botao_lapeleira.text = "LAPELEIRA DO VIP (R$ %d) — cada visita rende +R$11 a casaco que o vip deixava no encosto da poltrona" % LapeleiraDoVip.PRECO_LAPELEIRA
	botao_lapeleira.disabled = LapeleiraDoVip.comprada or Grana.grana < LapeleiraDoVip.PRECO_LAPELEIRA
	botao_lapeleira.pressed.connect(func() -> void:
		LapeleiraDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_lapeleira)
	var botao_palhico := Button.new()
	botao_palhico.text = "PALHICO DO EVENTOS (R$ %d) — cada visita rende +R$11 a risada que segurava o publico ate a ultima atracao" % PalhicoDoEventos.PRECO_PALHICO
	botao_palhico.disabled = PalhicoDoEventos.comprada or Grana.grana < PalhicoDoEventos.PRECO_PALHICO
	botao_palhico.pressed.connect(func() -> void:
		PalhicoDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_palhico)
	var botao_cumba := Button.new()
	botao_cumba.text = "CUMBA DA RIFA (R$ %d) — cada visita rende +R$11 a arruaça que animava a fila esperando o numero sorteado" % CumbaDaRifa.PRECO_CUMBA
	botao_cumba.disabled = CumbaDaRifa.comprada or Grana.grana < CumbaDaRifa.PRECO_CUMBA
	botao_cumba.pressed.connect(func() -> void:
		CumbaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_cumba)
	var botao_caserna := Button.new()
	botao_caserna.text = "CASERNA DO CHEFAO (R$ %d) — cada visita rende +R$11 o quarto onde os capangas dormiam de olho aberto" % CasernaDoChefao.PRECO_CASERNA
	botao_caserna.disabled = CasernaDoChefao.comprada or Grana.grana < CasernaDoChefao.PRECO_CASERNA
	botao_caserna.pressed.connect(func() -> void:
		CasernaDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_caserna)
	var botao_zangao := Button.new()
	botao_zangao.text = "ZANGAO DO PONTO (R$ %d) — cada visita rende +R$11 o rodizio que furava a fila do ponto sem levantar suspeita" % ZangaoDoPonto.PRECO_ZANGAO
	botao_zangao.disabled = ZangaoDoPonto.comprada or Grana.grana < ZangaoDoPonto.PRECO_ZANGAO
	botao_zangao.pressed.connect(func() -> void:
		ZangaoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_zangao)
	var botao_macieira := Button.new()
	botao_macieira.text = "MACIEIRA DO QUINTAL (R$ %d) — cada visita rende +R$11 a fruta que o quintal dava de graca toda virada de mes" % MacieiraDoQuintal.PRECO_MACIEIRA
	botao_macieira.disabled = MacieiraDoQuintal.comprada or Grana.grana < MacieiraDoQuintal.PRECO_MACIEIRA
	botao_macieira.pressed.connect(func() -> void:
		MacieiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_macieira)
	var botao_gaveteiro := Button.new()
	botao_gaveteiro.text = "GAVETEIRO DA SEDE (R$ %d) — cada visita rende +R$11 a gaveta que guardava o troco perdido da sede" % GaveteiroDaSede.PRECO_GAVETEIRO
	botao_gaveteiro.disabled = GaveteiroDaSede.comprada or Grana.grana < GaveteiroDaSede.PRECO_GAVETEIRO
	botao_gaveteiro.pressed.connect(func() -> void:
		GaveteiroDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_gaveteiro)
	var botao_biblioteca := Button.new()
	botao_biblioteca.text = "BIBLIOTECA DO BOLETIM (R$ %d) — cada visita rende +R$11 a estante que guardava a prova recolhida de todo mundo" % BibliotecaDoBoletim.PRECO_BIBLIOTECA
	botao_biblioteca.disabled = BibliotecaDoBoletim.comprada or Grana.grana < BibliotecaDoBoletim.PRECO_BIBLIOTECA
	botao_biblioteca.pressed.connect(func() -> void:
		BibliotecaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_biblioteca)
	var botao_despensa := Button.new()
	botao_despensa.text = "DESPENSA DA ADEGA (R$ %d) — cada visita rende +R$11 a prateleira que escondia o lanche da madrugada na adega" % DespensaDaAdega.PRECO_DESPENSA
	botao_despensa.disabled = DespensaDaAdega.comprada or Grana.grana < DespensaDaAdega.PRECO_DESPENSA
	botao_despensa.pressed.connect(func() -> void:
		DespensaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_despensa)
	var botao_flecha := Button.new()
	botao_flecha.text = "FLECHA DA PLACA (R$ %d) — cada visita rende +R$11 a seta que apontava a esquina pro fregues que chegava perdido" % FlechaDaPlaca.PRECO_FLECHA
	botao_flecha.disabled = FlechaDaPlaca.comprada or Grana.grana < FlechaDaPlaca.PRECO_FLECHA
	botao_flecha.pressed.connect(func() -> void:
		FlechaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_flecha)
	var botao_pipeta := Button.new()
	botao_pipeta.text = "PIPETA DO OLEO (R$ %d) — cada visita rende +R$11 a medida que media a gota certinha sem derramar nada" % PipetaDoOleo.PRECO_PIPETA
	botao_pipeta.disabled = PipetaDoOleo.comprada or Grana.grana < PipetaDoOleo.PRECO_PIPETA
	botao_pipeta.pressed.connect(func() -> void:
		PipetaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_pipeta)
	var botao_janeleira := Button.new()
	botao_janeleira.text = "JANELEIRA DO SEGURO (R$ %d) — cada visita rende +R$11 a grade que ninguem arrombava nunca" % JaneleiraDoSeguro.PRECO_JANELEIRA
	botao_janeleira.disabled = JaneleiraDoSeguro.comprada or Grana.grana < JaneleiraDoSeguro.PRECO_JANELEIRA
	botao_janeleira.pressed.connect(func() -> void:
		JaneleiraDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_janeleira)
	var botao_penca := Button.new()
	botao_penca.text = "PENCA DA SORTE (R$ %d) — cada visita rende +R$11 o molho de chaves que abria a gaveta da sorte" % PencaDaSorte.PRECO_PENCA
	botao_penca.disabled = PencaDaSorte.comprada or Grana.grana < PencaDaSorte.PRECO_PENCA
	botao_penca.pressed.connect(func() -> void:
		PencaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_penca)
	var botao_andor := Button.new()
	botao_andor.text = "ANDOR DO VIP (R$ %d) — cada visita rende +R$11 o colchao de seda que atravessava a sala no ombro da criacao" % AndorDoVip.PRECO_ANDOR
	botao_andor.disabled = AndorDoVip.comprada or Grana.grana < AndorDoVip.PRECO_ANDOR
	botao_andor.pressed.connect(func() -> void:
		AndorDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_andor)
	var botao_chilli := Button.new()
	botao_chilli.text = "CHILLI DO EVENTOS (R$ %d) — cada visita rende +R$11 a panela de ferro que ferveu a feira inteira numa tarde so" % ChilliDoEventos.PRECO_CHILLI
	botao_chilli.disabled = ChilliDoEventos.comprada or Grana.grana < ChilliDoEventos.PRECO_CHILLI
	botao_chilli.pressed.connect(func() -> void:
		ChilliDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_chilli)
	var botao_algibeira := Button.new()
	botao_algibeira.text = "ALGIBEIRA DA RIFA (R$ %d) — cada visita rende +R$11 o bilhete de ouro que dobrou dentro do colete ate a hora do sorteio" % AlgibeiraDaRifa.PRECO_ALGIBEIRA
	botao_algibeira.disabled = AlgibeiraDaRifa.comprada or Grana.grana < AlgibeiraDaRifa.PRECO_ALGIBEIRA
	botao_algibeira.pressed.connect(func() -> void:
		AlgibeiraDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_algibeira)
	var botao_engenho := Button.new()
	botao_engenho.text = "ENGENHO DO CHEFAO (R$ %d) — cada visita rende +R$11 a moenda que mastigava a cana noite adentro sem pedir licenca" % EngenhoDoChefao.PRECO_ENGENHO
	botao_engenho.disabled = EngenhoDoChefao.comprada or Grana.grana < EngenhoDoChefao.PRECO_ENGENHO
	botao_engenho.pressed.connect(func() -> void:
		EngenhoDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_engenho)
	var botao_tarrafa := Button.new()
	botao_tarrafa.text = "TARRAFA DO PONTO (R$ %d) — cada visita rende +R$11 a rede que abriu leque na agua e voltou cheia de prata" % TarrafaDoPonto.PRECO_TARRAFA
	botao_tarrafa.disabled = TarrafaDoPonto.comprada or Grana.grana < TarrafaDoPonto.PRECO_TARRAFA
	botao_tarrafa.pressed.connect(func() -> void:
		TarrafaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_tarrafa)
	var botao_viveiro := Button.new()
	botao_viveiro.text = "VIVEIRO DO QUINTAL (R$ %d) — cada visita rende +R$11 a estufa de ripas que criou muda por muda ate virar pomar" % ViveiroDoQuintal.PRECO_VIVEIRO
	botao_viveiro.disabled = ViveiroDoQuintal.comprada or Grana.grana < ViveiroDoQuintal.PRECO_VIVEIRO
	botao_viveiro.pressed.connect(func() -> void:
		ViveiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_viveiro)
	var botao_camareira := Button.new()
	botao_camareira.text = "CAMAREIRA DA SEDE (R$ %d) — cada visita rende +R$11 o travesseiro que ficou em pe de guerra cada manha sem falhar" % CamareiraDaSede.PRECO_CAMAREIRA
	botao_camareira.disabled = CamareiraDaSede.comprada or Grana.grana < CamareiraDaSede.PRECO_CAMAREIRA
	botao_camareira.pressed.connect(func() -> void:
		CamareiraDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_camareira)
	var botao_aplique := Button.new()
	botao_aplique.text = "APLIQUE DO BOLETIM (R$ %d) — cada visita rende +R$11 o monograma costurado no boletim que a feira inteira reconheceu de longe" % ApliqueDoBoletim.PRECO_APLIQUE
	botao_aplique.disabled = ApliqueDoBoletim.comprada or Grana.grana < ApliqueDoBoletim.PRECO_APLIQUE
	botao_aplique.pressed.connect(func() -> void:
		ApliqueDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_aplique)
	var botao_damajuana := Button.new()
	botao_damajuana.text = "DAMAJUANA DA ADEGA (R$ %d) — cada visita rende +R$11 o vidro redondo que guardou a colheita boa ate a festa" % DamajuanaDaAdega.PRECO_DAMAJUANA
	botao_damajuana.disabled = DamajuanaDaAdega.comprada or Grana.grana < DamajuanaDaAdega.PRECO_DAMAJUANA
	botao_damajuana.pressed.connect(func() -> void:
		DamajuanaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_damajuana)
	var botao_tonelica := Button.new()
	botao_tonelica.text = "TONELICA DA PLACA (R$ %d) — cada visita rende +R$11 a tonelica rende o barril pequeno que servia a bebida fria na feira das placas" % TonelicaDaPlaca.PRECO_TONELICA
	botao_tonelica.disabled = TonelicaDaPlaca.comprada or Grana.grana < TonelicaDaPlaca.PRECO_TONELICA
	botao_tonelica.pressed.connect(func() -> void:
		TonelicaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_tonelica)
	var botao_cantimplora := Button.new()
	botao_cantimplora.text = "CANTIMPLORA DO OLEO (R$ %d) — cada visita rende +R$11 a cantimplora guardava a agua limpa pro dia inteiro de trabalho no oleo" % CantimploraDoOleo.PRECO_CANTIMPLORA
	botao_cantimplora.disabled = CantimploraDoOleo.comprada or Grana.grana < CantimploraDoOleo.PRECO_CANTIMPLORA
	botao_cantimplora.pressed.connect(func() -> void:
		CantimploraDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_cantimplora)
	var botao_rezadeira := Button.new()
	botao_rezadeira.text = "REZADEIRA DO SEGURO (R$ %d) — cada visita rende +R$11 a rezadeira benzia o carro e o seguro nunca dava problema" % RezadeiraDoSeguro.PRECO_REZADEIRA
	botao_rezadeira.disabled = RezadeiraDoSeguro.comprada or Grana.grana < RezadeiraDoSeguro.PRECO_REZADEIRA
	botao_rezadeira.pressed.connect(func() -> void:
		RezadeiraDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_rezadeira)
	var botao_benzedeira := Button.new()
	botao_benzedeira.text = "BENZEDeira DA SORTE (R$ %d) — cada visita rende +R$11 a benzedeira abençoava a aposta e a sorte nunca faltava" % BenzedeiraDaSorte.PRECO_BENZEDeira
	botao_benzedeira.disabled = BenzedeiraDaSorte.comprada or Grana.grana < BenzedeiraDaSorte.PRECO_BENZEDeira
	botao_benzedeira.pressed.connect(func() -> void:
		BenzedeiraDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_benzedeira)
	var botao_coxia := Button.new()
	botao_coxia.text = "COXIA DO VIP (R$ %d) — cada visita rende +R$11 a coxia rendia o tapete estendido que levava o fregues vip ate a poltrona" % CoxiaDoVip.PRECO_COXIA
	botao_coxia.disabled = CoxiaDoVip.comprada or Grana.grana < CoxiaDoVip.PRECO_COXIA
	botao_coxia.pressed.connect(func() -> void:
		CoxiaDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_coxia)
	var botao_sanfona := Button.new()
	botao_sanfona.text = "SANFONA DO EVENTOS (R$ %d) — cada visita rende +R$11 a sanfona puxava o forro que fazia a feira inteira dançar até tarde" % SanfonaDoEventos.PRECO_SANFONA
	botao_sanfona.disabled = SanfonaDoEventos.comprada or Grana.grana < SanfonaDoEventos.PRECO_SANFONA
	botao_sanfona.pressed.connect(func() -> void:
		SanfonaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_sanfona)
	var botao_carretel := Button.new()
	botao_carretel.text = "CARRETEL DA RIFA (R$ %d) — cada visita rende +R$11 o carretel enrolava o fio que puxava o numero sorteado na hora certa" % CarretelDaRifa.PRECO_CARRETEL
	botao_carretel.disabled = CarretelDaRifa.comprada or Grana.grana < CarretelDaRifa.PRECO_CARRETEL
	botao_carretel.pressed.connect(func() -> void:
		CarretelDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_carretel)
	var botao_cacique := Button.new()
	botao_cacique.text = "CACIQUE DO CHEFAO (R$ %d) — cada visita rende +R$11 o cacique falava primeiro e a gangue inteira obedecia sem discutir" % CaciqueDoChefao.PRECO_CACIQUE
	botao_cacique.disabled = CaciqueDoChefao.comprada or Grana.grana < CaciqueDoChefao.PRECO_CACIQUE
	botao_cacique.pressed.connect(func() -> void:
		CaciqueDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_cacique)
	var botao_argola := Button.new()
	botao_argola.text = "ARGOLA DO PONTO (R$ %d) — cada visita rende +R$11 a argola brilhava na banca e o fregues acertava o cravo de primeira" % ArgolaDoPonto.PRECO_ARGOLA
	botao_argola.disabled = ArgolaDoPonto.comprada or Grana.grana < ArgolaDoPonto.PRECO_ARGOLA
	botao_argola.pressed.connect(func() -> void:
		ArgolaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_argola)
	var botao_valente := Button.new()
	botao_valente.text = "VALENTE DO QUINTAL (R$ %d) — cada visita rende +R$11 o valente do quintal empilhava os vasos sem quebrar um so" % ValenteDoQuintal.PRECO_VALENTE
	botao_valente.disabled = ValenteDoQuintal.comprada or Grana.grana < ValenteDoQuintal.PRECO_VALENTE
	botao_valente.pressed.connect(func() -> void:
		ValenteDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_valente)
	var botao_bilha := Button.new()
	botao_bilha.text = "BILHA DA SEDE (R$ %d) — cada visita rende +R$11 a bilha de barro que a sede guardava com agua fresca do manha" % BilhaDaSede.PRECO_BILHA
	botao_bilha.disabled = BilhaDaSede.comprada or Grana.grana < BilhaDaSede.PRECO_BILHA
	botao_bilha.pressed.connect(func() -> void:
		BilhaDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_bilha)
	var botao_rolima := Button.new()
	botao_rolima.text = "ROLIMA DO BOLETIM (R$ %d) — cada visita rende +R$11 o rolima que descia a ladeira do boletim sem freio e sem medo" % RolimaDoBoletim.PRECO_ROLIMA
	botao_rolima.disabled = RolimaDoBoletim.comprada or Grana.grana < RolimaDoBoletim.PRECO_ROLIMA
	botao_rolima.pressed.connect(func() -> void:
		RolimaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_rolima)
	var botao_pistola := Button.new()
	botao_pistola.text = "PISTOLA DA ADEGA (R$ %d) — cada visita rende +R$11 a pistola de esguicho que lavava a adega com um so jato" % PistolaDaAdega.PRECO_PISTOLA
	botao_pistola.disabled = PistolaDaAdega.comprada or Grana.grana < PistolaDaAdega.PRECO_PISTOLA
	botao_pistola.pressed.connect(func() -> void:
		PistolaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_pistola)
	var botao_boleadeiras := Button.new()
	botao_boleadeiras.text = "BOLEADEIRAS DA PLACA (R$ %d) — cada visita rende +R$11 as boleadeiras que giravam alto e prendiam o gado do campo" % BoleadeirasDaPlaca.PRECO_BOLEADEIRAS
	botao_boleadeiras.disabled = BoleadeirasDaPlaca.comprada or Grana.grana < BoleadeirasDaPlaca.PRECO_BOLEADEIRAS
	botao_boleadeiras.pressed.connect(func() -> void:
		BoleadeirasDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_boleadeiras)
	var botao_chiqueiro := Button.new()
	botao_chiqueiro.text = "CHIQUEIRO DO OLEO (R$ %d) — cada visita rende +R$11 o chiqueiro que o porco respeitava e a cerca nunca deixou vazar" % ChiqueiroDoOleo.PRECO_CHIQUEIRO
	botao_chiqueiro.disabled = ChiqueiroDoOleo.comprada or Grana.grana < ChiqueiroDoOleo.PRECO_CHIQUEIRO
	botao_chiqueiro.pressed.connect(func() -> void:
		ChiqueiroDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_chiqueiro)
	var botao_doutor := Button.new()
	botao_doutor.text = "DOUTOR DO SEGURO (R$ %d) — cada visita rende +R$11 o doutor que atestava a lavoura e livrava o seguro de multa" % DoutorDoSeguro.PRECO_DOUTOR
	botao_doutor.disabled = DoutorDoSeguro.comprada or Grana.grana < DoutorDoSeguro.PRECO_DOUTOR
	botao_doutor.pressed.connect(func() -> void:
		DoutorDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_doutor)
	var botao_berrante := Button.new()
	botao_berrante.text = "BERRANTE DA SORTE (R$ %d) — cada visita rende +R$11 o berrante que chamava a sorte de longe com um toque so" % BerranteDaSorte.PRECO_BERRANTE
	botao_berrante.disabled = BerranteDaSorte.comprada or Grana.grana < BerranteDaSorte.PRECO_BERRANTE
	botao_berrante.pressed.connect(func() -> void:
		BerranteDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_berrante)
	var botao_doceira := Button.new()
	botao_doceira.text = "DOCEIRA DO VIP (R$ %d) — cada visita rende +R$11 a doceira de lata que levava o doce quente ate a poltrona" % DoceiraDoVip.PRECO_DOCEIRA
	botao_doceira.disabled = DoceiraDoVip.comprada or Grana.grana < DoceiraDoVip.PRECO_DOCEIRA
	botao_doceira.pressed.connect(func() -> void:
		DoceiraDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_doceira)
	var botao_coxo := Button.new()
	botao_coxo.text = "COXO DO EVENTOS (R$ %d) — cada visita rende +R$11 o coxo de barro com caldo quentinho animava o eventos ate tarde" % CoxoDoEventos.PRECO_COXO
	botao_coxo.disabled = CoxoDoEventos.comprada or Grana.grana < CoxoDoEventos.PRECO_COXO
	botao_coxo.pressed.connect(func() -> void:
		CoxoDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_coxo)
	var botao_foice := Button.new()
	botao_foice.text = "FOICE DA RIFA (R$ %d) — cada visita rende +R$11 a foice ceifava o trigo que virava o premio da rifa no fim da tarde" % FoiceDaRifa.PRECO_FOICE
	botao_foice.disabled = FoiceDaRifa.comprada or Grana.grana < FoiceDaRifa.PRECO_FOICE
	botao_foice.pressed.connect(func() -> void:
		FoiceDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_foice)
	var botao_arroio := Button.new()
	botao_arroio.text = "ARROIO DO CHEFAO (R$ %d) — cada visita rende +R$11 o arroio cortava a vala que levava a agua ate o acampamento do chefao" % ArroioDoChefao.PRECO_ARROIO
	botao_arroio.disabled = ArroioDoChefao.comprada or Grana.grana < ArroioDoChefao.PRECO_ARROIO
	botao_arroio.pressed.connect(func() -> void:
		ArroioDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_arroio)
	var botao_bombacha := Button.new()
	botao_bombacha.text = "BOMBACHA DO PONTO (R$ %d) — cada visita rende +R$11 a bombacha do guasca guardava a moeda do troco que nunca faltava no ponto" % BombachaDoPonto.PRECO_BOMBACHA
	botao_bombacha.disabled = BombachaDoPonto.comprada or Grana.grana < BombachaDoPonto.PRECO_BOMBACHA
	botao_bombacha.pressed.connect(func() -> void:
		BombachaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_bombacha)
	var botao_rezende := Button.new()
	botao_rezende.text = "REZENDE DO QUINTAL (R$ %d) — cada visita rende +R$11 o rezende rendia a prata lavada que brilhava no quintal antes da feira abrir" % RezendeDoQuintal.PRECO_REZENDE
	botao_rezende.disabled = RezendeDoQuintal.comprada or Grana.grana < RezendeDoQuintal.PRECO_REZENDE
	botao_rezende.pressed.connect(func() -> void:
		RezendeDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_rezende)
	var botao_charrua := Button.new()
	botao_charrua.text = "CHARRUA DA SEDE (R$ %d) — cada visita rende +R$11 o charrua rendia o couro que forrava a sede e guardava o equipamento da chuva" % CharruaDaSede.PRECO_CHARRUA
	botao_charrua.disabled = CharruaDaSede.comprada or Grana.grana < CharruaDaSede.PRECO_CHARRUA
	botao_charrua.pressed.connect(func() -> void:
		CharruaDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_charrua)
	var botao_vargueiro := Button.new()
	botao_vargueiro.text = "VARGUEIRO DO BOLETIM (R$ %d) — cada visita rende +R$11 o vargueiro rendia a trilha que o boletim conhecia de cor e nunca se perdia" % VargueiroDoBoletim.PRECO_VARGUEIRO
	botao_vargueiro.disabled = VargueiroDoBoletim.comprada or Grana.grana < VargueiroDoBoletim.PRECO_VARGUEIRO
	botao_vargueiro.pressed.connect(func() -> void:
		VargueiroDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_vargueiro)
	var botao_minuano := Button.new()
	botao_minuano.text = "MINUANO DA ADEGA (R$ %d) — cada visita rende +R$11 o minuano rendia o vento frio que secava a adega e espantava o mofo da prateleira" % MinuanoDaAdega.PRECO_MINUANO
	botao_minuano.disabled = MinuanoDaAdega.comprada or Grana.grana < MinuanoDaAdega.PRECO_MINUANO
	botao_minuano.pressed.connect(func() -> void:
		MinuanoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_minuano)
	var botao_cuias := Button.new()
	botao_cuias.text = "CUIAS DA PLACA (R$ %d) — cada visita rende +R$11 as cuias rendiam o terere gelado que a placa servia ao fregues na porta da banca" % CuiasDaPlaca.PRECO_CUIAS
	botao_cuias.disabled = CuiasDaPlaca.comprada or Grana.grana < CuiasDaPlaca.PRECO_CUIAS
	botao_cuias.pressed.connect(func() -> void:
		CuiasDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_cuias)
	var botao_tarro := Button.new()
	botao_tarro.text = "TARRO DO OLEO (R$ %d) — cada visita rende +R$11 o tarro recolhia o oleo velho da bandeja e virava grana no fim do dia" % TarroDoOleo.PRECO_TARRO
	botao_tarro.disabled = TarroDoOleo.comprada or Grana.grana < TarroDoOleo.PRECO_TARRO
	botao_tarro.pressed.connect(func() -> void:
		TarroDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_tarro)
	var botao_poncho := Button.new()
	botao_poncho.text = "PONCHO DO SEGURO (R$ %d) — cada visita rende +R$11 o poncho enxugava o motorista da chuva e o seguro nao pagava um tostao de resfriado" % PonchoDoSeguro.PRECO_PONCHO
	botao_poncho.disabled = PonchoDoSeguro.comprada or Grana.grana < PonchoDoSeguro.PRECO_PONCHO
	botao_poncho.pressed.connect(func() -> void:
		PonchoDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_poncho)
	var botao_poleiro := Button.new()
	botao_poleiro.text = "POLEIRO DA SORTE (R$ %d) — cada visita rende +R$11 o poleiro dava pouso pro passaro da sorte e ele nunca mais voou pra outra banca" % PoleiroDaSorte.PRECO_POLEIRO
	botao_poleiro.disabled = PoleiroDaSorte.comprada or Grana.grana < PoleiroDaSorte.PRECO_POLEIRO
	botao_poleiro.pressed.connect(func() -> void:
		PoleiroDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_poleiro)
	var botao_palenque := Button.new()
	botao_palenque.text = "PALENQUE DO VIP (R$ %d) — cada visita rende +R$11 o palenque amarrava o cavalo do vip na porta e ele ficava comprando ate o sol se pôr" % PalenqueDoVip.PRECO_PALENQUE
	botao_palenque.disabled = PalenqueDoVip.comprada or Grana.grana < PalenqueDoVip.PRECO_PALENQUE
	botao_palenque.pressed.connect(func() -> void:
		PalenqueDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_palenque)
	var botao_tropa := Button.new()
	botao_tropa.text = "TROPA DO EVENTOS (R$ %d) — cada visita rende +R$11 a tropa de burros carregava o palco do eventos de longe e nada ficava pra tras" % TropaDoEventos.PRECO_TROPA
	botao_tropa.disabled = TropaDoEventos.comprada or Grana.grana < TropaDoEventos.PRECO_TROPA
	botao_tropa.pressed.connect(func() -> void:
		TropaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_tropa)
	var botao_talabarte := Button.new()
	botao_talabarte.text = "TALABARTE DA RIFA (R$ %d) — cada visita rende +R$11 o talabarte segurava a espingarda do vencedor e ele colava na banca pra rifa seguinte" % TalabarteDaRifa.PRECO_TALABARTE
	botao_talabarte.disabled = TalabarteDaRifa.comprada or Grana.grana < TalabarteDaRifa.PRECO_TALABARTE
	botao_talabarte.pressed.connect(func() -> void:
		TalabarteDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_talabarte)
	var botao_rebenque := Button.new()
	botao_rebenque.text = "REBENQUE DO CHEFAO (R$ %d) — cada visita rende +R$11 o rebenque era o castigo leve que punia o capanga que roubava troco do chefao" % RebenqueDoChefao.PRECO_REBENQUE
	botao_rebenque.disabled = RebenqueDoChefao.comprada or Grana.grana < RebenqueDoChefao.PRECO_REBENQUE
	botao_rebenque.pressed.connect(func() -> void:
		RebenqueDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_rebenque)
	var botao_cangalha := Button.new()
	botao_cangalha.text = "CANGALHA DO PONTO (R$ %d) — cada visita rende +R$11 a cangalha do burro levava o mate e a merenda do caixa e ninguem parava o ponto pro almoco" % CangalhaDoPonto.PRECO_CANGALHA
	botao_cangalha.disabled = CangalhaDoPonto.comprada or Grana.grana < CangalhaDoPonto.PRECO_CANGALHA
	botao_cangalha.pressed.connect(func() -> void:
		CangalhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_cangalha)
	var botao_manilha := Button.new()
	botao_manilha.text = "MANILHA DO QUINTAL (R$ %d) — cada visita rende +R$11 a manilha que fechava o portao do quintal e rendia prata a cada visita recebida" % ManilhaDoQuintal.PRECO_MANILHA
	botao_manilha.disabled = ManilhaDoQuintal.comprada or Grana.grana < ManilhaDoQuintal.PRECO_MANILHA
	botao_manilha.pressed.connect(func() -> void:
		ManilhaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_manilha)
	var botao_botina := Button.new()
	botao_botina.text = "BOTINA DA SEDE (R$ %d) — cada visita rende +R$11 a botina de couro da sede que calçava o pe e rendia prata a cada visita" % BotinaDaSede.PRECO_BOTINA
	botao_botina.disabled = BotinaDaSede.comprada or Grana.grana < BotinaDaSede.PRECO_BOTINA
	botao_botina.pressed.connect(func() -> void:
		BotinaDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_botina)
	var botao_abano := Button.new()
	botao_abano.text = "ABANO DO BOLETIM (R$ %d) — cada visita rende +R$11 o abano que espantava o calor do boletim e rendia prata a cada leitura" % AbanoDoBoletim.PRECO_ABANO
	botao_abano.disabled = AbanoDoBoletim.comprada or Grana.grana < AbanoDoBoletim.PRECO_ABANO
	botao_abano.pressed.connect(func() -> void:
		AbanoDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_abano)
	var botao_bachicha := Button.new()
	botao_bachicha.text = "BACHICHA DA ADEGA (R$ %d) — cada visita rende +R$11 a bachicha enrolada na adega que rendia prata a cada clienta servida" % BachichaDaAdega.PRECO_BACHICHA
	botao_bachicha.disabled = BachichaDaAdega.comprada or Grana.grana < BachichaDaAdega.PRECO_BACHICHA
	botao_bachicha.pressed.connect(func() -> void:
		BachichaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_bachicha)
	var botao_borrego := Button.new()
	botao_borrego.text = "BORREGO DA PLACA (R$ %d) — cada visita rende +R$11 o borrego que pastava junto a placa e rendia prata a cada fregues cedo" % BorregoDaPlaca.PRECO_BORREGO
	botao_borrego.disabled = BorregoDaPlaca.comprada or Grana.grana < BorregoDaPlaca.PRECO_BORREGO
	botao_borrego.pressed.connect(func() -> void:
		BorregoDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_borrego)
	var botao_borralheira := Button.new()
	botao_borralheira.text = "BORRALHEIRA DO OLEO (R$ %d) — cada visita rende +R$11 a borralheira que acendia o fogo do oleo e rendia prata a cada peça temperada" % BorralheiraDoOleo.PRECO_BORRALHEIRA
	botao_borralheira.disabled = BorralheiraDoOleo.comprada or Grana.grana < BorralheiraDoOleo.PRECO_BORRALHEIRA
	botao_borralheira.pressed.connect(func() -> void:
		BorralheiraDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_borralheira)
	var botao_bule := Button.new()
	botao_bule.text = "BULE DO SEGURO (R$ %d) — cada visita rende +R$11 o bule que servia chá quente no seguro e rendia prata a cada sinistro evitado" % BuleDoSeguro.PRECO_BULE
	botao_bule.disabled = BuleDoSeguro.comprada or Grana.grana < BuleDoSeguro.PRECO_BULE
	botao_bule.pressed.connect(func() -> void:
		BuleDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_bule)
	var botao_cuspideira := Button.new()
	botao_cuspideira.text = "CUSPIDEIRA DA SORTE (R$ %d) — cada visita rende +R$11 a cuspideira que acertava a moeda da sorte de longe e rendia prata a cada tiro" % CuspideiraDaSorte.PRECO_CUSPIDEIRA
	botao_cuspideira.disabled = CuspideiraDaSorte.comprada or Grana.grana < CuspideiraDaSorte.PRECO_CUSPIDEIRA
	botao_cuspideira.pressed.connect(func() -> void:
		CuspideiraDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_cuspideira)
	var botao_guampa := Button.new()
	botao_guampa.text = "GUAMPA DO VIP (R$ %d) — cada visita rende +R$11 a guampa que anunciava o vip na porta do clube e a cada toque trazia prata para a mesa" % GuampaDoVip.PRECO_GUAMPA
	botao_guampa.disabled = GuampaDoVip.comprada or Grana.grana < GuampaDoVip.PRECO_GUAMPA
	botao_guampa.pressed.connect(func() -> void:
		GuampaDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_guampa)
	var botao_trincheta := Button.new()
	botao_trincheta.text = "TRINCHETA DO EVENTOS (R$ %d) — cada visita rende +R$11 a trincheta que aparava o pano do palco e a cada corte deixava o eventos redondo" % TrinchetaDoEventos.PRECO_TRINCHETA
	botao_trincheta.disabled = TrinchetaDoEventos.comprada or Grana.grana < TrinchetaDoEventos.PRECO_TRINCHETA
	botao_trincheta.pressed.connect(func() -> void:
		TrinchetaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_trincheta)
	var botao_cutelo := Button.new()
	botao_cutelo.text = "CUTELO DA RIFA (R$ %d) — cada visita rende +R$11 o cutelo que afiava o premio da rifa e a cada passo deixava a banca tinindo" % CuteloDaRifa.PRECO_CUTELO
	botao_cutelo.disabled = CuteloDaRifa.comprada or Grana.grana < CuteloDaRifa.PRECO_CUTELO
	botao_cutelo.pressed.connect(func() -> void:
		CuteloDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_cutelo)
	var botao_peia := Button.new()
	botao_peia.text = "PEIA DO CHEFAO (R$ %d) — cada visita rende +R$11 a peia que marcava o capanga desobediente e a cada vez arrumava troco novo pro chefao" % PeiaDoChefao.PRECO_PEIA
	botao_peia.disabled = PeiaDoChefao.comprada or Grana.grana < PeiaDoChefao.PRECO_PEIA
	botao_peia.pressed.connect(func() -> void:
		PeiaDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_peia)
	var botao_curro := Button.new()
	botao_curro.text = "CURRO DO PONTO (R$ %d) — cada visita rende +R$11 o curro que fechava o gado na hora do ponto e a cada volta trazia prata pro bolso" % CurroDoPonto.PRECO_CURRO
	botao_curro.disabled = CurroDoPonto.comprada or Grana.grana < CurroDoPonto.PRECO_CURRO
	botao_curro.pressed.connect(func() -> void:
		CurroDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_curro)
	var botao_curinga := Button.new()
	botao_curinga.text = "CURINGA DO QUINTAL (R$ %d) — cada visita rende +R$11 o curinga que virava a carta da feira e a cada rodada deixava prata no quintal" % CuringaDoQuintal.PRECO_CURINGA
	botao_curinga.disabled = CuringaDoQuintal.comprada or Grana.grana < CuringaDoQuintal.PRECO_CURINGA
	botao_curinga.pressed.connect(func() -> void:
		CuringaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_curinga)
	var botao_batente := Button.new()
	botao_batente.text = "BATENTE DA SEDE (R$ %d) — cada visita rende +R$11 o batente que travava a porta da sede na chuva e a cada tranco arrumava troco no caixa" % BatenteDaSede.PRECO_BATENTE
	botao_batente.disabled = BatenteDaSede.comprada or Grana.grana < BatenteDaSede.PRECO_BATENTE
	botao_batente.pressed.connect(func() -> void:
		BatenteDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_batente)
	var botao_surrao := Button.new()
	botao_surrao.text = "SURRAO DO BOLETIM (R$ %d) — cada visita rende +R$11 o surrao que guardava o couro do recado e a cada chegada deixava prata na banca" % SurraoDoBoletim.PRECO_SURRAO
	botao_surrao.disabled = SurraoDoBoletim.comprada or Grana.grana < SurraoDoBoletim.PRECO_SURRAO
	botao_surrao.pressed.connect(func() -> void:
		SurraoDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_surrao)
	var botao_alqueire := Button.new()
	botao_alqueire.text = "ALQUEIRE DA ADEGA (R$ %d) — cada visita rende +R$11 o alqueire dosava o vinho da adega sem derramar uma gota e a clienta voltava sempre" % AlqueireDaAdega.PRECO_ALQUEIRE
	botao_alqueire.disabled = AlqueireDaAdega.comprada or Grana.grana < AlqueireDaAdega.PRECO_ALQUEIRE
	botao_alqueire.pressed.connect(func() -> void:
		AlqueireDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_alqueire)
	var botao_esporao := Button.new()
	botao_esporao.text = "ESPORAO DA PLACA (R$ %d) — cada visita rende +R$11 o esporao cantava no salto da bota e o fregues da banca chegava na hora certa" % EsporaoDaPlaca.PRECO_ESPORAO
	botao_esporao.disabled = EsporaoDaPlaca.comprada or Grana.grana < EsporaoDaPlaca.PRECO_ESPORAO
	botao_esporao.pressed.connect(func() -> void:
		EsporaoDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_esporao)
	var botao_frasco := Button.new()
	botao_frasco.text = "FRASCO DO OLEO (R$ %d) — cada visita rende +R$11 o frasco de vidro guardava o oleo limpo da forja e o fregues pagava mais pelo pote cheio" % FrascoDoOleo.PRECO_FRASCO
	botao_frasco.disabled = FrascoDoOleo.comprada or Grana.grana < FrascoDoOleo.PRECO_FRASCO
	botao_frasco.pressed.connect(func() -> void:
		FrascoDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_frasco)
	var botao_botas := Button.new()
	botao_botas.text = "BOTAS DO SEGURO (R$ %d) — cada visita rende +R$11 as botas cruzavam no peito do peao da guarita e ele nunca derrubava a caixa na lama" % BotasDoSeguro.PRECO_BOTAS
	botao_botas.disabled = BotasDoSeguro.comprada or Grana.grana < BotasDoSeguro.PRECO_BOTAS
	botao_botas.pressed.connect(func() -> void:
		BotasDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_botas)
	var botao_truco := Button.new()
	botao_truco.text = "TRUCO DA SORTE (R$ %d) — cada visita rende +R$11 o truco cantado alto na mesa fazia o adversario entregar a mao e a banca embolsava" % TrucoDaSorte.PRECO_TRUCO
	botao_truco.disabled = TrucoDaSorte.comprada or Grana.grana < TrucoDaSorte.PRECO_TRUCO
	botao_truco.pressed.connect(func() -> void:
		TrucoDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_truco)
	var botao_sombrero := Button.new()
	botao_sombrero.text = "SOMBRERO DO VIP (R$ %d) — cada visita rende +R$11 o sombrero de aba larga marcou o vip na porta e a fila inteira quis entrar junto" % SombreroDoVip.PRECO_SOMBRERO
	botao_sombrero.disabled = SombreroDoVip.comprada or Grana.grana < SombreroDoVip.PRECO_SOMBRERO
	botao_sombrero.pressed.connect(func() -> void:
		SombreroDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_sombrero)
	var botao_carreta := Button.new()
	botao_carreta.text = "CARRETA DO EVENTOS (R$ %d) — cada visita rende +R$11 a carreta chegava com o palco armado e a festa começava uma hora mais cedo" % CarretaDoEventos.PRECO_CARRETA
	botao_carreta.disabled = CarretaDoEventos.comprada or Grana.grana < CarretaDoEventos.PRECO_CARRETA
	botao_carreta.pressed.connect(func() -> void:
		CarretaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_carreta)
	var botao_boleadora := Button.new()
	botao_boleadora.text = "BOLEADORA DA RIFA (R$ %d) — cada visita rende +R$11 a boleadora girava no alto da banca e o bilhete premiado caia sempre na mao certa" % BoleadoraDaRifa.PRECO_BOLEADORA
	botao_boleadora.disabled = BoleadoraDaRifa.comprada or Grana.grana < BoleadoraDaRifa.PRECO_BOLEADORA
	botao_boleadora.pressed.connect(func() -> void:
		BoleadoraDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_boleadora)
	var botao_cassino := Button.new()
	botao_cassino.text = "CASSINO DO CHEFAO (R$ %d) — cada visita rende +R$11 o cassino ficava nos fundos da loja e o chefao nunca saia no vermelho porque a banca era dele" % CassinoDoChefao.PRECO_CASSINO
	botao_cassino.disabled = CassinoDoChefao.comprada or Grana.grana < CassinoDoChefao.PRECO_CASSINO
	botao_cassino.pressed.connect(func() -> void:
		CassinoDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_cassino)
	var botao_sorongo := Button.new()
	botao_sorongo.text = "SORONGO DO PONTO (R$ %d) — cada visita rende +R$11 o sorongo era o couro que carregava o charque do poncho e o peao nunca parava de trabalhar de barriga vazia" % SorongoDoPonto.PRECO_SORONGO
	botao_sorongo.disabled = SorongoDoPonto.comprada or Grana.grana < SorongoDoPonto.PRECO_SORONGO
	botao_sorongo.pressed.connect(func() -> void:
		SorongoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_sorongo)
	var botao_taquara := Button.new()
	botao_taquara.text = "TAQUARA DO QUINTAL (R$ %d) — cada visita rende +R$11 a taquara amarrava o varal da fruta seca e nada se perdia no quintal depois da colheita" % TaquaraDoQuintal.PRECO_TAQUARA
	botao_taquara.disabled = TaquaraDoQuintal.comprada or Grana.grana < TaquaraDoQuintal.PRECO_TAQUARA
	botao_taquara.pressed.connect(func() -> void:
		TaquaraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_taquara)
	var botao_chiripa := Button.new()
	botao_chiripa.text = "CHIRIPA DA SEDE (R$ %d) — cada visita rende +R$11 a chiripa resolvia tudo com arame e paciencia e a sede nunca ficava parada por defeito" % ChiripaDaSede.PRECO_CHIRIPA
	botao_chiripa.disabled = ChiripaDaSede.comprada or Grana.grana < ChiripaDaSede.PRECO_CHIRIPA
	botao_chiripa.pressed.connect(func() -> void:
		ChiripaDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_chiripa)
	var botao_mosca := Button.new()
	botao_mosca.text = "MOSCA DO BOLETIM (R$ %d) — cada visita rende +R$11 a mosca era a fatia boa do churrasco e o boletim sempre chegava com recado doce pro dono" % MoscaDoBoletim.PRECO_MOSCA
	botao_mosca.disabled = MoscaDoBoletim.comprada or Grana.grana < MoscaDoBoletim.PRECO_MOSCA
	botao_mosca.pressed.connect(func() -> void:
		MoscaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_mosca)
	var botao_pinguela := Button.new()
	botao_pinguela.text = "PINGUELA DA ADEGA (R$ %d) — cada visita rende +R$11 a pinguela de madeira atravessava a lama do patio e nenhuma chuva afastava o fregues do balcao da adega" % PinguelaDaAdega.PRECO_PINGUELA
	botao_pinguela.disabled = PinguelaDaAdega.comprada or Grana.grana < PinguelaDaAdega.PRECO_PINGUELA
	botao_pinguela.pressed.connect(func() -> void:
		PinguelaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_pinguela)
	var botao_banderilha := Button.new()
	botao_banderilha.text = "BANDERILHA DA PLACA (R$ %d) — cada visita rende +R$11 a banderilha balancava no canto da placa e o fregues avistava a banca de longe na estrada" % BanderilhaDaPlaca.PRECO_BANDERILHA
	botao_banderilha.disabled = BanderilhaDaPlaca.comprada or Grana.grana < BanderilhaDaPlaca.PRECO_BANDERILHA
	botao_banderilha.pressed.connect(func() -> void:
		BanderilhaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_banderilha)
	var botao_cadimba := Button.new()
	botao_cadimba.text = "CADIMBA DO OLEO (R$ %d) — cada visita rende +R$11 a cadimba de barro guardava a gordura na sombra e nenhuma panela esquentava sem ela no barracao" % CadimbaDoOleo.PRECO_CADIMBA
	botao_cadimba.disabled = CadimbaDoOleo.comprada or Grana.grana < CadimbaDoOleo.PRECO_CADIMBA
	botao_cadimba.pressed.connect(func() -> void:
		CadimbaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_cadimba)
	var botao_fralda := Button.new()
	botao_fralda.text = "FRALDA DO SEGURO (R$ %d) — cada visita rende +R$11 a fralda branca na janela da guarita avisava todo mundo que nada se perdia ali sem resposta" % FraldaDoSeguro.PRECO_FRALDA
	botao_fralda.disabled = FraldaDoSeguro.comprada or Grana.grana < FraldaDoSeguro.PRECO_FRALDA
	botao_fralda.pressed.connect(func() -> void:
		FraldaDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_fralda)
	var botao_jaez := Button.new()
	botao_jaez.text = "JAEZ DA SORTE (R$ %d) — cada visita rende +R$11 o jaez de tinga na montaria da banca era adorno que impressionava e ninguem duvidava da prata" % JaezDaSorte.PRECO_JAEZ
	botao_jaez.disabled = JaezDaSorte.comprada or Grana.grana < JaezDaSorte.PRECO_JAEZ
	botao_jaez.pressed.connect(func() -> void:
		JaezDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_jaez)
	var botao_lacaca := Button.new()
	botao_lacaca.text = "LACACA DO VIP (R$ %d) — cada visita rende +R$11 a lacaca de prata na porta do clube anunciava quem chegava e a plateia rendia prata" % LacacaDoVip.PRECO_LACACA
	botao_lacaca.disabled = LacacaDoVip.comprada or Grana.grana < LacacaDoVip.PRECO_LACACA
	botao_lacaca.pressed.connect(func() -> void:
		LacacaDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_lacaca)
	var botao_retreta := Button.new()
	botao_retreta.text = "RETRETA DO EVENTOS (R$ %d) — cada visita rende +R$11 a retreta na frente do palco fazia a festa durar mais e cada tocada rendia prata" % RetretaDoEventos.PRECO_RETRETA
	botao_retreta.disabled = RetretaDoEventos.comprada or Grana.grana < RetretaDoEventos.PRECO_RETRETA
	botao_retreta.pressed.connect(func() -> void:
		RetretaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_retreta)
	var botao_urna := Button.new()
	botao_urna.text = "URNA DA RIFA (R$ %d) — cada visita rende +R$11 a urna de madeira guardava os bilhetes e cada tirada rendia prata pra banca" % UrnaDaRifa.PRECO_URNA
	botao_urna.disabled = UrnaDaRifa.comprada or Grana.grana < UrnaDaRifa.PRECO_URNA
	botao_urna.pressed.connect(func() -> void:
		UrnaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_urna)
	var botao_cavalo_de_pau := Button.new()
	botao_cavalo_de_pau.text = "CAVALO DE PAU DO CHEFAO (R$ %d) — cada visita rende +R$11 o cavalo de pau na estrada do fundao fazia o capanga voltar correndo e cada manobra rendia prata" % CavaloDePauDoChefao.PRECO_CAVALO_DE_PAU
	botao_cavalo_de_pau.disabled = CavaloDePauDoChefao.comprada or Grana.grana < CavaloDePauDoChefao.PRECO_CAVALO_DE_PAU
	botao_cavalo_de_pau.pressed.connect(func() -> void:
		CavaloDePauDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_cavalo_de_pau)
	var botao_mata_burro := Button.new()
	botao_mata_burro.text = "MATA BURRO DO PONTO (R$ %d) — cada visita rende +R$11 o mata burro na entrada derrubava a pressa do fregues e ele ficava comprando mais um pouquinho" % MataBurroDoPonto.PRECO_MATA_BURRO
	botao_mata_burro.disabled = MataBurroDoPonto.comprada or Grana.grana < MataBurroDoPonto.PRECO_MATA_BURRO
	botao_mata_burro.pressed.connect(func() -> void:
		MataBurroDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_mata_burro)
	var botao_mamoeiro := Button.new()
	botao_mamoeiro.text = "MAMOEIRO DO QUINTAL (R$ %d) — cada visita rende +R$11 o mamoeiro dava fruta doce pra visita provar e cada mamao colhido rendia prata" % MamoeiroDoQuintal.PRECO_MAMOEIRO
	botao_mamoeiro.disabled = MamoeiroDoQuintal.comprada or Grana.grana < MamoeiroDoQuintal.PRECO_MAMOEIRO
	botao_mamoeiro.pressed.connect(func() -> void:
		MamoeiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_mamoeiro)
	var botao_caneco := Button.new()
	botao_caneco.text = "CANECO DA SEDE (R$ %d) — cada visita rende +R$11 o caneco de cuia passava de mao em mao na sede e cada mate amargo rendia prata" % CanecoDaSede.PRECO_CANECO
	botao_caneco.disabled = CanecoDaSede.comprada or Grana.grana < CanecoDaSede.PRECO_CANECO
	botao_caneco.pressed.connect(func() -> void:
		CanecoDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_caneco)
	var botao_lacre := Button.new()
	botao_lacre.text = "LACRE DO BOLETIM (R$ %d) — cada visita rende +R$11 o lacre vedava o envelope do recado e ninguem olhava o que o boletim levava e cada carta rendia prata" % LacreDoBoletim.PRECO_LACRE
	botao_lacre.disabled = LacreDoBoletim.comprada or Grana.grana < LacreDoBoletim.PRECO_LACRE
	botao_lacre.pressed.connect(func() -> void:
		LacreDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_lacre)
	var botao_cachaca := Button.new()
	botao_cachaca.text = "CACHAÇA DA ADEGA (R$ %d) — cada visita rende +R$11 a cachaça era destilada na casinha do fundo e cada garrafa rendia prata pro caixa" % CachacaDaAdega.PRECO_CACHACA
	botao_cachaca.disabled = CachacaDaAdega.comprada or Grana.grana < CachacaDaAdega.PRECO_CACHACA
	botao_cachaca.pressed.connect(func() -> void:
		CachacaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_cachaca)
	var botao_prancha := Button.new()
	botao_prancha.text = "PRANCHA DA PLACA (R$ %d) — cada visita rende +R$11 a prancha nova encobria a placa velha e o nome da banca ficava sempre visível" % PranchaDaPlaca.PRECO_PRANCHA
	botao_prancha.disabled = PranchaDaPlaca.comprada or Grana.grana < PranchaDaPlaca.PRECO_PRANCHA
	botao_prancha.pressed.connect(func() -> void:
		PranchaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_prancha)
	var botao_bagaceira := Button.new()
	botao_bagaceira.text = "BAGACEIRA DO OLEO (R$ %d) — cada visita rende +R$11 a bagaceira prensava o resto do bagaco e cada gota que sobrava rendia prata" % BagaceiraDoOleo.PRECO_BAGACEIRA
	botao_bagaceira.disabled = BagaceiraDoOleo.comprada or Grana.grana < BagaceiraDoOleo.PRECO_BAGACEIRA
	botao_bagaceira.pressed.connect(func() -> void:
		BagaceiraDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_bagaceira)
	var botao_reboco := Button.new()
	botao_reboco.text = "REBOCO DO SEGURO (R$ %d) — cada visita rende +R$11 o reboco fresco tapava a rachadura antes que virasse sinistro e cada parede rendia prata" % RebocoDoSeguro.PRECO_REBOCO
	botao_reboco.disabled = RebocoDoSeguro.comprada or Grana.grana < RebocoDoSeguro.PRECO_REBOCO
	botao_reboco.pressed.connect(func() -> void:
		RebocoDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_reboco)
	var botao_chinela := Button.new()
	botao_chinela.text = "CHINELA DA SORTE (R$ %d) — cada visita rende +R$11 a chinela velha era o sapato da sorte que puxava a carta boa e cada rodada rendia prata" % ChinelaDaSorte.PRECO_CHINELA
	botao_chinela.disabled = ChinelaDaSorte.comprada or Grana.grana < ChinelaDaSorte.PRECO_CHINELA
	botao_chinela.pressed.connect(func() -> void:
		ChinelaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_chinela)
	var botao_faisca := Button.new()
	botao_faisca.text = "FAISCA DO VIP (R$ %d) — cada visita rende +R$11 o faisca do anel refletia o lampiao do clube e o brilho chamava a clienta mais rica" % FaiscaDoVip.PRECO_FAISCA
	botao_faisca.disabled = FaiscaDoVip.comprada or Grana.grana < FaiscaDoVip.PRECO_FAISCA
	botao_faisca.pressed.connect(func() -> void:
		FaiscaDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_faisca)
	var botao_bastiao := Button.new()
	botao_bastiao.text = "BASTIAO DO EVENTOS (R$ %d) — cada visita rende +R$11 o bastiao de toras segurava o palco firmado no chao e nada balia com o vento" % BastiaoDoEventos.PRECO_BASTIAO
	botao_bastiao.disabled = BastiaoDoEventos.comprada or Grana.grana < BastiaoDoEventos.PRECO_BASTIAO
	botao_bastiao.pressed.connect(func() -> void:
		BastiaoDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_bastiao)
	var botao_reco_reco := Button.new()
	botao_reco_reco.text = "RECO RECO DA RIFA (R$ %d) — cada visita rende +R$11 o reco reco chamava a roda da rifa do outro canto da feira e cada chamada rendia prata" % RecoRecoDaRifa.PRECO_RECO_RECO
	botao_reco_reco.disabled = RecoRecoDaRifa.comprada or Grana.grana < RecoRecoDaRifa.PRECO_RECO_RECO
	botao_reco_reco.pressed.connect(func() -> void:
		RecoRecoDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_reco_reco)
	var botao_tocaia := Button.new()
	botao_tocaia.text = "TOCAIA DO CHEFAO (R$ %d) — cada visita rende +R$11 a tocaia na curva da estrada vigiava quem chegava e nada entrava sem o chefao saber" % TocaiaDoChefao.PRECO_TOCAIA
	botao_tocaia.disabled = TocaiaDoChefao.comprada or Grana.grana < TocaiaDoChefao.PRECO_TOCAIA
	botao_tocaia.pressed.connect(func() -> void:
		TocaiaDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_tocaia)
	var botao_marfim := Button.new()
	botao_marfim.text = "MARFIM DO PONTO (R$ %d) — cada visita rende +R$11 o bicho de marfim no balcao era brinquedo de po de rir e a crianca ficava e o pai comprava" % MarfimDoPonto.PRECO_MARFIM
	botao_marfim.disabled = MarfimDoPonto.comprada or Grana.grana < MarfimDoPonto.PRECO_MARFIM
	botao_marfim.pressed.connect(func() -> void:
		MarfimDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_marfim)
	var botao_pessegueiro := Button.new()
	botao_pessegueiro.text = "PESSEGUEIRO DO QUINTAL (R$ %d) — cada visita rende +R$11 o pessegueiro dava a fruta macia que a visita levava de lembranca e cada cesta rendia prata" % PessegueiroDoQuintal.PRECO_PESSEGUEIRO
	botao_pessegueiro.disabled = PessegueiroDoQuintal.comprada or Grana.grana < PessegueiroDoQuintal.PRECO_PESSEGUEIRO
	botao_pessegueiro.pressed.connect(func() -> void:
		PessegueiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pessegueiro)
	var botao_alpendre := Button.new()
	botao_alpendre.text = "ALPENDRE DA SEDE (R$ %d) — cada visita rende +R$11 o alpendre dava sombra na entrada e o fregues esperava o servico sem reclamar" % AlpendreDaSede.PRECO_ALPENDRE
	botao_alpendre.disabled = AlpendreDaSede.comprada or Grana.grana < AlpendreDaSede.PRECO_ALPENDRE
	botao_alpendre.pressed.connect(func() -> void:
		AlpendreDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_alpendre)
	var botao_capa_de_couro := Button.new()
	botao_capa_de_couro.text = "CAPA DE COURO DO BOLETIM (R$ %d) — cada visita rende +R$11 a capa de couro protegia o caderno da chuva e nenhuma pagina se perdia" % CapaDeCouroDoBoletim.PRECO_CAPA_DE_COURO
	botao_capa_de_couro.disabled = CapaDeCouroDoBoletim.comprada or Grana.grana < CapaDeCouroDoBoletim.PRECO_CAPA_DE_COURO
	botao_capa_de_couro.pressed.connect(func() -> void:
		CapaDeCouroDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_capa_de_couro)
	var botao_tamanco := Button.new()
	botao_tamanco.text = "TAMANCO DA ADEGA (R$ %d) — cada visita rende +R$11 o tamanco de madeira batia no chao da varanda e o som avisava que a adega abriu" % TamancoDaAdega.PRECO_TAMANCO
	botao_tamanco.disabled = TamancoDaAdega.comprada or Grana.grana < TamancoDaAdega.PRECO_TAMANCO
	botao_tamanco.pressed.connect(func() -> void:
		TamancoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_tamanco)
	var botao_cerne := Button.new()
	botao_cerne.text = "CERNE DA PLACA (R$ %d) — cada visita rende +R$11 a madeira de cerne nao apodrecia nunca e o nome da banca ficava gravado pra sempre" % CerneDaPlaca.PRECO_CERNE
	botao_cerne.disabled = CerneDaPlaca.comprada or Grana.grana < CerneDaPlaca.PRECO_CERNE
	botao_cerne.pressed.connect(func() -> void:
		CerneDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_cerne)
	var botao_bica := Button.new()
	botao_bica.text = "BICA DO OLEO (R$ %d) — cada visita rende +R$11 a bica de cobre despejava o oleo quente em fio fino e nada se perdia e cada pinga rendia prata" % BicaDoOleo.PRECO_BICA
	botao_bica.disabled = BicaDoOleo.comprada or Grana.grana < BicaDoOleo.PRECO_BICA
	botao_bica.pressed.connect(func() -> void:
		BicaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_bica)
	var botao_correnteza := Button.new()
	botao_correnteza.text = "CORRENTEZA DO SEGURO (R$ %d) — cada visita rende +R$11 a correnteza levava embora todo perigo que tentava cruzar e nada chegava perto da banca" % CorrentezaDoSeguro.PRECO_CORRENTEZA
	botao_correnteza.disabled = CorrentezaDoSeguro.comprada or Grana.grana < CorrentezaDoSeguro.PRECO_CORRENTEZA
	botao_correnteza.pressed.connect(func() -> void:
		CorrentezaDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_correnteza)
	var botao_moeda_dourada := Button.new()
	botao_moeda_dourada.text = "MOEDA DOURADA DA SORTE (R$ %d) — cada visita rende +R$11 a moeda dourada era a do primeiro truco ganho e ela nunca saia da mesa e cada rodada rendia prata" % MoedaDouradaDaSorte.PRECO_MOEDA_DOURADA
	botao_moeda_dourada.disabled = MoedaDouradaDaSorte.comprada or Grana.grana < MoedaDouradaDaSorte.PRECO_MOEDA_DOURADA
	botao_moeda_dourada.pressed.connect(func() -> void:
		MoedaDouradaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_moeda_dourada)
	var botao_lua_de_prata := Button.new()
	botao_lua_de_prata.text = "LUA DE PRATA DO VIP (R$ %d) — cada visita rende +R$11 a lua de prata na sacada brilhava na noite da festa e o vip ficava ate o dia clarear" % LuaDePrataDoVip.PRECO_LUA_DE_PRATA
	botao_lua_de_prata.disabled = LuaDePrataDoVip.comprada or Grana.grana < LuaDePrataDoVip.PRECO_LUA_DE_PRATA
	botao_lua_de_prata.pressed.connect(func() -> void:
		LuaDePrataDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_lua_de_prata)
	var botao_facho := Button.new()
	botao_facho.text = "FACHO DO EVENTOS (R$ %d) — cada visita rende +R$11 o facho aceso iluminava a festa ate o alto da noite e ninguem ia embora cedo" % FachoDoEventos.PRECO_FACHO
	botao_facho.disabled = FachoDoEventos.comprada or Grana.grana < FachoDoEventos.PRECO_FACHO
	botao_facho.pressed.connect(func() -> void:
		FachoDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_facho)
	var botao_pedra_firme := Button.new()
	botao_pedra_firme.text = "PEDRA FIRME DA RIFA (R$ %d) — cada visita rende +R$11 a pedra firme aguentava qualquer vento da feira e a rifa nunca tombava" % PedraFirmeDaRifa.PRECO_PEDRA_FIRME
	botao_pedra_firme.disabled = PedraFirmeDaRifa.comprada or Grana.grana < PedraFirmeDaRifa.PRECO_PEDRA_FIRME
	botao_pedra_firme.pressed.connect(func() -> void:
		PedraFirmeDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_pedra_firme)
	var botao_chumbo_frio := Button.new()
	botao_chumbo_frio.text = "CHUMBO FRIO DO CHEFAO (R$ %d) — cada visita rende +R$11 o chumbo frio era o pote de prata que so o chefao servia e cada dose rendia prata" % ChumboFrioDoChefao.PRECO_CHUMBO_FRIO
	botao_chumbo_frio.disabled = ChumboFrioDoChefao.comprada or Grana.grana < ChumboFrioDoChefao.PRECO_CHUMBO_FRIO
	botao_chumbo_frio.pressed.connect(func() -> void:
		ChumboFrioDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_chumbo_frio)
	var botao_bule_de_ferro := Button.new()
	botao_bule_de_ferro.text = "BULE DE FERRO DO PONTO (R$ %d) — cada visita rende +R$11 o bule de ferro nunca esfriava e o cafe quente prendia o fregues na porta" % BuleDeFerroDoPonto.PRECO_BULE_DE_FERRO
	botao_bule_de_ferro.disabled = BuleDeFerroDoPonto.comprada or Grana.grana < BuleDeFerroDoPonto.PRECO_BULE_DE_FERRO
	botao_bule_de_ferro.pressed.connect(func() -> void:
		BuleDeFerroDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_bule_de_ferro)
	var botao_laranjeira := Button.new()
	botao_laranjeira.text = "LARANJEIRA DO QUINTAL (R$ %d) — cada visita rende +R$11 a laranjeira dava a fruta que cura resfriado e a visita nunca voltava de mao vazia" % LaranjeiraDoQuintal.PRECO_LARANJEIRA
	botao_laranjeira.disabled = LaranjeiraDoQuintal.comprada or Grana.grana < LaranjeiraDoQuintal.PRECO_LARANJEIRA
	botao_laranjeira.pressed.connect(func() -> void:
		LaranjeiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_laranjeira)
	var botao_vitrola := Button.new()
	botao_vitrola.text = "VITROLA DA SEDE (R$ %d) — cada visita rende +R$11 a vitrola tocava a milonga do fim de tarde e o fregues ficava ouvindo ate o disco virar" % VitrolaDaSede.PRECO_VITROLA
	botao_vitrola.disabled = VitrolaDaSede.comprada or Grana.grana < VitrolaDaSede.PRECO_VITROLA
	botao_vitrola.pressed.connect(func() -> void:
		VitrolaDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_vitrola)
	var botao_bico_de_pena := Button.new()
	botao_bico_de_pena.text = "BICO DE PENA DO BOLETIM (R$ %d) — cada visita rende +R$11 o bico de pena escrevia a letra fina que ninguem falsificava e cada linha rendia prata" % BicoDePenaDoBoletim.PRECO_BICO_DE_PENA
	botao_bico_de_pena.disabled = BicoDePenaDoBoletim.comprada or Grana.grana < BicoDePenaDoBoletim.PRECO_BICO_DE_PENA
	botao_bico_de_pena.pressed.connect(func() -> void:
		BicoDePenaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_bico_de_pena)
	var botao_copo_baixo := Button.new()
	botao_copo_baixo.text = "COPO BAIXO DA ADEGA (R$ %d) — cada visita rende +R$11 o copo baixo media a dose certa sem escorrer e cada gole rendia prata" % CopoBaixoDaAdega.PRECO_COPO_BAIXO
	botao_copo_baixo.disabled = CopoBaixoDaAdega.comprada or Grana.grana < CopoBaixoDaAdega.PRECO_COPO_BAIXO
	botao_copo_baixo.pressed.connect(func() -> void:
		CopoBaixoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_copo_baixo)
	var botao_lousao := Button.new()
	botao_lousao.text = "LOUSAO DA PLACA (R$ %d) — cada visita rende +R$11 o lousao engolia o sol e a letra preta ficava legivel na luz forte e cada passagem rendia prata" % LousaoDaPlaca.PRECO_LOUSAO
	botao_lousao.disabled = LousaoDaPlaca.comprada or Grana.grana < LousaoDaPlaca.PRECO_LOUSAO
	botao_lousao.pressed.connect(func() -> void:
		LousaoDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_lousao)
	var botao_mancal := Button.new()
	botao_mancal.text = "MANCAL DO OLEO (R$ %d) — cada visita rende +R$11 o mancal deixava a roda girar lisa sem engasgo nenhum e cada volta rendia prata" % MancalDoOleo.PRECO_MANCAL
	botao_mancal.disabled = MancalDoOleo.comprada or Grana.grana < MancalDoOleo.PRECO_MANCAL
	botao_mancal.pressed.connect(func() -> void:
		MancalDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_mancal)
	var botao_avalista := Button.new()
	botao_avalista.text = "AVALISTA DO SEGURO (R$ %d) — cada visita rende +R$11 o avalista assinava de proprio punho a garantia da banca e ninguem duvidava do papel e cada assinatura rendia prata" % AvalistaDoSeguro.PRECO_AVALISTA
	botao_avalista.disabled = AvalistaDoSeguro.comprada or Grana.grana < AvalistaDoSeguro.PRECO_AVALISTA
	botao_avalista.pressed.connect(func() -> void:
		AvalistaDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_avalista)
	var botao_pata_de_coelho := Button.new()
	botao_pata_de_coelho.text = "PATA DE COELHO DA SORTE (R$ %d) — cada visita rende +R$11 a pata de coelho pendurada na guaiaca secava ao sol e a sorte nunca virava as costas e cada carta rendia prata" % PataDeCoelhoDaSorte.PRECO_PATA_DE_COELHO
	botao_pata_de_coelho.disabled = PataDeCoelhoDaSorte.comprada or Grana.grana < PataDeCoelhoDaSorte.PRECO_PATA_DE_COELHO
	botao_pata_de_coelho.pressed.connect(func() -> void:
		PataDeCoelhoDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_pata_de_coelho)
	var botao_cadeira_de_pausa := Button.new()
	botao_cadeira_de_pausa.text = "CADEIRA DE PAUSA DO VIP (R$ %d) — cada visita rende +R$11 a cadeira de pausa era o encosto reservado do vip e ninguem tomava o lugar e cada pausa rendia prata" % CadeiraDePausaDoVip.PRECO_CADEIRA_DE_PAUSA
	botao_cadeira_de_pausa.disabled = CadeiraDePausaDoVip.comprada or Grana.grana < CadeiraDePausaDoVip.PRECO_CADEIRA_DE_PAUSA
	botao_cadeira_de_pausa.pressed.connect(func() -> void:
		CadeiraDePausaDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_cadeira_de_pausa)
	var botao_palheta := Button.new()
	botao_palheta.text = "PALHETA DO EVENTOS (R$ %d) — cada visita rende +R$11 a palheta marcava o compasso da danca no centro da festa e os pares seguiam o toque sem errar um passo e cada danca rendia prata" % PalhetaDoEventos.PRECO_PALHETA
	botao_palheta.disabled = PalhetaDoEventos.comprada or Grana.grana < PalhetaDoEventos.PRECO_PALHETA
	botao_palheta.pressed.connect(func() -> void:
		PalhetaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_palheta)
	var botao_minhoca := Button.new()
	botao_minhoca.text = "MINHOCA DA RIFA (R$ %d) — cada visita rende +R$11 a lata de minhoca do sitio era o premio vivo da rifa que todo pescador queria levar e cada bilhete rendia prata" % MinhocaDaRifa.PRECO_MINHOCA
	botao_minhoca.disabled = MinhocaDaRifa.comprada or Grana.grana < MinhocaDaRifa.PRECO_MINHOCA
	botao_minhoca.pressed.connect(func() -> void:
		MinhocaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_minhoca)
	var botao_chicote := Button.new()
	botao_chicote.text = "CHICOTE DO CHEFAO (R$ %d) — cada visita rende +R$11 o chicote de couro estalava alto no fundao e a ordem chegava antes da duvida e cada estalo rendia prata" % ChicoteDoChefao.PRECO_CHICOTE
	botao_chicote.disabled = ChicoteDoChefao.comprada or Grana.grana < ChicoteDoChefao.PRECO_CHICOTE
	botao_chicote.pressed.connect(func() -> void:
		ChicoteDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_chicote)
	var botao_cafezeiro := Button.new()
	botao_cafezeiro.text = "CAFEZEIRO DO PONTO (R$ %d) — cada visita rende +R$11 o cafezeiro de chapa tirava a seiva pura do po e o aroma cruzava a rua inteira e cada passada rendia prata" % CafezeiroDoPonto.PRECO_CAFEZEIRO
	botao_cafezeiro.disabled = CafezeiroDoPonto.comprada or Grana.grana < CafezeiroDoPonto.PRECO_CAFEZEIRO
	botao_cafezeiro.pressed.connect(func() -> void:
		CafezeiroDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_cafezeiro)
	var botao_jabuticaba := Button.new()
	botao_jabuticaba.text = "JABUTICABEIRA DO QUINTAL (R$ %d) — cada visita rende +R$11 a jabuticabeira carregava o cacho preto direto no tronco e a crianca colhia de boca cheia e cada bocado rendia prata" % JabuticabeiraDoQuintal.PRECO_JABUTICABA
	botao_jabuticaba.disabled = JabuticabeiraDoQuintal.comprada or Grana.grana < JabuticabeiraDoQuintal.PRECO_JABUTICABA
	botao_jabuticaba.pressed.connect(func() -> void:
		JabuticabeiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_jabuticaba)
	var botao_mesa_de_jantar := Button.new()
	botao_mesa_de_jantar.text = "MESA DE JANTAR DA SEDE (R$ %d) — cada visita rende +R$11 a mesa de jantar reunia a diretoria no fim do mes e decisao tomada rendia prata" % MesaDeJantarDaSede.PRECO_MESA_DE_JANTAR
	botao_mesa_de_jantar.disabled = MesaDeJantarDaSede.comprada or Grana.grana < MesaDeJantarDaSede.PRECO_MESA_DE_JANTAR
	botao_mesa_de_jantar.pressed.connect(func() -> void:
		MesaDeJantarDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_mesa_de_jantar)
	var botao_estilete := Button.new()
	botao_estilete.text = "ESTILETE DO BOLETIM (R$ %d) — cada visita rende +R$11 o estilete afiava a ponta do giz e a anotacao saia limpa sem borrao e cada risco rendia prata" % EstileteDoBoletim.PRECO_ESTILETE
	botao_estilete.disabled = EstileteDoBoletim.comprada or Grana.grana < EstileteDoBoletim.PRECO_ESTILETE
	botao_estilete.pressed.connect(func() -> void:
		EstileteDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_estilete)
	var botao_pregao := Button.new()
	botao_pregao.text = "PREGAO DA PLACA (R$ %d) — cada visita rende +R$11 o pregao de ferro forjado segurava a placa no muro mesmo quando o caminhao passava chacoalhando e cada passagem rendia prata" % PregaoDaPlaca.PRECO_PREGAO
	botao_pregao.disabled = PregaoDaPlaca.comprada or Grana.grana < PregaoDaPlaca.PRECO_PREGAO
	botao_pregao.pressed.connect(func() -> void:
		PregaoDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_pregao)
	var botao_virola := Button.new()
	botao_virola.text = "VIROLA DO OLEO (R$ %d) — cada visita rende +R$11 a virola de bronze travava o cano do oleo sem folga e a juncao nao pingava nunca e cada volta rendia prata" % VirolaDoOleo.PRECO_VIROLA
	botao_virola.disabled = VirolaDoOleo.comprada or Grana.grana < VirolaDoOleo.PRECO_VIROLA
	botao_virola.pressed.connect(func() -> void:
		VirolaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_virola)
	var botao_fiador := Button.new()
	botao_fiador.text = "FIADOR DO SEGURO (R$ %d) — cada visita rende +R$11 o fiador firmava a palavra com o nome limpo na feira e o contrato nunca caia e cada firma rendia prata" % FiadorDoSeguro.PRECO_FIADOR
	botao_fiador.disabled = FiadorDoSeguro.comprada or Grana.grana < FiadorDoSeguro.PRECO_FIADOR
	botao_fiador.pressed.connect(func() -> void:
		FiadorDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_fiador)
	var botao_domingo := Button.new()
	botao_domingo.text = "DOMINGO DA SORTE (R$ %d) — cada visita rende +R$11 o domingo era o dia em que a banca abria a mesa de graca e quem perdia na semana voltava a ganhar e cada domingo rendia prata" % DomingoDaSorte.PRECO_DOMINGO
	botao_domingo.disabled = DomingoDaSorte.comprada or Grana.grana < DomingoDaSorte.PRECO_DOMINGO
	botao_domingo.pressed.connect(func() -> void:
		DomingoDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_domingo)
	var botao_copo_de_prata := Button.new()
	botao_copo_de_prata.text = "COPO DE PRATA DO VIP (R$ %d) — cada visita rende +R$11 o copo de prata brilhava na mesa do clube e ninguem ousava sentar na cadeira vazia e cada rodada rendia prata" % CopoDePrataDoVip.PRECO_COPO_DE_PRATA
	botao_copo_de_prata.disabled = CopoDePrataDoVip.comprada or Grana.grana < CopoDePrataDoVip.PRECO_COPO_DE_PRATA
	botao_copo_de_prata.pressed.connect(func() -> void:
		CopoDePrataDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_copo_de_prata)
	var botao_lampeao := Button.new()
	botao_lampeao.text = "LAMPEAO DO EVENTOS (R$ %d) — cada visita rende +R$11 o lampeao no mastro clareava a rua inteira e a brincadeira seguia sem medo do escuro e cada noite rendia prata" % LampeaoDoEventos.PRECO_LAMPEAO
	botao_lampeao.disabled = LampeaoDoEventos.comprada or Grana.grana < LampeaoDoEventos.PRECO_LAMPEAO
	botao_lampeao.pressed.connect(func() -> void:
		LampeaoDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_lampeao)
	var botao_gaiola := Button.new()
	botao_gaiola.text = "GAIOLA DA RIFA (R$ %d) — cada visita rende +R$11 a gaiola do canario era o premio cantado da rifa e o passaro puxava a roda da feira e cada nota rendia prata" % GaiolaDaRifa.PRECO_GAIOLA
	botao_gaiola.disabled = GaiolaDaRifa.comprada or Grana.grana < GaiolaDaRifa.PRECO_GAIOLA
	botao_gaiola.pressed.connect(func() -> void:
		GaiolaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_gaiola)
	var botao_cacete := Button.new()
	botao_cacete.text = "CACETE DO CHEFAO (R$ %d) — cada visita rende +R$11 o cacete encerado repousava no canto da porta e a vista dele bastava pra manter a ordem e cada chegada rendia prata" % CaceteDoChefao.PRECO_CACETE
	botao_cacete.disabled = CaceteDoChefao.comprada or Grana.grana < CaceteDoChefao.PRECO_CACETE
	botao_cacete.pressed.connect(func() -> void:
		CaceteDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_cacete)
	var botao_broa := Button.new()
	botao_broa.text = "BROA DO PONTO (R$ %d) — cada visita rende +R$11 a broa de fuba chegava quente junto do cafe e o par nunca se separava na mesa e cada mordida rendia prata" % BroaDoPonto.PRECO_BROA
	botao_broa.disabled = BroaDoPonto.comprada or Grana.grana < BroaDoPonto.PRECO_BROA
	botao_broa.pressed.connect(func() -> void:
		BroaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_broa)
	var botao_goiabeira := Button.new()
	botao_goiabeira.text = "GOIABEIRA DO QUINTAL (R$ %d) — cada visita rende +R$11 a goiabeira dava a fruta que a vizinha trocava por doce de leite e cada saquinho rendia prata" % GoiabeiraDoQuintal.PRECO_GOIABEIRA
	botao_goiabeira.disabled = GoiabeiraDoQuintal.comprada or Grana.grana < GoiabeiraDoQuintal.PRECO_GOIABEIRA
	botao_goiabeira.pressed.connect(func() -> void:
		GoiabeiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_goiabeira)
	var botao_toalha_bordada := Button.new()
	botao_toalha_bordada.text = "TOALHA BORDADA DA SEDE (R$ %d) — cada visita rende +R$11 a toalha bordada com o nome da sede cobria a mesa de visitacao e dizia que ali se tratava bem quem chegava" % ToalhaBordadaDaSede.PRECO_TOALHA_BORDADA
	botao_toalha_bordada.disabled = ToalhaBordadaDaSede.comprada or Grana.grana < ToalhaBordadaDaSede.PRECO_TOALHA_BORDADA
	botao_toalha_bordada.pressed.connect(func() -> void:
		ToalhaBordadaDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_toalha_bordada)
	var botao_rubrica := Button.new()
	botao_rubrica.text = "RUBRICA DO BOLETIM (R$ %d) — cada visita rende +R$11 a rubrica fechava cada pagina com o risco autorizado da banca e ninguem alterava linha nenhuma e cada pagina rendia prata" % RubricaDoBoletim.PRECO_RUBRICA
	botao_rubrica.disabled = RubricaDoBoletim.comprada or Grana.grana < RubricaDoBoletim.PRECO_RUBRICA
	botao_rubrica.pressed.connect(func() -> void:
		RubricaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_rubrica)
	var botao_letra_de_forma := Button.new()
	botao_letra_de_forma.text = "LETRA DE FORMA DA PLACA (R$ %d) — cada visita rende +R$11 a letra de forma grande se leia de longe ate do outro lado da rua e ninguem passava reto e cada leitura rendia prata" % LetraDeFormaDaPlaca.PRECO_LETRA_DE_FORMA
	botao_letra_de_forma.disabled = LetraDeFormaDaPlaca.comprada or Grana.grana < LetraDeFormaDaPlaca.PRECO_LETRA_DE_FORMA
	botao_letra_de_forma.pressed.connect(func() -> void:
		LetraDeFormaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_letra_de_forma)
	var botao_almotolia := Button.new()
	botao_almotolia.text = "ALMOTOLIA DO OLEO (R$ %d) — cada visita rende +R$11 a almotolia de bico fino aplicava o oleo no ponto certo sem desperdicar uma gota e cada gota rendia prata" % AlmotoliaDoOleo.PRECO_ALMOTOLIA
	botao_almotolia.disabled = AlmotoliaDoOleo.comprada or Grana.grana < AlmotoliaDoOleo.PRECO_ALMOTOLIA
	botao_almotolia.pressed.connect(func() -> void:
		AlmotoliaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_almotolia)
	var botao_garantia_real := Button.new()
	botao_garantia_real.text = "GARANTIA REAL DO SEGURO (R$ %d) — cada visita rende +R$11 a garantia real era o galao de prata velha no cofre da guarita e quem via sabia que a banca valia e cada olhada rendia prata" % GarantiaRealDoSeguro.PRECO_GARANTIA_REAL
	botao_garantia_real.disabled = GarantiaRealDoSeguro.comprada or Grana.grana < GarantiaRealDoSeguro.PRECO_GARANTIA_REAL
	botao_garantia_real.pressed.connect(func() -> void:
		GarantiaRealDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_garantia_real)
	var botao_sezinho := Button.new()
	botao_sezinho.text = "SEZINHO DA SORTE (R$ %d) — cada visita rende +R$11 o sezinho era o bilhete premiado que o bisavo nunca resgatou e lembrava que sorte guardada rende mais e cada lembranca rendia prata" % SezinhoDaSorte.PRECO_SEZINHO
	botao_sezinho.disabled = SezinhoDaSorte.comprada or Grana.grana < SezinhoDaSorte.PRECO_SEZINHO
	botao_sezinho.pressed.connect(func() -> void:
		SezinhoDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_sezinho)
	var botao_fumaceiro := Button.new()
	botao_fumaceiro.text = "FUMACEIRO DO VIP (R$ %d) — cada visita rende +R$11 o fumaceiro do cachimo subia em espiral pela sala e o cheiro avisava quem mandava na mesa e cada baforada rendia prata" % FumaceiroDoVip.PRECO_FUMACEIRO
	botao_fumaceiro.disabled = FumaceiroDoVip.comprada or Grana.grana < FumaceiroDoVip.PRECO_FUMACEIRO
	botao_fumaceiro.pressed.connect(func() -> void:
		FumaceiroDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_fumaceiro)
	var botao_come_come := Button.new()
	botao_come_come.text = "COME COME DO EVENTOS (R$ %d) — cada visita rende +R$11 o come come no papel de seda era a bala que a menina repartia com o par de danca e cada papelzinho rendia prata" % ComeComeDoEventos.PRECO_COME_COME
	botao_come_come.disabled = ComeComeDoEventos.comprada or Grana.grana < ComeComeDoEventos.PRECO_COME_COME
	botao_come_come.pressed.connect(func() -> void:
		ComeComeDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_come_come)
	var botao_cantiga := Button.new()
	botao_cantiga.text = "CANTIGA DA RIFA (R$ %d) — cada visita rende +R$11 a cantiga do rifeiro anunciava o premio rimando de porta em porta e a dona da casa saia pra comprar e cada verso rendia prata" % CantigaDaRifa.PRECO_CANTIGA
	botao_cantiga.disabled = CantigaDaRifa.comprada or Grana.grana < CantigaDaRifa.PRECO_CANTIGA
	botao_cantiga.pressed.connect(func() -> void:
		CantigaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_cantiga)
	var botao_pomba := Button.new()
	botao_pomba.text = "POMBA DO CHEFAO (R$ %d) — cada visita rende +R$11 a pomba de correio do chefao cruzava o morro com recado amarrado na pata e ninguem interceptava mensagem do chefao" % PombaDoChefao.PRECO_POMBA
	botao_pomba.disabled = PombaDoChefao.comprada or Grana.grana < PombaDoChefao.PRECO_POMBA
	botao_pomba.pressed.connect(func() -> void:
		PombaDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_pomba)
	var botao_fartura := Button.new()
	botao_fartura.text = "FARTURA DO PONTO (R$ %d) — cada visita rende +R$11 o cheiro de fartura do ponto subia pela ladeira e anunciava o almoco antes do sino e quem passava sentia a barriga pedir" % FarturaDoPonto.PRECO_FARTURA
	botao_fartura.disabled = FarturaDoPonto.comprada or Grana.grana < FarturaDoPonto.PRECO_FARTURA
	botao_fartura.pressed.connect(func() -> void:
		FarturaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_fartura)
	var botao_jambo := Button.new()
	botao_jambo.text = "JAMBO DO QUINTAL (R$ %d) — cada visita rende +R$11 o jambeiro do quintal florava vermelho e caia petala no varal da vizinha que juntava num pote e vendia pra coroa fazer cha" % JamboDoQuintal.PRECO_JAMBO
	botao_jambo.disabled = JamboDoQuintal.comprada or Grana.grana < JamboDoQuintal.PRECO_JAMBO
	botao_jambo.pressed.connect(func() -> void:
		JamboDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_jambo)
	var botao_salinha := Button.new()
	botao_salinha.text = "SALINHA DA SEDE (R$ %d) — cada visita rende +R$11 a salinha dos fundos da sede virava consultorio de conselho e a coroa sentava no banco de madeira pra desabafar e saia mais leve" % SalinhaDaSede.PRECO_SALINHA
	botao_salinha.disabled = SalinhaDaSede.comprada or Grana.grana < SalinhaDaSede.PRECO_SALINHA
	botao_salinha.pressed.connect(func() -> void:
		SalinhaDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_salinha)
	var botao_smalto := Button.new()
	botao_smalto.text = "SMALTO DO BOLETIM (R$ %d) — cada visita rende +R$11 o pote de smalto do boletim coloria as placas de aviso da banca e o vermelho chamava o fregues de longe" % SmaltoDoBoletim.PRECO_SMALTO
	botao_smalto.disabled = SmaltoDoBoletim.comprada or Grana.grana < SmaltoDoBoletim.PRECO_SMALTO
	botao_smalto.pressed.connect(func() -> void:
		SmaltoDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_smalto)
	var botao_rolhador := Button.new()
	botao_rolhador.text = "ROLHADOR DA ADEGA (R$ %d) — cada visita rende +R$11 o rolhador de mola da adega vedava a garrafa sem derramar uma gota e a garrafa guardada estava inteira no outro dia" % RolhadorDaAdega.PRECO_ROLHADOR
	botao_rolhador.disabled = RolhadorDaAdega.comprada or Grana.grana < RolhadorDaAdega.PRECO_ROLHADOR
	botao_rolhador.pressed.connect(func() -> void:
		RolhadorDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_rolhador)
	var botao_esmalte := Button.new()
	botao_esmalte.text = "ESMALTE DA PLACA (R$ %d) — cada visita rende +R$11 o esmalte brilhante da placa devolvia o sol da tarde e a banca cintilava na esquina e o fregues achava que ali as coisas eram novas" % EsmalteDaPlaca.PRECO_ESMALTE
	botao_esmalte.disabled = EsmalteDaPlaca.comprada or Grana.grana < EsmalteDaPlaca.PRECO_ESMALTE
	botao_esmalte.pressed.connect(func() -> void:
		EsmalteDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_esmalte)
	var botao_pistao := Button.new()
	botao_pistao.text = "PISTAO DO OLEO (R$ %d) — cada visita rende +R$11 o pistao da bomba de oleo medido a golpe subia e descia no ritmo do pe do fregues e a medida nunca mentia" % PistaoDoOleo.PRECO_PISTAO
	botao_pistao.disabled = PistaoDoOleo.comprada or Grana.grana < PistaoDoOleo.PRECO_PISTAO
	botao_pistao.pressed.connect(func() -> void:
		PistaoDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_pistao)
	var botao_testemunha := Button.new()
	botao_testemunha.text = "TESTEMUNHA DO SEGURO (R$ %d) — cada visita rende +R$11 a testemunha do seguro assinava na linha de baixo da apolice e o nome dela valia mais que contrato impresso" % TestemunhaDoSeguro.PRECO_TESTEMUNHA
	botao_testemunha.disabled = TestemunhaDoSeguro.comprada or Grana.grana < TestemunhaDoSeguro.PRECO_TESTEMUNHA
	botao_testemunha.pressed.connect(func() -> void:
		TestemunhaDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_testemunha)
	var botao_cartomante := Button.new()
	botao_cartomante.text = "CARTOMANTE DA SORTE (R$ %d) — cada visita rende +R$11 a cartomante da banca abria o baralho cortado em tres pilhas e lia no meio qual fregues ia voltar com a grana do dia" % CartomanteDaSorte.PRECO_CARTOMANTE
	botao_cartomante.disabled = CartomanteDaSorte.comprada or Grana.grana < CartomanteDaSorte.PRECO_CARTOMANTE
	botao_cartomante.pressed.connect(func() -> void:
		CartomanteDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_cartomante)
	var botao_paliteiro := Button.new()
	botao_paliteiro.text = "PALITEIRO DO VIP (R$ %d) — cada visita rende +R$11 o paliteiro de prata do vip girava no centro da mesa e cada palito tirado de la era licenca de quem paga a conta" % PaliteiroDoVip.PRECO_PALITEIRO
	botao_paliteiro.disabled = PaliteiroDoVip.comprada or Grana.grana < PaliteiroDoVip.PRECO_PALITEIRO
	botao_paliteiro.pressed.connect(func() -> void:
		PaliteiroDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_paliteiro)
	var botao_bexiga := Button.new()
	botao_bexiga.text = "BEXIGA DO EVENTOS (R$ %d) — cada visita rende +R$11 a bexiga colorida do eventos estourava no horario combinado e o susto virava risada geral e a festa dobrava de tamanho" % BexigaDoEventos.PRECO_BEXIGA
	botao_bexiga.disabled = BexigaDoEventos.comprada or Grana.grana < BexigaDoEventos.PRECO_BEXIGA
	botao_bexiga.pressed.connect(func() -> void:
		BexigaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_bexiga)
	var botao_tabuleta := Button.new()
	botao_tabuleta.text = "TABULETA DA RIFA (R$ %d) — cada visita rende +R$11 a tabuleta pendurada no pescoco do rifeiro listava o premio em letra grande e quem lia ja vinha com o tostao na mao" % TabuletaDaRifa.PRECO_TABULETA
	botao_tabuleta.disabled = TabuletaDaRifa.comprada or Grana.grana < TabuletaDaRifa.PRECO_TABULETA
	botao_tabuleta.pressed.connect(func() -> void:
		TabuletaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_tabuleta)
	var botao_guarda_costas := Button.new()
	botao_guarda_costas.text = "GUARDA COSTAS DO CHEFAO (R$ %d) — cada visita rende +R$11 o guarda costas do chefao atravessava a rua com o passo lento e ninguem olhava nos olhos dele e a fila andava sozinha" % GuardaCostasDoChefao.PRECO_GUARDA_COSTAS
	botao_guarda_costas.disabled = GuardaCostasDoChefao.comprada or Grana.grana < GuardaCostasDoChefao.PRECO_GUARDA_COSTAS
	botao_guarda_costas.pressed.connect(func() -> void:
		GuardaCostasDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_guarda_costas)
	var botao_ralador := Button.new()
	botao_ralador.text = "RALADOR DO PONTO (R$ %d) — cada visita rende +R$11 o ralador de lata do ponto ralava o queijo por cima do prato ate a ultima farofa e o fregues pedia mais" % RaladorDoPonto.PRECO_RALADOR
	botao_ralador.disabled = RaladorDoPonto.comprada or Grana.grana < RaladorDoPonto.PRECO_RALADOR
	botao_ralador.pressed.connect(func() -> void:
		RaladorDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_ralador)
	var botao_cajueiro := Button.new()
	botao_cajueiro.text = "CAJUEIRO DO QUINTAL (R$ %d) — cada visita rende +R$11 o cajueiro do quintal dava o caju amarelo que a moenda virava suco gelado e o copo vendido na porta da cerca saciava o calor" % CajueiroDoQuintal.PRECO_CAJUEIRO
	botao_cajueiro.disabled = CajueiroDoQuintal.comprada or Grana.grana < CajueiroDoQuintal.PRECO_CAJUEIRO
	botao_cajueiro.pressed.connect(func() -> void:
		CajueiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cajueiro)
	var botao_campanhia := Button.new()
	botao_campanhia.text = "CAMPANHIA DA SEDE (R$ %d) — cada visita rende +R$11 a campanhia de lata da sede badalava no horario do cafe e o toque conhecido juntava a coroa na copa sem convite nenhum" % CampanhiaDaSede.PRECO_CAMPANHIA
	botao_campanhia.disabled = CampanhiaDaSede.comprada or Grana.grana < CampanhiaDaSede.PRECO_CAMPANHIA
	botao_campanhia.pressed.connect(func() -> void:
		CampanhiaDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_campanhia)
	var botao_estampa := Button.new()
	botao_estampa.text = "ESTAMPA DO BOLETIM (R$ %d) — cada visita rende +R$11 a estampa carimbada no rodape do boletim era o selo de nota dez da banca e o caderno com estampa valia mais na feira" % EstampaDoBoletim.PRECO_ESTAMPA
	botao_estampa.disabled = EstampaDoBoletim.comprada or Grana.grana < EstampaDoBoletim.PRECO_ESTAMPA
	botao_estampa.pressed.connect(func() -> void:
		EstampaDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_estampa)
	var botao_alcaravia := Button.new()
	botao_alcaravia.text = "ALCARAVIA DA ADEGA (R$ %d) — cada visita rende +R$11 a alcaravia de vidro grosso da adega guardava o licor da casa no fundo da prateleira e so quem era de confianca provava" % AlcaraviaDaAdega.PRECO_ALCARAVIA
	botao_alcaravia.disabled = AlcaraviaDaAdega.comprada or Grana.grana < AlcaraviaDaAdega.PRECO_ALCARAVIA
	botao_alcaravia.pressed.connect(func() -> void:
		AlcaraviaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_alcaravia)
	var botao_marquise := Button.new()
	botao_marquise.text = "MARQUISE DA PLACA (R$ %d) — cada visita rende +R$11 a marquise de lata sobre a placa da banca protegia o nome da chuva e do sol e o nome nao apagava nunca" % MarquiseDaPlaca.PRECO_MARQUISE
	botao_marquise.disabled = MarquiseDaPlaca.comprada or Grana.grana < MarquiseDaPlaca.PRECO_MARQUISE
	botao_marquise.pressed.connect(func() -> void:
		MarquiseDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_marquise)
	var botao_manometro := Button.new()
	botao_manometro.text = "MANOMETRO DO OLEO (R$ %d) — cada visita rende +R$11 o manometro do oleo de vidro redondo apontava a pressao certa da bomba e o fregues via o ponteiro e confiava na dose" % ManometroDoOleo.PRECO_MANOMETRO
	botao_manometro.disabled = ManometroDoOleo.comprada or Grana.grana < ManometroDoOleo.PRECO_MANOMETRO
	botao_manometro.pressed.connect(func() -> void:
		ManometroDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_manometro)
	var botao_guardiao := Button.new()
	botao_guardiao.text = "GUARDIAO DO SEGURO (R$ %d) — cada visita rende +R$11 o guardiao do seguro era o cachorro de rua adotado que dormia na porta da guarita e a banca dormia tranquila" % GuardiaoDoSeguro.PRECO_GUARDIAO
	botao_guardiao.disabled = GuardiaoDoSeguro.comprada or Grana.grana < GuardiaoDoSeguro.PRECO_GUARDIAO
	botao_guardiao.pressed.connect(func() -> void:
		GuardiaoDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_guardiao)
	var botao_cometa := Button.new()
	botao_cometa.text = "COMETA DA SORTE (R$ %d) — cada visita rende +R$11 o cometa de papelao dourado girava pendurado no teto da banca e quando parava apontando o fregues ele pagava em dobro" % CometaDaSorte.PRECO_COMETA
	botao_cometa.disabled = CometaDaSorte.comprada or Grana.grana < CometaDaSorte.PRECO_COMETA
	botao_cometa.pressed.connect(func() -> void:
		CometaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_cometa)
	var botao_charuteira := Button.new()
	botao_charuteira.text = "CHARUTEIRA DO VIP (R$ %d) — cada visita rende +R$11 a charuteira de couro do vip pendurava no bolso do colete e o caramelo apontado pra mesa dizia que ali se discutia negocio grande" % CharuteiraDoVip.PRECO_CHARUTEIRA
	botao_charuteira.disabled = CharuteiraDoVip.comprada or Grana.grana < CharuteiraDoVip.PRECO_CHARUTEIRA
	botao_charuteira.pressed.connect(func() -> void:
		CharuteiraDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_charuteira)
	var botao_matraca := Button.new()
	botao_matraca.text = "MATRACA DO EVENTOS (R$ %d) — cada visita rende +R$11 a matraca do eventos rodava na mao do animador e o ratata avisava o bairro que a festa comecou e a rua inteira virou pra ca" % MatracaDoEventos.PRECO_MATRACA
	botao_matraca.disabled = MatracaDoEventos.comprada or Grana.grana < MatracaDoEventos.PRECO_MATRACA
	botao_matraca.pressed.connect(func() -> void:
		MatracaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_matraca)
	var botao_tarraxa := Button.new()
	botao_tarraxa.text = "TARRAXA DA RIFA (R$ %d) — cada visita rende +R$11 a tarraxa de papel da rifa enrolava o bilhete do premio dentro do rolo e quem comprava desenrolava devagar sentindo a sorte vir" % TarraxaDaRifa.PRECO_TARRAXA
	botao_tarraxa.disabled = TarraxaDaRifa.comprada or Grana.grana < TarraxaDaRifa.PRECO_TARRAXA
	botao_tarraxa.pressed.connect(func() -> void:
		TarraxaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_tarraxa)
	var botao_tirano := Button.new()
	botao_tirano.text = "TIRANO DO CHEFAO (R$ %d) — cada visita rende +R$11 o espelho do tirano do chefao pendurado na parede do fundao devolvia a silhueta dele de frente pra porta e quem entrava ja saia cumprimentando" % TiranoDoChefao.PRECO_TIRANO
	botao_tirano.disabled = TiranoDoChefao.comprada or Grana.grana < TiranoDoChefao.PRECO_TIRANO
	botao_tirano.pressed.connect(func() -> void:
		TiranoDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_tirano)
	var botao_garfo := Button.new()
	botao_garfo.text = "GARFO DO PONTO (R$ %d) — cada visita rende +R$11 o garfo grande do ponto fincava na pipoca do almoco e erguia o pedaco inteiro de uma vez e o fregues repetia a dose" % GarfoDoPonto.PRECO_GARFO
	botao_garfo.disabled = GarfoDoPonto.comprada or Grana.grana < GarfoDoPonto.PRECO_GARFO
	botao_garfo.pressed.connect(func() -> void:
		GarfoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_garfo)
	var botao_abacaxi := Button.new()
	botao_abacaxi.text = "ABACAXI DO QUINTAL (R$ %d) — cada visita rende +R$11 a coroa do abacaxi do quintal plantada na cova rasa virava fruta coroada no ano seguinte e o abacaxi doce trocado por gelo na casa de frios" % AbacaxiDoQuintal.PRECO_ABACAXI
	botao_abacaxi.disabled = AbacaxiDoQuintal.comprada or Grana.grana < AbacaxiDoQuintal.PRECO_ABACAXI
	botao_abacaxi.pressed.connect(func() -> void:
		AbacaxiDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_abacaxi)
	var botao_enceradeira := Button.new()
	botao_enceradeira.text = "ENCERADEIRA DA SEDE (R$ %d) — cada visita rende +R$11 a enceradeira da sede passava cera no piso da copa todo fim de tarde e o brilho no chao deixava a coroa satisfeita" % EnceradeiraDaSede.PRECO_ENCERADEIRA
	botao_enceradeira.disabled = EnceradeiraDaSede.comprada or Grana.grana < EnceradeiraDaSede.PRECO_ENCERADEIRA
	botao_enceradeira.pressed.connect(func() -> void:
		EnceradeiraDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_enceradeira)
	var botao_clampinho := Button.new()
	botao_clampinho.text = "CLAMPINHO DO BOLETIM (R$ %d) — cada visita rende +R$11 o clampinho de lata prendia as folhas soltas do boletim da banca e nenhum pedido se perdia mais no vento" % ClampinhoDoBoletim.PRECO_CLAMPINHO
	botao_clampinho.disabled = ClampinhoDoBoletim.comprada or Grana.grana < ClampinhoDoBoletim.PRECO_CLAMPINHO
	botao_clampinho.pressed.connect(func() -> void:
		ClampinhoDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_clampinho)
	var botao_funilinho := Button.new()
	botao_funilinho.text = "FUNILINHO DA ADEGA (R$ %d) — cada visita rende +R$11 o funilinho de lata da adega enchia a garrafa pequena gota a gota sem desperdicio e a sobra virava dose de prova" % FunilinhoDaAdega.PRECO_FUNILINHO
	botao_funilinho.disabled = FunilinhoDaAdega.comprada or Grana.grana < FunilinhoDaAdega.PRECO_FUNILINHO
	botao_funilinho.pressed.connect(func() -> void:
		FunilinhoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_funilinho)
	var botao_beiral := Button.new()
	botao_beiral.text = "BEIRAL DA PLACA (R$ %d) — cada visita rende +R$11 o beiral de zinco esticado sobre a placa da banca desviava a enxurrada do telhado e o nome ficava enxuto na tempestade" % BeiralDaPlaca.PRECO_BEIRAL
	botao_beiral.disabled = BeiralDaPlaca.comprada or Grana.grana < BeiralDaPlaca.PRECO_BEIRAL
	botao_beiral.pressed.connect(func() -> void:
		BeiralDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_beiral)
	var botao_gotejador := Button.new()
	botao_gotejador.text = "GOTEJADOR DO OLEO (R$ %d) — cada visita rende +R$11 o gotejador de vidro na bica do oleo contava a dose gota a gota e nenhum fregues reclamava de falta ou excesso" % GotejadorDoOleo.PRECO_GOTEJADOR
	botao_gotejador.disabled = GotejadorDoOleo.comprada or Grana.grana < GotejadorDoOleo.PRECO_GOTEJADOR
	botao_gotejador.pressed.connect(func() -> void:
		GotejadorDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_gotejador)
	var botao_perito := Button.new()
	botao_perito.text = "PERITO DO SEGURO (R$ %d) — cada visita rende +R$11 o perito do seguro olhava o amassado com lupa e dizia o valor justo na hora e ninguem saia no prejuizo" % PeritoDoSeguro.PRECO_PERITO
	botao_perito.disabled = PeritoDoSeguro.comprada or Grana.grana < PeritoDoSeguro.PRECO_PERITO
	botao_perito.pressed.connect(func() -> void:
		PeritoDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_perito)
	var botao_sete_de_ouros := Button.new()
	botao_sete_de_ouros.text = "SETE DE OUROS DA SORTE (R$ %d) — cada visita rende +R$11 a carta do sete de ouros pregada na parede da banca era o sinal de aposta boa e quem via a carta apostava sem medo" % SeteDeOurosDaSorte.PRECO_SETE_DE_OUROS
	botao_sete_de_ouros.disabled = SeteDeOurosDaSorte.comprada or Grana.grana < SeteDeOurosDaSorte.PRECO_SETE_DE_OUROS
	botao_sete_de_ouros.pressed.connect(func() -> void:
		SeteDeOurosDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_sete_de_ouros)
	var botao_porta_cigarros := Button.new()
	botao_porta_cigarros.text = "PORTA CIGARROS DO VIP (R$ %d) — cada visita rende +R$11 a caixa porta cigarros de metal gravado sobre a mesa do vip oferecia o cigarro da casa ao fregues de respeito e o convite vinha antes do cafe" % PortaCigarrosDoVip.PRECO_PORTA_CIGARROS
	botao_porta_cigarros.disabled = PortaCigarrosDoVip.comprada or Grana.grana < PortaCigarrosDoVip.PRECO_PORTA_CIGARROS
	botao_porta_cigarros.pressed.connect(func() -> void:
		PortaCigarrosDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_cigarros)
	var botao_zabumba := Button.new()
	botao_zabumba.text = "ZABUMBA DO EVENTOS (R$ %d) — cada visita rende +R$11 a zabumba do eventos marcava o passo da quadrilha no terreiro e o couro pesado chamava o par que tava longe e a danca nao parava mais" % ZabumbaDoEventos.PRECO_ZABUMBA
	botao_zabumba.disabled = ZabumbaDoEventos.comprada or Grana.grana < ZabumbaDoEventos.PRECO_ZABUMBA
	botao_zabumba.pressed.connect(func() -> void:
		ZabumbaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_zabumba)
	var botao_gaiolinha := Button.new()
	botao_gaiolinha.text = "GAIOLINHA DA RIFA (R$ %d) — cada visita rende +R$11 a gaiolinha de arame da rifa levava o passarinho do premio preto na esquina e o bilhete era quem soltava a porta e a roda juntava pra ver" % GaiolinhaDaRifa.PRECO_GAIOLINHA
	botao_gaiolinha.disabled = GaiolinhaDaRifa.comprada or Grana.grana < GaiolinhaDaRifa.PRECO_GAIOLINHA
	botao_gaiolinha.pressed.connect(func() -> void:
		GaiolinhaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_gaiolinha)
	var botao_cetro := Button.new()
	botao_cetro.text = "CETRO DO CHEFAO (R$ %d) — cada visita rende +R$11 o cetro de pau ferro do chefao batia duas vezes no chao da sala e a conversa parava no meio da frase e a ordem saia sem duvida nenhuma" % CetroDoChefao.PRECO_CETRO
	botao_cetro.disabled = CetroDoChefao.comprada or Grana.grana < CetroDoChefao.PRECO_CETRO
	botao_cetro.pressed.connect(func() -> void:
		CetroDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_cetro)
	var botao_saleiro := Button.new()
	botao_saleiro.text = "SALEIRO DO PONTO (R$ %d) — cada visita rende +R$11 o saleiro de vidro do ponto rodava na mesa de mao em mao e o tempero certo era conversa puxa e o prato ficava do jeito da casa" % SaleiroDoPonto.PRECO_SALEIRO
	botao_saleiro.disabled = SaleiroDoPonto.comprada or Grana.grana < SaleiroDoPonto.PRECO_SALEIRO
	botao_saleiro.pressed.connect(func() -> void:
		SaleiroDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_saleiro)
	var botao_maracujazeiro := Button.new()
	botao_maracujazeiro.text = "MARACUJAZEIRO DO QUINTAL (R$ %d) — cada visita rende +R$11 o maracujazeiro do quintal trepava na cerca de arame e o fruto caia maduro no mato e a polpa batida com gelo vendia no copo da janela" % MaracujazeiroDoQuintal.PRECO_MARACUJAZEIRO
	botao_maracujazeiro.disabled = MaracujazeiroDoQuintal.comprada or Grana.grana < MaracujazeiroDoQuintal.PRECO_MARACUJAZEIRO
	botao_maracujazeiro.pressed.connect(func() -> void:
		MaracujazeiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_maracujazeiro)
	var botao_cumeeira := Button.new()
	botao_cumeeira.text = "CUMEEIRA DA PLACA (R$ %d) — cada visita rende +R$11 a cumeeira de meia cana fechava o alto da placa da banca e a agua escorria pros dois lados sem rezar e o nome seco durava geracao" % CumeeiraDaPlaca.PRECO_CUMEEIRA
	botao_cumeeira.disabled = CumeeiraDaPlaca.comprada or Grana.grana < CumeeiraDaPlaca.PRECO_CUMEEIRA
	botao_cumeeira.pressed.connect(func() -> void:
		CumeeiraDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_cumeeira)
	var botao_medidor := Button.new()
	botao_medidor.text = "MEDIDOR DO OLEO (R$ %d) — cada visita rende +R$11 o medidor de latao riscado no balde do oleo media o litro certinho sem balanca e a conta fechava de olho" % MedidorDoOleo.PRECO_MEDIDOR
	botao_medidor.disabled = MedidorDoOleo.comprada or Grana.grana < MedidorDoOleo.PRECO_MEDIDOR
	botao_medidor.pressed.connect(func() -> void:
		MedidorDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_medidor)
	var botao_atendente := Button.new()
	botao_atendente.text = "ATENDENTE DO SEGURO (R$ %d) — cada visita rende +R$11 a atendente da guarita do seguro anotava o pedido no caderno sem enrolar e o papel saia assinado na hora e o fregues voltava contente" % AtendenteDoSeguro.PRECO_ATENDENTE
	botao_atendente.disabled = AtendenteDoSeguro.comprada or Grana.grana < AtendenteDoSeguro.PRECO_ATENDENTE
	botao_atendente.pressed.connect(func() -> void:
		AtendenteDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_atendente)
	var botao_dama_de_ouros := Button.new()
	botao_dama_de_ouros.text = "DAMA DE OUROS DA SORTE (R$ %d) — cada visita rende +R$11 a carta da dama de ouros virada sobre a mesa da banca dizia que a mao da casa tava boa e quem sentava do lado dela apostava dobrado" % DamaDeOurosDaSorte.PRECO_DAMA_DE_OUROS
	botao_dama_de_ouros.disabled = DamaDeOurosDaSorte.comprada or Grana.grana < DamaDeOurosDaSorte.PRECO_DAMA_DE_OUROS
	botao_dama_de_ouros.pressed.connect(func() -> void:
		DamaDeOurosDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_dama_de_ouros)
	var botao_cinzeiro_de_prata := Button.new()
	botao_cinzeiro_de_prata.text = "CINZEIRO DE PRATA DO VIP (R$ %d) — cada visita rende +R$11 o cinzeiro de prata do vip brilhava no canto da mesa e a cinza batida no aro anunciava que a conversa tava longa e o negocio tava grande" % CinzeiroDePrataDoVip.PRECO_CINZEIRO_DE_PRATA
	botao_cinzeiro_de_prata.disabled = CinzeiroDePrataDoVip.comprada or Grana.grana < CinzeiroDePrataDoVip.PRECO_CINZEIRO_DE_PRATA
	botao_cinzeiro_de_prata.pressed.connect(func() -> void:
		CinzeiroDePrataDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_cinzeiro_de_prata)
	var botao_pandeireta := Button.new()
	botao_pandeireta.text = "PANDEIRETA DO EVENTOS (R$ %d) — cada visita rende +R$11 a pandeireta do eventos batia no compasso da roda e as platinelas tilintavam junto do couro e a danca puxava o par pro centro do terreiro" % PandeiretaDoEventos.PRECO_PANDEIRETA
	botao_pandeireta.disabled = PandeiretaDoEventos.comprada or Grana.grana < PandeiretaDoEventos.PRECO_PANDEIRETA
	botao_pandeireta.pressed.connect(func() -> void:
		PandeiretaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_pandeireta)
	var botao_peruinha := Button.new()
	botao_peruinha.text = "PERUINHA DA RIFA (R$ %d) — cada visita rende +R$11 a peruinha de pena colorida presa na aba do chapeu do rifeiro tremia quando passava fregues bom e quem via a pena aberta comprava sem perguntar" % PeruinhaDaRifa.PRECO_PERUINHA
	botao_peruinha.disabled = PeruinhaDaRifa.comprada or Grana.grana < PeruinhaDaRifa.PRECO_PERUINHA
	botao_peruinha.pressed.connect(func() -> void:
		PeruinhaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_peruinha)
	var botao_trono_de_pau := Button.new()
	botao_trono_de_pau.text = "TRONO DE PAU DO CHEFAO (R$ %d) — cada visita rende +R$11 o trono de pau ferro talhado na sala do chefao era cadeira de braco alto e quem sentava nele falava baixo e ninguem contestava palavra" % TronoDePauDoChefao.PRECO_TRONO_DE_PAU
	botao_trono_de_pau.disabled = TronoDePauDoChefao.comprada or Grana.grana < TronoDePauDoChefao.PRECO_TRONO_DE_PAU
	botao_trono_de_pau.pressed.connect(func() -> void:
		TronoDePauDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_trono_de_pau)
	var botao_garrofa := Button.new()
	botao_garrofa.text = "GARROFA DO PONTO (R$ %d) — cada visita rende +R$11 a garrofa de azeite do ponto pingava o fio dourado sobre o feijao do prato e o toque final fazia o fregues fechar os olhos" % GarrofaDoPonto.PRECO_GARROFA
	botao_garrofa.disabled = GarrofaDoPonto.comprada or Grana.grana < GarrofaDoPonto.PRECO_GARROFA
	botao_garrofa.pressed.connect(func() -> void:
		GarrofaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_garrofa)
	var botao_jaboticabeira := Button.new()
	botao_jaboticabeira.text = "JABOTICABEIRA DO QUINTAL (R$ %d) — cada visita rende +R$11 a jaboticabeira do quintal carregava o fruto preto grudado no tronco e a molecada subia na escada de mao pra colher e o balde vendido na porta" % JaboticabeiraDoQuintal.PRECO_JABOTICABEIRA
	botao_jaboticabeira.disabled = JaboticabeiraDoQuintal.comprada or Grana.grana < JaboticabeiraDoQuintal.PRECO_JABOTICABEIRA
	botao_jaboticabeira.pressed.connect(func() -> void:
		JaboticabeiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_jaboticabeira)
	var botao_sarrafao := Button.new()
	botao_sarrafao.text = "SARRAFAO DA PLACA (R$ %d) — cada visita rende +R$11 o sarrafao de madeira corrido atras da placa da banca firmava o quadro inteiro na alvenaria e o vento de agosto balancava e nada caia" % SarrafaoDaPlaca.PRECO_SARRAFAO
	botao_sarrafao.disabled = SarrafaoDaPlaca.comprada or Grana.grana < SarrafaoDaPlaca.PRECO_SARRAFAO
	botao_sarrafao.pressed.connect(func() -> void:
		SarrafaoDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_sarrafao)
	var botao_borbulhador := Button.new()
	botao_borbulhador.text = "BORBULHADOR DO OLEO (R$ %d) — cada visita rende +R$11 o borbulhador de pedra porosa no fundo do tanque do oleo lavava a borra em fio de ar e o produto saia limpo de primeira" % BorbulhadorDoOleo.PRECO_BORBULHADOR
	botao_borbulhador.disabled = BorbulhadorDoOleo.comprada or Grana.grana < BorbulhadorDoOleo.PRECO_BORBULHADOR
	botao_borbulhador.pressed.connect(func() -> void:
		BorbulhadorDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_borbulhador)
	var botao_bilhetinho_de_prata := Button.new()
	botao_bilhetinho_de_prata.text = "BILHETINHO DE PRATA DO SEGURO (R$ %d) — cada visita rende +R$11 o bilhetinho de prata da apolice saia carimbado na hora e o fregues guardava no bolso do camisa" % BilhetinhoDePrataDoSeguro.PRECO_BILHETINHO_DE_PRATA
	botao_bilhetinho_de_prata.disabled = BilhetinhoDePrataDoSeguro.comprada or Grana.grana < BilhetinhoDePrataDoSeguro.PRECO_BILHETINHO_DE_PRATA
	botao_bilhetinho_de_prata.pressed.connect(func() -> void:
		BilhetinhoDePrataDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_bilhetinho_de_prata)
	var botao_cuia_de_sorte := Button.new()
	botao_cuia_de_sorte.text = "CUIA DE SORTE (R$ %d) — cada visita rende +R$11 a cuia de couro tremeuda da banca guardava os dados e quem bebia na cuia do dono apostava com fe" % CuiaDeSorte.PRECO_CUIA_DE_SORTE
	botao_cuia_de_sorte.disabled = CuiaDeSorte.comprada or Grana.grana < CuiaDeSorte.PRECO_CUIA_DE_SORTE
	botao_cuia_de_sorte.pressed.connect(func() -> void:
		CuiaDeSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_cuia_de_sorte)
	var botao_ferro_de_sala := Button.new()
	botao_ferro_de_sala.text = "FERRO DE SALA DO VIP (R$ %d) — cada visita rende +R$11 o ferro de sala em brasa passava no tecido da calca e a marca reta dizia que o fregues tava pronto pra reuniao grande" % FerroDeSalaDoVip.PRECO_FERRO_DE_SALA
	botao_ferro_de_sala.disabled = FerroDeSalaDoVip.comprada or Grana.grana < FerroDeSalaDoVip.PRECO_FERRO_DE_SALA
	botao_ferro_de_sala.pressed.connect(func() -> void:
		FerroDeSalaDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_ferro_de_sala)
	var botao_berimbauzinho := Button.new()
	botao_berimbauzinho.text = "BERIMBAUZINHO DO EVENTOS (R$ %d) — cada visita rende +R$11 o berimbauzinho puxava o toque no fio de arame e a cabaca batida na moeda chamava a roda pro terreiro" % BerimbauzinhoDoEventos.PRECO_BERIMBAUZINHO
	botao_berimbauzinho.disabled = BerimbauzinhoDoEventos.comprada or Grana.grana < BerimbauzinhoDoEventos.PRECO_BERIMBAUZINHO
	botao_berimbauzinho.pressed.connect(func() -> void:
		BerimbauzinhoDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_berimbauzinho)
	var botao_balao_multicolorido := Button.new()
	botao_balao_multicolorido.text = "BALAO MULTICOLORIDO DA RIFA (R$ %d) — cada visita rende +R$11 o balao multicolorido solto no terreiro subia rajado e a meninada corria atras e quem olhava pra cima comprava bilhete" % BalaoMulticoloridoDaRifa.PRECO_BALAO_MULTICOLORIDO
	botao_balao_multicolorido.disabled = BalaoMulticoloridoDaRifa.comprada or Grana.grana < BalaoMulticoloridoDaRifa.PRECO_BALAO_MULTICOLORIDO
	botao_balao_multicolorido.pressed.connect(func() -> void:
		BalaoMulticoloridoDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_balao_multicolorido)
	var botao_trezinho := Button.new()
	botao_trezinho.text = "TREZINHO DO CHEFAO (R$ %d) — cada visita rende +R$11 o trezinho virado na mesa valia ponto de respeito e quem tirava o tres na primeira carta falava primeiro" % TrezinhoDoChefao.PRECO_TREZINHO
	botao_trezinho.disabled = TrezinhoDoChefao.comprada or Grana.grana < TrezinhoDoChefao.PRECO_TREZINHO
	botao_trezinho.pressed.connect(func() -> void:
		TrezinhoDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_trezinho)
	var botao_solar := Button.new()
	botao_solar.text = "SOLAR DO PONTO (R$ %d) — cada visita rende +R$11 o solar pendurado na entrada batia no vento da tarde e o rangido do varao anunciava casa aberta" % SolarDoPonto.PRECO_SOLAR
	botao_solar.disabled = SolarDoPonto.comprada or Grana.grana < SolarDoPonto.PRECO_SOLAR
	botao_solar.pressed.connect(func() -> void:
		SolarDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_solar)
	var botao_pinheira := Button.new()
	botao_pinheira.text = "PINHEIRA DO QUINTAL (R$ %d) — cada visita rende +R$11 a pinheira abria a flor branca e o fruto doce caia na lona estendida e a cuia vendida na porta" % PinheiraDoQuintal.PRECO_PINHEIRA
	botao_pinheira.disabled = PinheiraDoQuintal.comprada or Grana.grana < PinheiraDoQuintal.PRECO_PINHEIRA
	botao_pinheira.pressed.connect(func() -> void:
		PinheiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pinheira)
	var botao_goiabinheira := Button.new()
	botao_goiabinheira.text = "GOIABINHEIRA DA SEDE (R$ %d) — cada visita rende +R$11 a goiabinheira dava a fruta de vez pro caldo da cozinha e a goiabada fria na pedra acompanhava o queijo da visita" % GoiabinheiraDaSede.PRECO_GOIABINHEIRA
	botao_goiabinheira.disabled = GoiabinheiraDaSede.comprada or Grana.grana < GoiabinheiraDaSede.PRECO_GOIABINHEIRA
	botao_goiabinheira.pressed.connect(func() -> void:
		GoiabinheiraDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_goiabinheira)
	var botao_coluna_de_lata := Button.new()
	botao_coluna_de_lata.text = "COLUNA DE LATA DO BOLETIM (R$ %d) — cada visita rende +R$11 a coluna de lata empilhava os avisos do mes no balcao e quem chegava lia a fila de cima pra baixo sem perguntar" % ColunaDeLataDoBoletim.PRECO_COLUNA_DE_LATA
	botao_coluna_de_lata.disabled = ColunaDeLataDoBoletim.comprada or Grana.grana < ColunaDeLataDoBoletim.PRECO_COLUNA_DE_LATA
	botao_coluna_de_lata.pressed.connect(func() -> void:
		ColunaDeLataDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_coluna_de_lata)
	var botao_pinguela_dupla := Button.new()
	botao_pinguela_dupla.text = "PINGUELA DUPLA DA ADEGA (R$ %d) — cada visita rende +R$11 a pinguela dupla servia a cana por dois bicos ao mesmo tempo e a fila do balcao andava em dobro no rush" % PinguelaDuplaDaAdega.PRECO_PINGUELA_DUPLA
	botao_pinguela_dupla.disabled = PinguelaDuplaDaAdega.comprada or Grana.grana < PinguelaDuplaDaAdega.PRECO_PINGUELA_DUPLA
	botao_pinguela_dupla.pressed.connect(func() -> void:
		PinguelaDuplaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_pinguela_dupla)
	var botao_maracazinho := Button.new()
	botao_maracazinho.text = "MARACAZINHO DA PLACA (R$ %d) — cada visita rende +R$11 o maracazinho trepado no arame abria a flor do mato e a fruta amarela pendurada na frente chamava olhar de rua" % MaracazinhoDaPlaca.PRECO_MARACAZINHO
	botao_maracazinho.disabled = MaracazinhoDaPlaca.comprada or Grana.grana < MaracazinhoDaPlaca.PRECO_MARACAZINHO
	botao_maracazinho.pressed.connect(func() -> void:
		MaracazinhoDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_maracazinho)
	var botao_viscosimetro := Button.new()
	botao_viscosimetro.text = "VISCOSIMETRO DO OLEO (R$ %d) — cada visita rende +R$11 o viscosimetro de vidro media a queda da bolinha no tubo e a visura certeira garantia lote aprovado na porta" % ViscosimetroDoOleo.PRECO_VISCOSIMETRO
	botao_viscosimetro.disabled = ViscosimetroDoOleo.comprada or Grana.grana < ViscosimetroDoOleo.PRECO_VISCOSIMETRO
	botao_viscosimetro.pressed.connect(func() -> void:
		ViscosimetroDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_viscosimetro)
	var botao_pescoco_de_cisne := Button.new()
	botao_pescoco_de_cisne.text = "PESCOCO DE CISNE DO SEGURO (R$ %d) — cada visita rende +R$11 o pescoco de cisne da lampada da guarita apontava a luz pro formulario e a letra do pedido saia reta no risco" % PescocoDeCisneDoSeguro.PRECO_PESCOCO_DE_CISNE
	botao_pescoco_de_cisne.disabled = PescocoDeCisneDoSeguro.comprada or Grana.grana < PescocoDeCisneDoSeguro.PRECO_PESCOCO_DE_CISNE
	botao_pescoco_de_cisne.pressed.connect(func() -> void:
		PescocoDeCisneDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_pescoco_de_cisne)
	var botao_batedor := Button.new()
	botao_batedor.text = "BATEDOR DA SORTE (R$ %d) — cada visita rende +R$11 o batedor de coco ralava a massa na cuia de madeira e o doce enformado esfriava na janela e quem provava voltava apostar" % BatedorDaSorte.PRECO_BATEDOR
	botao_batedor.disabled = BatedorDaSorte.comprada or Grana.grana < BatedorDaSorte.PRECO_BATEDOR
	botao_batedor.pressed.connect(func() -> void:
		BatedorDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_batedor)
	var botao_ictericia := Button.new()
	botao_ictericia.text = "ICTERICIA DO VIP (R$ %d) — cada visita rende +R$11 a ictericia do papagaio da sala era o ouro velho no olho e o bicho imitando a voz do dono avisava chegada de fregues fino" % IctericiaDoVip.PRECO_ICTERICIA
	botao_ictericia.disabled = IctericiaDoVip.comprada or Grana.grana < IctericiaDoVip.PRECO_ICTERICIA
	botao_ictericia.pressed.connect(func() -> void:
		IctericiaDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_ictericia)
	var botao_funa := Button.new()
	botao_funa.text = "FUNA DO EVENTOS (R$ %d) — cada visita rende +R$11 o funa puxava a danca de roda com o passo valsado no salao e o par rodando na ponta do pe arrastava a vizinhanca" % FunaDoEventos.PRECO_FUNA
	botao_funa.disabled = FunaDoEventos.comprada or Grana.grana < FunaDoEventos.PRECO_FUNA
	botao_funa.pressed.connect(func() -> void:
		FunaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_funa)
	var botao_peneirinha_de_lata := Button.new()
	botao_peneirinha_de_lata.text = "PENEIRINHA DE LATA DA RIFA (R$ %d) — cada visita rende +R$11 a peneirinha de lata tirava o numero premiado da peneira com a mao fechada e o sortudo levantava o braco" % PeneirinhaDeLataDaRifa.PRECO_PENEIRINHA_DE_LATA
	botao_peneirinha_de_lata.disabled = PeneirinhaDeLataDaRifa.comprada or Grana.grana < PeneirinhaDeLataDaRifa.PRECO_PENEIRINHA_DE_LATA
	botao_peneirinha_de_lata.pressed.connect(func() -> void:
		PeneirinhaDeLataDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_peneirinha_de_lata)
	var botao_palheiro_de_prata := Button.new()
	botao_palheiro_de_prata.text = "PALHEIRO DE PRATA DO CHEFAO (R$ %d) — cada visita rende +R$11 o palheiro de prata ajeitava o recorte da gravata no espelho da sala e o no apertado na altura certa dizia quem mandava" % PalheiroDePrataDoChefao.PRECO_PALHEIRO_DE_PRATA
	botao_palheiro_de_prata.disabled = PalheiroDePrataDoChefao.comprada or Grana.grana < PalheiroDePrataDoChefao.PRECO_PALHEIRO_DE_PRATA
	botao_palheiro_de_prata.pressed.connect(func() -> void:
		PalheiroDePrataDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_palheiro_de_prata)
	var botao_isqueiro_de_ouro := Button.new()
	botao_isqueiro_de_ouro.text = "ISQUEIRO DE OURO DO PONTO (R$ %d) — cada visita rende +R$11 o isqueiro de ouro acendia o palito na beira do prato e o frego fino puxava o cheiro do cafe coado" % IsqueiroDeOuroDoPonto.PRECO_ISQUEIRO_DE_OURO
	botao_isqueiro_de_ouro.disabled = IsqueiroDeOuroDoPonto.comprada or Grana.grana < IsqueiroDeOuroDoPonto.PRECO_ISQUEIRO_DE_OURO
	botao_isqueiro_de_ouro.pressed.connect(func() -> void:
		IsqueiroDeOuroDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_isqueiro_de_ouro)
	var botao_cajuzeiro := Button.new()
	botao_cajuzeiro.text = "CAJUZEIRO DO QUINTAL (R$ %d) — cada visita rende +R$11 o cajuzeiro dava o caju maduro de gamela cheia e o suco peneirado na hora vendia gelado na porta" % CajuzeiroDoQuintal.PRECO_CAJUZEIRO
	botao_cajuzeiro.disabled = CajuzeiroDoQuintal.comprada or Grana.grana < CajuzeiroDoQuintal.PRECO_CAJUZEIRO
	botao_cajuzeiro.pressed.connect(func() -> void:
		CajuzeiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cajuzeiro)
	var botao_varandao := Button.new()
	botao_varandao.text = "VARANDAO DA SEDE (R$ %d) — cada visita rende +R$11 o varandao da sede ganhava a cadeira de palhinha nova na frente e quem sentava vendo a rua contava caso e puxava visita" % VarandaoDaSede.PRECO_VARANDAO
	botao_varandao.disabled = VarandaoDaSede.comprada or Grana.grana < VarandaoDaSede.PRECO_VARANDAO
	botao_varandao.pressed.connect(func() -> void:
		VarandaoDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_varandao)
	var botao_tachao := Button.new()
	botao_tachao.text = "TACHAO DO BOLETIM (R$ %d) — cada visita rende +R$11 o tachao de doce borbulhava no fogao da banca e o cheiro de goiabada queimada anunciava freguesia de longe" % TachaoDoBoletim.PRECO_TACHAO
	botao_tachao.disabled = TachaoDoBoletim.comprada or Grana.grana < TachaoDoBoletim.PRECO_TACHAO
	botao_tachao.pressed.connect(func() -> void:
		TachaoDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_tachao)
	var botao_cunhinha := Button.new()
	botao_cunhinha.text = "CUNHINHA DA ADEGA (R$ %d) — cada visita rende +R$11 a cunhinha de ferro travava a moenda da cana no engenho e o caldo escorrendo sem falha enchia a cuba ate a marca" % CunhinhaDaAdega.PRECO_CUNHINHA
	botao_cunhinha.disabled = CunhinhaDaAdega.comprada or Grana.grana < CunhinhaDaAdega.PRECO_CUNHINHA
	botao_cunhinha.pressed.connect(func() -> void:
		CunhinhaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_cunhinha)
	var botao_escadinha := Button.new()
	botao_escadinha.text = "ESCADINHA DA PLACA (R$ %d) — cada visita rende +R$11 a escadinha de tres degraus dava o pulo na altura da letra e o pincel alcancava o topo sem tonta" % EscadinhaDaPlaca.PRECO_ESCADINHA
	botao_escadinha.disabled = EscadinhaDaPlaca.comprada or Grana.grana < EscadinhaDaPlaca.PRECO_ESCADINHA
	botao_escadinha.pressed.connect(func() -> void:
		EscadinhaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_escadinha)
	var botao_colher_de_pau := Button.new()
	botao_colher_de_pau.text = "COLHER DE PAU DO OLEO (R$ %d) — cada visita rende +R$11 a colher de pau mexia a panela da borra no fogo brando e a escuma amarela na borda dizia ponto de engarrafar" % ColherDePauDoOleo.PRECO_COLHER_DE_PAU
	botao_colher_de_pau.disabled = ColherDePauDoOleo.comprada or Grana.grana < ColherDePauDoOleo.PRECO_COLHER_DE_PAU
	botao_colher_de_pau.pressed.connect(func() -> void:
		ColherDePauDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_colher_de_pau)
	var botao_selinho := Button.new()
	botao_selinho.text = "SELINHO DO SEGURO (R$ %d) — cada visita rende +R$11 o selinho de cera da guarita fechava a apolice dobrada no lacre vermelho e quem recebia guardava no bolso do peito" % SelinhoDoSeguro.PRECO_SELINHO
	botao_selinho.disabled = SelinhoDoSeguro.comprada or Grana.grana < SelinhoDoSeguro.PRECO_SELINHO
	botao_selinho.pressed.connect(func() -> void:
		SelinhoDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_selinho)
	var botao_palito_de_frente := Button.new()
	botao_palito_de_frente.text = "PALITO DE FRENTE DA SORTE (R$ %d) — cada visita rende +R$11 o palito de frente no canto da boca do adivinho mostrava confianca e a rodada de bebida na casa dele nunca vazava" % PalitoDeFrenteDaSorte.PRECO_PALITO_DE_FRENTE
	botao_palito_de_frente.disabled = PalitoDeFrenteDaSorte.comprada or Grana.grana < PalitoDeFrenteDaSorte.PRECO_PALITO_DE_FRENTE
	botao_palito_de_frente.pressed.connect(func() -> void:
		PalitoDeFrenteDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_palito_de_frente)
	var botao_cacetinho := Button.new()
	botao_cacetinho.text = "CACETINHO DO VIP (R$ %d) — cada visita rende +R$11 o cacetinho quente chegava na sala do vip embrulhado em papel pardo e o cheiro de miga puxava a conversa comprida" % CacetinhoDoVip.PRECO_CACETINHO
	botao_cacetinho.disabled = CacetinhoDoVip.comprada or Grana.grana < CacetinhoDoVip.PRECO_CACETINHO
	botao_cacetinho.pressed.connect(func() -> void:
		CacetinhoDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_cacetinho)
	var botao_chinelinho := Button.new()
	botao_chinelinho.text = "CHINELINHO DO EVENTOS (R$ %d) — cada visita rende +R$11 o chinelinho de couro do aniversariante batia no assoalho no passo do samba e o sapateado arrancava risada da roda" % ChinelinhoDoEventos.PRECO_CHINELINHO
	botao_chinelinho.disabled = ChinelinhoDoEventos.comprada or Grana.grana < ChinelinhoDoEventos.PRECO_CHINELINHO
	botao_chinelinho.pressed.connect(func() -> void:
		ChinelinhoDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_chinelinho)
	var botao_galinho := Button.new()
	botao_galinho.text = "GALINHO DA RIFA (R$ %d) — cada visita rende +R$11 o galinho de lata bicava o bilhete premiado na peneira e a molecada gritava bico nele e a risada puxava comprador" % GalinhoDaRifa.PRECO_GALINHO
	botao_galinho.disabled = GalinhoDaRifa.comprada or Grana.grana < GalinhoDaRifa.PRECO_GALINHO
	botao_galinho.pressed.connect(func() -> void:
		GalinhoDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_galinho)
	var botao_cinzeiro_de_lata := Button.new()
	botao_cinzeiro_de_lata.text = "CINZEIRO DE LATA DO CHEFAO (R$ %d) — cada visita rende +R$11 o cinzeiro de lata na porta da sala recebia o cigarro apagado do visitante e quem deixava a bituca ali entrava sem pedir licenca" % CinzeiroDeLataDoChefao.PRECO_CINZEIRO_DE_LATA
	botao_cinzeiro_de_lata.disabled = CinzeiroDeLataDoChefao.comprada or Grana.grana < CinzeiroDeLataDoChefao.PRECO_CINZEIRO_DE_LATA
	botao_cinzeiro_de_lata.pressed.connect(func() -> void:
		CinzeiroDeLataDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_cinzeiro_de_lata)
	var botao_salete := Button.new()
	botao_salete.text = "SALETE DO PONTO (R$ %d) — cada visita rende +R$11 a salete dava a faca afiada pro churrasqueiro fatiar a costela na tabua e o retalho fino no prato chamava fila na calçada" % SaleteDoPonto.PRECO_SALETE
	botao_salete.disabled = SaleteDoPonto.comprada or Grana.grana < SaleteDoPonto.PRECO_SALETE
	botao_salete.pressed.connect(func() -> void:
		SaleteDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_salete)
	var botao_figueira := Button.new()
	botao_figueira.text = "FIGUEIRA DO QUINTAL (R$ %d) — cada visita rende +R$11 a figueira abria a copa de sombra no canto do muro e o figo maduro ia pro doce da panela e a latinha vendida na banca" % FigueiraDoQuintal.PRECO_FIGUEIRA
	botao_figueira.disabled = FigueiraDoQuintal.comprada or Grana.grana < FigueiraDoQuintal.PRECO_FIGUEIRA
	botao_figueira.pressed.connect(func() -> void:
		FigueiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_figueira)
	var botao_escumadeira := Button.new()
	botao_escumadeira.text = "ESCUMADEIRA DA SEDE (R$ %d) — cada visita rende +R$11 a escumadeira encostada no tanque da copa tirava a nata do cafe coado na hora e a visita que provava o cafe limpo elogiava e ficava mais tempo gastando" % EscumadeiraDaSede.PRECO_ESCUMADEIRA
	botao_escumadeira.disabled = EscumadeiraDaSede.comprada or Grana.grana < EscumadeiraDaSede.PRECO_ESCUMADEIRA
	botao_escumadeira.pressed.connect(func() -> void:
		EscumadeiraDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_escumadeira)
	var botao_jiquinho := Button.new()
	botao_jiquinho.text = "JIQUINHO DA PLACA (R$ %d) — cada visita rende +R$11 o jiquinho corria na frente da placa da banca deixava rastro de po na tinta fresca e quem parava pra ver o bicho correr puxava visita e comprava" % JiquinhoDaPlaca.PRECO_JIQUINHO
	botao_jiquinho.disabled = JiquinhoDaPlaca.comprada or Grana.grana < JiquinhoDaPlaca.PRECO_JIQUINHO
	botao_jiquinho.pressed.connect(func() -> void:
		JiquinhoDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_jiquinho)
	var botao_borboletinha := Button.new()
	botao_borboletinha.text = "BORBOLETINHA DO OLEO (R$ %d) — cada visita rende +R$11 a borboletinha amarela pousava na borda da panela de borra dizia que o ponto tava certo e a visita que via a asa aberta no vapor ficava e comprava" % BorboletinhaDoOleo.PRECO_BORBOLETINHA
	botao_borboletinha.disabled = BorboletinhaDoOleo.comprada or Grana.grana < BorboletinhaDoOleo.PRECO_BORBOLETINHA
	botao_borboletinha.pressed.connect(func() -> void:
		BorboletinhaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_borboletinha)
	var botao_lamparina := Button.new()
	botao_lamparina.text = "LAMPARINA DO SEGURO (R$ %d) — cada visita rende +R$11 a lamparina de querosene no pe da mesa da guarita dava luz que nao tremia e a firma que assinava de noite via a letra clara no papel e ficava" % LamparinaDoSeguro.PRECO_LAMPARINA
	botao_lamparina.disabled = LamparinaDoSeguro.comprada or Grana.grana < LamparinaDoSeguro.PRECO_LAMPARINA
	botao_lamparina.pressed.connect(func() -> void:
		LamparinaDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_lamparina)
	var botao_palminha := Button.new()
	botao_palminha.text = "PALMINHA DA SORTE (R$ %d) — cada visita rende +R$11 a palminha de aca abria a mao no bolso do apostador dizia que o dia tava bom e quem ganhava a primeira ia embora contando caso e voltava" % PalminhaDaSorte.PRECO_PALMINHA
	botao_palminha.disabled = PalminhaDaSorte.comprada or Grana.grana < PalminhaDaSorte.PRECO_PALMINHA
	botao_palminha.pressed.connect(func() -> void:
		PalminhaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_palminha)
	var botao_lencinho := Button.new()
	botao_lencinho.text = "LENCINHO DO VIP (R$ %d) — cada visita rende +R$11 o lencinho de renda dobrado no braco da poltrona enxugava o copo fino antes do brinde e a visita que recebia o copo limpo brindava de novo" % LencinhoDoVip.PRECO_LENCINHO
	botao_lencinho.disabled = LencinhoDoVip.comprada or Grana.grana < LencinhoDoVip.PRECO_LENCINHO
	botao_lencinho.pressed.connect(func() -> void:
		LencinhoDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_lencinho)
	var botao_florzinha := Button.new()
	botao_florzinha.text = "FLORZINHA DO EVENTOS (R$ %d) — cada visita rende +R$11 a florzinha de papel de seda presa na orelha da dama soltava cheiro doce a cada giro da danca e o par que rodava perto pedia uma pra levar" % FlorzinhaDoEventos.PRECO_FLORZINHA
	botao_florzinha.disabled = FlorzinhaDoEventos.comprada or Grana.grana < FlorzinhaDoEventos.PRECO_FLORZINHA
	botao_florzinha.pressed.connect(func() -> void:
		FlorzinhaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_florzinha)
	var botao_cumbucas := Button.new()
	botao_cumbucas.text = "CUMBUCAS DA RIFA (R$ %d) — cada visita rende +R$11 as cumbucas de barro empilhadas na banca sorteadas uma a uma davam o premio pequeno na hora e quem levava a primeira voltava comprar pela pilha" % CumbucasDaRifa.PRECO_CUMBUCAS
	botao_cumbucas.disabled = CumbucasDaRifa.comprada or Grana.grana < CumbucasDaRifa.PRECO_CUMBUCAS
	botao_cumbucas.pressed.connect(func() -> void:
		CumbucasDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_cumbucas)
	var botao_rapadura := Button.new()
	botao_rapadura.text = "RAPADURA DO CHEFAO (R$ %d) — cada visita rende +R$11 a rapadura amarrada no barbante pendurada no gancho da sala era o doce que o visitante levava embora e quem mordia a pedra doce fechava o negocio" % RapaduraDoChefao.PRECO_RAPADURA
	botao_rapadura.disabled = RapaduraDoChefao.comprada or Grana.grana < RapaduraDoChefao.PRECO_RAPADURA
	botao_rapadura.pressed.connect(func() -> void:
		RapaduraDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_rapadura)
	var botao_espetinho := Button.new()
	botao_espetinho.text = "ESPETINHO DO PONTO (R$ %d) — cada visita rende +R$11 o espetinho de carne na brasa da frente do ponto soltava a fumaca que atravessava a rua e quem passava de barriga vazia parava e pedia um com farofa" % EspetinhoDoPonto.PRECO_ESPETINHO
	botao_espetinho.disabled = EspetinhoDoPonto.comprada or Grana.grana < EspetinhoDoPonto.PRECO_ESPETINHO
	botao_espetinho.pressed.connect(func() -> void:
		EspetinhoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_espetinho)
	var botao_pimenta_rosa := Button.new()
	botao_pimenta_rosa.text = "PIMENTA ROSA DO QUINTAL (R$ %d) — cada visita rende +R$11 a pimenta rosa pendurava os cachos rosados junto ao muro e a colheita seca ao sol ia pro vidro vendido na banca" % PimentaRosaDoQuintal.PRECO_PIMENTA_ROSA
	botao_pimenta_rosa.disabled = PimentaRosaDoQuintal.comprada or Grana.grana < PimentaRosaDoQuintal.PRECO_PIMENTA_ROSA
	botao_pimenta_rosa.pressed.connect(func() -> void:
		PimentaRosaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pimenta_rosa)
	var botao_amortecedor := Button.new()
	botao_amortecedor.text = "AMORTECEDOR DA SEDE (R$ %d) — cada visita rende +R$11 o amortecedor velho virou mola do banquinho da copa e segurava o peso do fregues sem ranger e quem sentava confortavel pedia outro cafe" % AmortecedorDaSede.PRECO_AMORTECEDOR
	botao_amortecedor.disabled = AmortecedorDaSede.comprada or Grana.grana < AmortecedorDaSede.PRECO_AMORTECEDOR
	botao_amortecedor.pressed.connect(func() -> void:
		AmortecedorDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_amortecedor)
	var botao_cabide := Button.new()
	botao_cabide.text = "CABIDE DO BOLETIM (R$ %d) — cada visita rende +R$11 o cabide de gancho torto atras da porta guardava o sapato do domingo engraxado e quem chegava de pe sujo trocava de sapato ali e ficava comprando" % CabideDoBoletim.PRECO_CABIDE
	botao_cabide.disabled = CabideDoBoletim.comprada or Grana.grana < CabideDoBoletim.PRECO_CABIDE
	botao_cabide.pressed.connect(func() -> void:
		CabideDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_cabide)
	var botao_palha_de_milho := Button.new()
	botao_palha_de_milho.text = "PALHA DE MILHO DA ADEGA (R$ %d) — cada visita rende +R$11 a palha de milho enrolada no gargalo fazia a tampa vedar sem vazar uma gota e a garrafa chegava inteira na mesa do fregues" % PalhaDeMilhoDaAdega.PRECO_PALHA_DE_MILHO
	botao_palha_de_milho.disabled = PalhaDeMilhoDaAdega.comprada or Grana.grana < PalhaDeMilhoDaAdega.PRECO_PALHA_DE_MILHO
	botao_palha_de_milho.pressed.connect(func() -> void:
		PalhaDeMilhoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_palha_de_milho)
	var botao_varginha := Button.new()
	botao_varginha.text = "VARGINHA DA PLACA (R$ %d) — cada visita rende +R$11 a varginha de lata amarrada na ponta da placa range com o vento e o som anuncia a banca duas quadras antes e quem ouve ja vem sabendo o preco" % VarginhaDaPlaca.PRECO_VARGINHA
	botao_varginha.disabled = VarginhaDaPlaca.comprada or Grana.grana < VarginhaDaPlaca.PRECO_VARGINHA
	botao_varginha.pressed.connect(func() -> void:
		VarginhaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_varginha)
	var botao_seringa := Button.new()
	botao_seringa.text = "SERINGA DO OLEO (R$ %d) — cada visita rende +R$11 a seringa de metal media a dose certa na linha do vidro enchia a garrafinha ate o risco sem transbordar e a medida certinha deixava o fregues satisfeito" % SeringaDoOleo.PRECO_SERINGA
	botao_seringa.disabled = SeringaDoOleo.comprada or Grana.grana < SeringaDoOleo.PRECO_SERINGA
	botao_seringa.pressed.connect(func() -> void:
		SeringaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_seringa)
	var botao_seladora := Button.new()
	botao_seladora.text = "SELADORA DO SEGURO (R$ %d) — cada visita rende +R$11 a seladora de lacre fechava a apolice no envelope com o selo quente e o papel lacrado nao abria antes da data na firma" % SeladoraDoSeguro.PRECO_SELADORA
	botao_seladora.disabled = SeladoraDoSeguro.comprada or Grana.grana < SeladoraDoSeguro.PRECO_SELADORA
	botao_seladora.pressed.connect(func() -> void:
		SeladoraDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_seladora)
	var botao_dezeninha := Button.new()
	botao_dezeninha.text = "DEZENINHA DA SORTE (R$ %d) — cada visita rende +R$11 a dezeninha marcada a lapis no canto do cartao era o bico do apostador e quem acertava a dezena do fim dobrava a aposta e voltava no outro dia" % DezeninhaDaSorte.PRECO_DEZENINHA
	botao_dezeninha.disabled = DezeninhaDaSorte.comprada or Grana.grana < DezeninhaDaSorte.PRECO_DEZENINHA
	botao_dezeninha.pressed.connect(func() -> void:
		DezeninhaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_dezeninha)
	var botao_lustrinha := Button.new()
	botao_lustrinha.text = "LUSTRINHA DO VIP (R$ %d) — cada visita rende +R$11 a lustrinha de flanela na gaveta da mesinha limpava o brilho do porta retrato de prata antes da visita chegar e a moldura espelhando a luz dizia que o dono cuidava" % LustrinhaDoVip.PRECO_LUSTRINHA
	botao_lustrinha.disabled = LustrinhaDoVip.comprada or Grana.grana < LustrinhaDoVip.PRECO_LUSTRINHA
	botao_lustrinha.pressed.connect(func() -> void:
		LustrinhaDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_lustrinha)
	var botao_pratinho := Button.new()
	botao_pratinho.text = "PRATINHO DO EVENTOS (R$ %d) — cada visita rende +R$11 o pratinho de borda dourada empilhado na toalha recebia o biscoito da visita junto a porta e quem mordia o biscoito no prato fino se sentia em festa e ficava pro baile" % PratinhoDoEventos.PRECO_PRATINHO
	botao_pratinho.disabled = PratinhoDoEventos.comprada or Grana.grana < PratinhoDoEventos.PRECO_PRATINHO
	botao_pratinho.pressed.connect(func() -> void:
		PratinhoDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_pratinho)
	var botao_sarilho := Button.new()
	botao_sarilho.text = "SARILHO DA RIFA (R$ %d) — cada visita rende +R$11 o sarilho de corda girava o tambor dos bilhetes com o guizo de lata e o barulho do giro chamava a molecada da rua pra banca" % SarilhoDaRifa.PRECO_SARILHO
	botao_sarilho.disabled = SarilhoDaRifa.comprada or Grana.grana < SarilhoDaRifa.PRECO_SARILHO
	botao_sarilho.pressed.connect(func() -> void:
		SarilhoDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_sarilho)
	var botao_gangorra := Button.new()
	botao_gangorra.text = "GANGORRA DO CHEFAO (R$ %d) — cada visita rende +R$11 a gangorra de tabua no quintal da sala equilibrava o peso da barganha e quem sentava no outro lado do negocio saia de mao aberta" % GangorraDoChefao.PRECO_GANGORRA
	botao_gangorra.disabled = GangorraDoChefao.comprada or Grana.grana < GangorraDoChefao.PRECO_GANGORRA
	botao_gangorra.pressed.connect(func() -> void:
		GangorraDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_gangorra)
	var botao_sambura := Button.new()
	botao_sambura.text = "SAMBURA DO PONTO (R$ %d) — cada visita rende +R$11 a sambura de palha pendurada no gancho da parede guardava o lanche do fregues enquanto ele bebia o cafe na mesa e a marmita esperando puxava outro pedido" % SamburaDoPonto.PRECO_SAMBURA
	botao_sambura.disabled = SamburaDoPonto.comprada or Grana.grana < SamburaDoPonto.PRECO_SAMBURA
	botao_sambura.pressed.connect(func() -> void:
		SamburaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_sambura)
	var botao_ourique := Button.new()
	botao_ourique.text = "OURIQUE DO QUINTAL (R$ %d) — cada visita rende +R$11 o ourique de palha trançada empilhado no canto do muro guardava o algodao colhido da manha e a fardo vendida no peso no fim da tarde rendia prata" % OuriqueDoQuintal.PRECO_OURIQUE
	botao_ourique.disabled = OuriqueDoQuintal.comprada or Grana.grana < OuriqueDoQuintal.PRECO_OURIQUE
	botao_ourique.pressed.connect(func() -> void:
		OuriqueDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_ourique)
	var botao_cumbuquinha := Button.new()
	botao_cumbuquinha.text = "CUMBUQUINHA DA SEDE (R$ %d) — cada visita rende +R$11 a cumbuquinha de barro doçureiro da copa servia o doce de colher na medida certa e quem tomava o doce na cumbuquinha ficava no balcao pedindo mais" % CumbuquinhaDaSede.PRECO_CUMBUQUINHA
	botao_cumbuquinha.disabled = CumbuquinhaDaSede.comprada or Grana.grana < CumbuquinhaDaSede.PRECO_CUMBUQUINHA
	botao_cumbuquinha.pressed.connect(func() -> void:
		CumbuquinhaDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_cumbuquinha)
	var botao_pebete := Button.new()
	botao_pebete.text = "PEBETE DO BOLETIM (R$ %d) — cada visita rende +R$11 o pebete quentinho na chapa soltava o cheiro de pao com linguiça que puxava o fregues da fila do guiche e quem mordia o pebete esperando a vez ficava mais uma hora" % PebeteDoBoletim.PRECO_PEBETE
	botao_pebete.disabled = PebeteDoBoletim.comprada or Grana.grana < PebeteDoBoletim.PRECO_PEBETE
	botao_pebete.pressed.connect(func() -> void:
		PebeteDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_pebete)
	var botao_tulha := Button.new()
	botao_tulha.text = "TULHA DA ADEGA (R$ %d) — cada visita rende +R$11 a tulha de taipa no fundo da adega guardava a cana picada da semana e a moenda que nao parava por falta de cana moia o dia inteiro" % TulhaDaAdega.PRECO_TULHA
	botao_tulha.disabled = TulhaDaAdega.comprada or Grana.grana < TulhaDaAdega.PRECO_TULHA
	botao_tulha.pressed.connect(func() -> void:
		TulhaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_tulha)
	var botao_aguadeiro := Button.new()
	botao_aguadeiro.text = "AGUADEIRO DA PLACA (R$ %d) — cada visita rende +R$11 o aguadeiro de barril na esquina da placa oferecia o copo de agua fresca ao sol e quem parava pra beber olhava a placa e pedia o preco" % AguadeiroDaPlaca.PRECO_AGADEIRO
	botao_aguadeiro.disabled = AguadeiroDaPlaca.comprada or Grana.grana < AguadeiroDaPlaca.PRECO_AGADEIRO
	botao_aguadeiro.pressed.connect(func() -> void:
		AguadeiroDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_aguadeiro)
	var botao_vidro_de_relogio := Button.new()
	botao_vidro_de_relogio.text = "VIDRO DE RELOGIO DO OLEO (R$ %d) — cada visita rende +R$11 o vidro de relogio velho na bancada servia de lente pra olhar a cor da borra contra a luz do dia e quem via o amarelado certo comprava confiado" % VidroDeRelogioDoOleo.PRECO_VIDRO_DE_RELOGIO
	botao_vidro_de_relogio.disabled = VidroDeRelogioDoOleo.comprada or Grana.grana < VidroDeRelogioDoOleo.PRECO_VIDRO_DE_RELOGIO
	botao_vidro_de_relogio.pressed.connect(func() -> void:
		VidroDeRelogioDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_vidro_de_relogio)
	var botao_tarja := Button.new()
	botao_tarja.text = "TARJA DO SEGURO (R$ %d) — cada visita rende +R$11 a tarja preta de papel na borda do formulario marcava o documento urgente que saltava da pilha e a firma que recebia com tarja resolvia no mesmo dia" % TarjaDoSeguro.PRECO_TARJA
	botao_tarja.disabled = TarjaDoSeguro.comprada or Grana.grana < TarjaDoSeguro.PRECO_TARJA
	botao_tarja.pressed.connect(func() -> void:
		TarjaDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_tarja)
	var botao_milhar_dourada := Button.new()
	botao_milhar_dourada.text = "MILHAR DOURADA DA SORTE (R$ %d) — cada visita rende +R$11 a milhar dourada pintada com tinta de ovo no cartao grande era a aposta dos sonhos que pagava o triplo e quem acertava voltava com a carteira cheia" % MilharDouradaDaSorte.PRECO_MILHAR_DOURADA
	botao_milhar_dourada.disabled = MilharDouradaDaSorte.comprada or Grana.grana < MilharDouradaDaSorte.PRECO_MILHAR_DOURADA
	botao_milhar_dourada.pressed.connect(func() -> void:
		MilharDouradaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_milhar_dourada)
	var botao_tapecinha := Button.new()
	botao_tapecinha.text = "TAPECINHA DO VIP (R$ %d) — cada visita rende +R$11 a tapecinha tecida na maquina de caixa pendurada na parede cobria o risquinho do reboco e a visita diante do tear enfeitado puxava assunto sobre tecido" % TapecinhaDoVip.PRECO_TAPECINHA
	botao_tapecinha.disabled = TapecinhaDoVip.comprada or Grana.grana < TapecinhaDoVip.PRECO_TAPECINHA
	botao_tapecinha.pressed.connect(func() -> void:
		TapecinhaDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_tapecinha)
	var botao_bandeijinha := Button.new()
	botao_bandeijinha.text = "BANDEIJINHA DO EVENTOS (R$ %d) — cada visita rende +R$11 a bandeijinha de borda rendada girava no bufe do salao dos eventos e a visita servia o bolo na fatia enfeitada e ficava dançando ate o dia clarear" % BandeijinhaDoEventos.PRECO_BANDEIJINHA
	botao_bandeijinha.disabled = BandeijinhaDoEventos.comprada or Grana.grana < BandeijinhaDoEventos.PRECO_BANDEIJINHA
	botao_bandeijinha.pressed.connect(func() -> void:
		BandeijinhaDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_bandeijinha)
	var botao_funilzinha := Button.new()
	botao_funilzinha.text = "FUNILZINHA DA RIFA (R$ %d) — cada visita rende +R$11 a funilzinha de lata pendurada no cordao da banca da rifa despejava os numeros sorteados no pote de vidro e a conferencia ficava em volta torcendo junto" % FunilzinhaDaRifa.PRECO_FUNILZINHA
	botao_funilzinha.disabled = FunilzinhaDaRifa.comprada or Grana.grana < FunilzinhaDaRifa.PRECO_FUNILZINHA
	botao_funilzinha.pressed.connect(func() -> void:
		FunilzinhaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_funilzinha)
	var botao_caixinha_zinco := Button.new()
	botao_caixinha_zinco.text = "CAIXINHA DE ZINCO DO CHEFAO (R$ %d) — cada visita rende +R$11 a caixinha de zinco amassada na gaveta da mesa do chefao guardava o troco da aposta e quem abria a tampa rangida via a prata brilhar e fechava a aposta na hora" % CaixinhaDeZincoDoChefao.PRECO_CAIXINHA_DE_ZINCO
	botao_caixinha_zinco.disabled = CaixinhaDeZincoDoChefao.comprada or Grana.grana < CaixinhaDeZincoDoChefao.PRECO_CAIXINHA_DE_ZINCO
	botao_caixinha_zinco.pressed.connect(func() -> void:
		CaixinhaDeZincoDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_caixinha_zinco)
	var botao_broinha := Button.new()
	botao_broinha.text = "BROINHA DO PONTO (R$ %d) — cada visita rende +R$11 a broinha de polvilho assada na chapa do ponto chegava quente no papel pardo e o fregues mordia o miolo fofo e ja pedia outra com o cafe" % BroinhaDoPonto.PRECO_BROINHA
	botao_broinha.disabled = BroinhaDoPonto.comprada or Grana.grana < BroinhaDoPonto.PRECO_BROINHA
	botao_broinha.pressed.connect(func() -> void:
		BroinhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_broinha)
	var botao_palmatoria := Button.new()
	botao_palmatoria.text = "PALMATORIA DO QUINTAL (R$ %d) — cada visita rende +R$11 a palmatoria de madeira lisa encostada na parede da varanda do quintal servia de apoio pra quem esticava a perna depois da colheita e a conversa demorada na sombra puxava outro trabalho" % PalmatoriaDoQuintal.PRECO_PALMATORIA
	botao_palmatoria.disabled = PalmatoriaDoQuintal.comprada or Grana.grana < PalmatoriaDoQuintal.PRECO_PALMATORIA
	botao_palmatoria.pressed.connect(func() -> void:
		PalmatoriaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_palmatoria)
	var botao_martelinho := Button.new()
	botao_martelinho.text = "MARTELINHO DA SEDE (R$ %d) — cada visita rende +R$11 o martelinho de cabo curto pendurado na parede da oficina da sede ajeitava o prego torto da portinha antes do fregues chegar e a porta fechando direito puxava outra visita" % MartelinhoDaSede.PRECO_MARTELINHO
	botao_martelinho.disabled = MartelinhoDaSede.comprada or Grana.grana < MartelinhoDaSede.PRECO_MARTELINHO
	botao_martelinho.pressed.connect(func() -> void:
		MartelinhoDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_martelinho)
	var botao_pedra_amolar := Button.new()
	botao_pedra_amolar.text = "PEDRA DE AMOLAR DO BOLETIM (R$ %d) — cada visita rende +R$11 a pedra de amolar molhada na bacia da banca do boletim afiava a faca do fregues enquanto ele olhava o preco da banca e a faca saindo cortante puxava a compra do dia" % PedraDeAmolarDoBoletim.PRECO_PEDRA_DE_AMOLAR
	botao_pedra_amolar.disabled = PedraDeAmolarDoBoletim.comprada or Grana.grana < PedraDeAmolarDoBoletim.PRECO_PEDRA_DE_AMOLAR
	botao_pedra_amolar.pressed.connect(func() -> void:
		PedraDeAmolarDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_pedra_amolar)
	var botao_tricota := Button.new()
	botao_tricota.text = "TRICOTA DA ADEGA (R$ %d) — cada visita rende +R$11 a tricota de la encolhida no corpo da garrafa da adega segurava o calor da fogao a lenha ate a entrega e a garrafa chegava morna na mao do fregues" % TricotaDaAdega.PRECO_TRICOTA
	botao_tricota.disabled = TricotaDaAdega.comprada or Grana.grana < TricotaDaAdega.PRECO_TRICOTA
	botao_tricota.pressed.connect(func() -> void:
		TricotaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_tricota)
	var botao_rosquinha := Button.new()
	botao_rosquinha.text = "ROSQUINHA DA ADEGA (R$ %d) — cada visita rende +R$11 a rosquinha quentinha na cesta da adega acompanhava a gelada do isopor e o fregues que mordia a rosquinha ficava mais um trago" % RosquinhaDaAdega.PRECO_ROSQUINHA
	botao_rosquinha.disabled = RosquinhaDaAdega.comprada or Grana.grana < RosquinhaDaAdega.PRECO_ROSQUINHA
	botao_rosquinha.pressed.connect(func() -> void:
		RosquinhaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_rosquinha)
	var botao_lampiao := Button.new()
	botao_lampiao.text = "LAMPIAO DA PLACA (R$ %d) — cada visita rende +R$11 o lampiao de querosene pendurado na placa da banca iluminava o nome escrito quando a noite caia e o fregues que voltava do trabalho ainda lia o preco andando" % LampiaoDaPlaca.PRECO_LAMPIAO
	botao_lampiao.disabled = LampiaoDaPlaca.comprada or Grana.grana < LampiaoDaPlaca.PRECO_LAMPIAO
	botao_lampiao.pressed.connect(func() -> void:
		LampiaoDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_lampiao)
	var botao_balaizinha := Button.new()
	botao_balaizinha.text = "BALAIZINHA DA PLACA (R$ %d) — cada visita rende +R$11 a balaizinha de hortela pendurada no canto da placa da banca era o brinde pra crianca que esperava o pai ler o preco e a crianca doce puxava o adulto de volta a banca" % BalaizinhaDaPlaca.PRECO_BALAIZINHA
	botao_balaizinha.disabled = BalaizinhaDaPlaca.comprada or Grana.grana < BalaizinhaDaPlaca.PRECO_BALAIZINHA
	botao_balaizinha.pressed.connect(func() -> void:
		BalaizinhaDaPlaca.comprar()
		_atualizar())
	_acoes.add_child(botao_balaizinha)
	var botao_copo_rede := Button.new()
	botao_copo_rede.text = "COPO DE REDE DO OLEO (R$ %d) — cada visita rende +R$11 o copo de rede pendurado no balcao do oleo escorria a ultima gota da garrafa velha sem desperdicar nada e o fregues vendo a economia voltava na semana seguinte" % CopoDeRedeDoOleo.PRECO_COPO_DE_REDE
	botao_copo_rede.disabled = CopoDeRedeDoOleo.comprada or Grana.grana < CopoDeRedeDoOleo.PRECO_COPO_DE_REDE
	botao_copo_rede.pressed.connect(func() -> void:
		CopoDeRedeDoOleo.comprar()
		_atualizar())
	_acoes.add_child(botao_copo_rede)
	var botao_azarado := Button.new()
	botao_azarado.text = "AZARADO DO SEGURO (R$ %d) — cada visita rende +R$11 o azarado da guarita do seguro contava a historia do dia de sorte que deu errado na fila e o fregues rindo da azaracao assinava a apolice na hora" % AzaradoDoSeguro.PRECO_AZARADO
	botao_azarado.disabled = AzaradoDoSeguro.comprada or Grana.grana < AzaradoDoSeguro.PRECO_AZARADO
	botao_azarado.pressed.connect(func() -> void:
		AzaradoDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(botao_azarado)
	var botao_lanterna_mao := Button.new()
	botao_lanterna_mao.text = "LANTERNA DE MAO DA SORTE (R$ %d) — cada visita rende +R$11 a lanterna de mao da banca do sorte iluminava o cartela na fila da noite e quem conferia o resultado a luz da lanterna ja saia marcando a aposta da proxima" % LanternaDeMaoDaSorte.PRECO_LANTERNA_DE_MAO
	botao_lanterna_mao.disabled = LanternaDeMaoDaSorte.comprada or Grana.grana < LanternaDeMaoDaSorte.PRECO_LANTERNA_DE_MAO
	botao_lanterna_mao.pressed.connect(func() -> void:
		LanternaDeMaoDaSorte.comprar()
		_atualizar())
	_acoes.add_child(botao_lanterna_mao)
	var botao_cipo_arrastao := Button.new()
	botao_cipo_arrastao.text = "CIPO DE ARRASTAO DO VIP (R$ %d) — cada visita rende +R$11 o cipo de arrastao trançado na moldura da janela da sala do vip segurava o vaso de samambaia do Alves e a visita chegando diante da janela enfeitada ja puxava assunto sobre planta" % CipoDeArrastaoDoVip.PRECO_CIPO_DE_ARRASTAO
	botao_cipo_arrastao.disabled = CipoDeArrastaoDoVip.comprada or Grana.grana < CipoDeArrastaoDoVip.PRECO_CIPO_DE_ARRASTAO
	botao_cipo_arrastao.pressed.connect(func() -> void:
		CipoDeArrastaoDoVip.comprar()
		_atualizar())
	_acoes.add_child(botao_cipo_arrastao)
	var botao_acucar_mascavo := Button.new()
	botao_acucar_mascavo.text = "ACUCAR MASCAVO DO EVENTOS (R$ %d) — cada visita rende +R$11 o acucar mascavo polvilhado na sobremesa do salao dos eventos dava o gosto de rapadura no doce da festa e a visita provando o doce pedia a receita e ficava ate o fim" % AcucarMascavoDoEventos.PRECO_ACUCAR_MASCAVO
	botao_acucar_mascavo.disabled = AcucarMascavoDoEventos.comprada or Grana.grana < AcucarMascavoDoEventos.PRECO_ACUCAR_MASCAVO
	botao_acucar_mascavo.pressed.connect(func() -> void:
		AcucarMascavoDoEventos.comprar()
		_atualizar())
	_acoes.add_child(botao_acucar_mascavo)
	var botao_chapeu_palha := Button.new()
	botao_chapeu_palha.text = "CHAPEU DE PALHA DA RIFA (R$ %d) — cada visita rende +R$11 o chapeu de palha virado pra cima no balcao da banca da rifa recolhia os bilhetes do sorteio da tarde e quem jogava o bilhete no chapeu ja ficava esperando o premio" % ChapeuDePalhaDaRifa.PRECO_CHAPEU_DE_PALHA
	botao_chapeu_palha.disabled = ChapeuDePalhaDaRifa.comprada or Grana.grana < ChapeuDePalhaDaRifa.PRECO_CHAPEU_DE_PALHA
	botao_chapeu_palha.pressed.connect(func() -> void:
		ChapeuDePalhaDaRifa.comprar()
		_atualizar())
	_acoes.add_child(botao_chapeu_palha)
	var botao_tinta_ovo := Button.new()
	botao_tinta_ovo.text = "TINTA DE OVO DO CHEFAO (R$ %d) — cada visita rende +R$11 a tinta de ovo amarela no pote da mesa do chefao marcava o nome do apostador no caderno de capa dura e o risco amarelo que nao saia com agua valia como recibo na hora" % TintaDeOvoDoChefao.PRECO_TINTA_DE_OVO
	botao_tinta_ovo.disabled = TintaDeOvoDoChefao.comprada or Grana.grana < TintaDeOvoDoChefao.PRECO_TINTA_DE_OVO
	botao_tinta_ovo.pressed.connect(func() -> void:
		TintaDeOvoDoChefao.comprar()
		_atualizar())
	_acoes.add_child(botao_tinta_ovo)
	var botao_palha_palmeira := Button.new()
	botao_palha_palmeira.text = "PALHA DE PALMEIRA DO PONTO (R$ %d) — cada visita rende +R$11 a palha de palmeira trançada no assento do banquinho da calçada do ponto deixava o fregues sentado fresco no sol da tarde e quem sentava confortavel puxava papo e pedia outro cafe" % PalhaDePalmeiraDoPonto.PRECO_PALHA_DE_PALMEIRA
	botao_palha_palmeira.disabled = PalhaDePalmeiraDoPonto.comprada or Grana.grana < PalhaDePalmeiraDoPonto.PRECO_PALHA_DE_PALMEIRA
	botao_palha_palmeira.pressed.connect(func() -> void:
		PalhaDePalmeiraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_palha_palmeira)
	var botao_cinzeiro_ponto := Button.new()
	botao_cinzeiro_ponto.text = "CINZEIRO DO PONTO (R$ %d) — cada visita rende +R$11 o cinzeiro de barro no centro da mesa do ponto recolhia as pontas do cigarrinho de palha e a mesa limpa puxava conversa comprida e outro cafe" % CinzeiroDoPonto.PRECO_CINZEIRO
	botao_cinzeiro_ponto.disabled = CinzeiroDoPonto.comprada or Grana.grana < CinzeiroDoPonto.PRECO_CINZEIRO
	botao_cinzeiro_ponto.pressed.connect(func() -> void:
		CinzeiroDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_cinzeiro_ponto)
	var botao_fosforo_esquina := Button.new()
	botao_fosforo_esquina.text = "FOSFORO DA ESQUINA (R$ %d) — cada visita rende +R$11 a caixa de fosforo riscada no meio da conversa da esquina acendia o cigarro do vizinho e quem acende no teu fosforo fica mais um papo" % FosforoDaEsquina.PRECO_FOSFORO
	botao_fosforo_esquina.disabled = FosforoDaEsquina.comprada or Grana.grana < FosforoDaEsquina.PRECO_FOSFORO
	botao_fosforo_esquina.pressed.connect(func() -> void:
		FosforoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_fosforo_esquina)
	var botao_pano_prato := Button.new()
	botao_pano_prato.text = "PANO DE PRATO DO QUINTAL (R$ %d) — cada visita rende +R$11 o pano de prato bordado no varal do quintal secava junto com a roupa de cama e a visita que chegava e via o bordado da flor puxava assunto sobre costura e pedia encomenda" % PanoDePratoDoQuintal.PRECO_PANO_DE_PRATO
	botao_pano_prato.disabled = PanoDePratoDoQuintal.comprada or Grana.grana < PanoDePratoDoQuintal.PRECO_PANO_DE_PRATO
	botao_pano_prato.pressed.connect(func() -> void:
		PanoDePratoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pano_prato)
	var botao_bicadeira := Button.new()
	botao_bicadeira.text = "BICADEIRA DA SEDE (R$ %d) — cada visita rende +R$11 a bicadeira de mao na bancada da oficina da sede ajeitava o guidao da bicicleta do fregues enquanto ele tomava o cafe na mesa e a bicicleta alinhada saindo da oficina puxava outro conserto" % BicadeiraDaSede.PRECO_BICADEIRA
	botao_bicadeira.disabled = BicadeiraDaSede.comprada or Grana.grana < BicadeiraDaSede.PRECO_BICADEIRA
	botao_bicadeira.pressed.connect(func() -> void:
		BicadeiraDaSede.comprar()
		_atualizar())
	_acoes.add_child(botao_bicadeira)
	var botao_gamelao := Button.new()
	botao_gamelao.text = "GAMELAO DO BOLETIM (R$ %d) — cada visita rende +R$11 o gamelao de madeira no canto da banca do boletim recebia a agua da chuva que escorria do telhado de zinco e a agua guardada servia pra molhar a verdura do dia" % GamelaoDoBoletim.PRECO_GAMELAO
	botao_gamelao.disabled = GamelaoDoBoletim.comprada or Grana.grana < GamelaoDoBoletim.PRECO_GAMELAO
	botao_gamelao.pressed.connect(func() -> void:
		GamelaoDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(botao_gamelao)
	var vedacao_oleo := Button.new()
	vedacao_oleo.text = "VEDACAO DO OLEO (R$ %d) — cada visita rende +R$11 a vedação que encerrava a fuga e deixava o motor limpo" % VedacaoDoOleo.PRECO_VEDACAO
	vedacao_oleo.disabled = VedacaoDoOleo.comprada or Grana.grana < VedacaoDoOleo.PRECO_VEDACAO
	vedacao_oleo.pressed.connect(func() -> void:
		VedacaoDoOleo.comprar()
		_atualizar())
	_acoes.add_child(vedacao_oleo)
	var espatula_oleo := Button.new()
	espatula_oleo.text = "ESPATULA DO OLEO (R$ %d) — cada visita rende +R$11 a espatula que tirava o oleo velho da vareta sem sujar nada" % EspatulaDoOleo.PRECO_ESPATULA
	espatula_oleo.disabled = EspatulaDoOleo.comprada or Grana.grana < EspatulaDoOleo.PRECO_ESPATULA
	espatula_oleo.pressed.connect(func() -> void:
		EspatulaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(espatula_oleo)
	var gaxeta_oleo := Button.new()
	gaxeta_oleo.text = "GAXETA DO OLEO (R$ %d) — cada visita rende +R$11 a gaxeta que acabou com o vazamento que manchava o piso do posto" % GaxetaDoOleo.PRECO_GAXETA
	gaxeta_oleo.disabled = GaxetaDoOleo.comprada or Grana.grana < GaxetaDoOleo.PRECO_GAXETA
	gaxeta_oleo.pressed.connect(func() -> void:
		GaxetaDoOleo.comprar()
		_atualizar())
	_acoes.add_child(gaxeta_oleo)
	var franquia_seguro := Button.new()
	franquia_seguro.text = "FRANQUIA DO SEGURO (R$ %d) — cada visita rende +R$11 a franquia que zerava quando o motorista era do bom" % FranquiaDoSeguro.PRECO_FRANQUIA
	franquia_seguro.disabled = FranquiaDoSeguro.comprada or Grana.grana < FranquiaDoSeguro.PRECO_FRANQUIA
	franquia_seguro.pressed.connect(func() -> void:
		FranquiaDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(franquia_seguro)
	var chave_de_roda_seguro := Button.new()
	chave_de_roda_seguro.text = "CHAVE DE RODA DO SEGURO (R$ %d) — cada visita rende +R$11 a chave de roda que dormia no porta-malas e virou seguro contra o assalto" % ChaveDeRodaDoSeguro.PRECO_CHAVEDERODA
	chave_de_roda_seguro.disabled = ChaveDeRodaDoSeguro.comprada or Grana.grana < ChaveDeRodaDoSeguro.PRECO_CHAVEDERODA
	chave_de_roda_seguro.pressed.connect(func() -> void:
		ChaveDeRodaDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(chave_de_roda_seguro)
	var funilaria_seguro := Button.new()
	funilaria_seguro.text = "FUNILARIA DO SEGURO (R$ %d) — cada visita rende +R$11 a funilaria que desfazia o amassado antes do seguro abrir a boca" % FunilariaDoSeguro.PRECO_FUNILARIA
	funilaria_seguro.disabled = FunilariaDoSeguro.comprada or Grana.grana < FunilariaDoSeguro.PRECO_FUNILARIA
	funilaria_seguro.pressed.connect(func() -> void:
		FunilariaDoSeguro.comprar()
		_atualizar())
	_acoes.add_child(funilaria_seguro)
	var fava_sorte := Button.new()
	fava_sorte.text = "FAVA DA SORTE (R$ %d) — cada visita rende +R$11 a fava que vinha dentro do bolo e ganhava o ano todo" % FavaDaSorte.PRECO_FAVA
	fava_sorte.disabled = FavaDaSorte.comprada or Grana.grana < FavaDaSorte.PRECO_FAVA
	fava_sorte.pressed.connect(func() -> void:
		FavaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(fava_sorte)
	var espiga_sorte := Button.new()
	espiga_sorte.text = "ESPIGA DA SORTE (R$ %d) — cada visita rende +R$11 a espiga de milho que o vizinho deu de presente e virou amuleto" % EspigaDaSorte.PRECO_ESPIGA
	espiga_sorte.disabled = EspigaDaSorte.comprada or Grana.grana < EspigaDaSorte.PRECO_ESPIGA
	espiga_sorte.pressed.connect(func() -> void:
		EspigaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(espiga_sorte)
	var pimentinha_sorte := Button.new()
	pimentinha_sorte.text = "PIMENTINHA DA SORTE (R$ %d) — cada visita rende +R$11 a pimentinha que espantava o mau olhado da porta da sorte" % PimentinhaDaSorte.PRECO_PIMENTINHA
	pimentinha_sorte.disabled = PimentinhaDaSorte.comprada or Grana.grana < PimentinhaDaSorte.PRECO_PIMENTINHA
	pimentinha_sorte.pressed.connect(func() -> void:
		PimentinhaDaSorte.comprar()
		_atualizar())
	_acoes.add_child(pimentinha_sorte)
	var pontinho_sorte := Button.new()
	pontinho_sorte.text = "PONTINHO DA SORTE (R$ %d) — a rifa premiada rende +R$12 da gorjeta da sorte" % PontinhoDaSorte.PRECO_PONTINHO
	pontinho_sorte.disabled = PontinhoDaSorte.comprada or Grana.grana < PontinhoDaSorte.PRECO_PONTINHO
	pontinho_sorte.pressed.connect(func() -> void:
		PontinhoDaSorte.comprar()
		_atualizar())
	_acoes.add_child(pontinho_sorte)
	var grapado_boletim := Button.new()
	grapado_boletim.text = "GRAPADO DO BOLETIM (R$ %d) — a rifa premiada rende +R$10 da gorjeta da conta acertada" % GrapadoDoBoletim.PRECO_GRAPADO
	grapado_boletim.disabled = GrapadoDoBoletim.comprada or Grana.grana < GrapadoDoBoletim.PRECO_GRAPADO
	grapado_boletim.pressed.connect(func() -> void:
		GrapadoDoBoletim.comprar()
		_atualizar())
	_acoes.add_child(grapado_boletim)
	var ficha_palpite := Button.new()
	ficha_palpite.text = "FICHA DO PALPITE (R$ %d) — cada aposta ganha no dado paga +R$40 extra" % FichaDoPalpite.PRECO_FICHA
	ficha_palpite.disabled = FichaDoPalpite.comprada or Grana.grana < FichaDoPalpite.PRECO_FICHA
	ficha_palpite.pressed.connect(func() -> void:
		FichaDoPalpite.comprar()
		_atualizar())
	_acoes.add_child(ficha_palpite)
	var gorro := Button.new()
	gorro.text = "GORRO DO FRIO (R$ %d) — com a capa, a entrega fria paga R$12 a mais ainda" % GorroDoFrio.PRECO_GORRO
	gorro.disabled = GorroDoFrio.comprada or Grana.grana < GorroDoFrio.PRECO_GORRO
	gorro.pressed.connect(func() -> void:
		GorroDoFrio.comprar()
		_atualizar())
	_acoes.add_child(gorro)
	var toalha_da_mao := Button.new()
	toalha_da_mao.text = "TOALHA DA MAO (R$ %d) — a venda da esquina paga +5%% de preço" % ToalhaDaMao.PRECO_TOALHA
	toalha_da_mao.disabled = ToalhaDaMao.comprada or Grana.grana < ToalhaDaMao.PRECO_TOALHA
	toalha_da_mao.pressed.connect(func() -> void:
		ToalhaDaMao.comprar()
		_atualizar())
	_acoes.add_child(toalha_da_mao)
	var viseira := Button.new()
	viseira.text = "VISEIRA DO MENINO (R$ %d) — a blitz pega o menino da encomenda em 30%% em vez de 40%%" % ViseiraDoMenino.PRECO_VISEIRA
	viseira.disabled = ViseiraDoMenino.comprada or Grana.grana < ViseiraDoMenino.PRECO_VISEIRA
	viseira.pressed.connect(func() -> void:
		ViseiraDoMenino.comprar()
		_atualizar())
	_acoes.add_child(viseira)
	var luva_cobrador := Button.new()
	luva_cobrador.text = "LUVA DO COBRADOR (R$ %d) — o bico da catraca paga R$10 a mais" % LuvaDoCobrador.PRECO_LUVA
	luva_cobrador.disabled = LuvaDoCobrador.comprada or Grana.grana < LuvaDoCobrador.PRECO_LUVA
	luva_cobrador.pressed.connect(func() -> void:
		LuvaDoCobrador.comprar()
		_atualizar())
	_acoes.add_child(luva_cobrador)
	var canteiro := Button.new()
	canteiro.text = "CANTEIRO DA FRENTE (R$ %d) — a colheita do quintal rende +1 brisa a mais ainda" % CanteiroDaFrente.PRECO_CANTEIRO
	canteiro.disabled = CanteiroDaFrente.comprada or Grana.grana < CanteiroDaFrente.PRECO_CANTEIRO
	canteiro.pressed.connect(func() -> void:
		CanteiroDaFrente.comprar()
		_atualizar())
	_acoes.add_child(canteiro)
	var ampola := Button.new()
	ampola.text = "AMPOLA DO ISOPOR (R$ %d) — cada pacote da adega rende +1 gelada a mais ainda" % AmpolaDoIsopor.PRECO_AMPOLA
	ampola.disabled = AmpolaDoIsopor.comprada or Grana.grana < AmpolaDoIsopor.PRECO_AMPOLA
	ampola.pressed.connect(func() -> void:
		AmpolaDoIsopor.comprar()
		_atualizar())
	_acoes.add_child(ampola)
	var moeda_fiado := Button.new()
	moeda_fiado.text = "MOEDA DO FIADO (R$ %d) — os juros do fiado caem mais 5%% com a caderneta" % MoedaDoFiado.PRECO_MOEDA
	moeda_fiado.disabled = MoedaDoFiado.comprada or Grana.grana < MoedaDoFiado.PRECO_MOEDA
	moeda_fiado.pressed.connect(func() -> void:
		MoedaDoFiado.comprar()
		_atualizar())
	_acoes.add_child(moeda_fiado)
	var alca := Button.new()
	alca.text = "ALCA DA SACOLA (R$ %d) — cada venda sai com +1 unidade de brisa a mais ainda" % AlcaDaSacola.PRECO_ALCA
	alca.disabled = AlcaDaSacola.comprada or Grana.grana < AlcaDaSacola.PRECO_ALCA
	alca.pressed.connect(func() -> void:
		AlcaDaSacola.comprar()
		_atualizar())
	_acoes.add_child(alca)
	var selo_fregues := Button.new()
	selo_fregues.text = "SELO DO FREGUES (R$ %d) — a gorjeta do fregues fiel paga R$5 a mais ainda" % SeloDoFregues.PRECO_SELO
	selo_fregues.disabled = SeloDoFregues.comprada or Grana.grana < SeloDoFregues.PRECO_SELO
	selo_fregues.pressed.connect(func() -> void:
		SeloDoFregues.comprar()
		_atualizar())
	_acoes.add_child(selo_fregues)
	var caixa_paleteira := Button.new()
	caixa_paleteira.text = "CAIXA DA PALETEIRA (R$ %d) — o lote do atacado paga R$2 a mais por unidade" % CaixaDaPaleteira.PRECO_CAIXA
	caixa_paleteira.disabled = CaixaDaPaleteira.comprada or Grana.grana < CaixaDaPaleteira.PRECO_CAIXA
	caixa_paleteira.pressed.connect(func() -> void:
		CaixaDaPaleteira.comprar()
		_atualizar())
	_acoes.add_child(caixa_paleteira)
	var placa_ponto := Button.new()
	placa_ponto.text = "PLACA DO PONTO (R$ %d) — a venda passiva do ponto paga R$3 a mais" % PlacaDoPonto.PRECO_PLACA
	placa_ponto.disabled = PlacaDoPonto.comprada or Grana.grana < PlacaDoPonto.PRECO_PLACA
	placa_ponto.pressed.connect(func() -> void:
		PlacaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(placa_ponto)
	var bolo_dona := Button.new()
	bolo_dona.text = "BOLO DA DONA SOL (R$ %d) — cada entrega na Dona Sol paga R$12 de gorjeta" % BoloDonaSol.PRECO_BOLO
	bolo_dona.disabled = BoloDonaSol.comprada or Grana.grana < BoloDonaSol.PRECO_BOLO
	bolo_dona.pressed.connect(func() -> void:
		BoloDonaSol.comprar()
		_atualizar())
	_acoes.add_child(bolo_dona)
	var geladeira_trailer := Button.new()
	geladeira_trailer.text = "GELADEIRA DO TRAILER (R$ %d) — com a marmita, o corpo regenera +2 vida/s a mais" % GeladeiraDoTrailer.PRECO_GELADEIRA
	geladeira_trailer.disabled = GeladeiraDoTrailer.comprada or Grana.grana < GeladeiraDoTrailer.PRECO_GELADEIRA
	geladeira_trailer.pressed.connect(func() -> void:
		GeladeiraDoTrailer.comprar()
		_atualizar())
	_acoes.add_child(geladeira_trailer)
	var bandeja_mudas := Button.new()
	bandeja_mudas.text = "BANDEJA DE MUDAS (R$ %d) — cada colheita do quintal rende +1 semente" % BandejaDeMudas.PRECO_BANDEJA
	bandeja_mudas.disabled = BandejaDeMudas.comprada or Grana.grana < BandejaDeMudas.PRECO_BANDEJA
	bandeja_mudas.pressed.connect(func() -> void:
		BandejaDeMudas.comprar()
		_atualizar())
	_acoes.add_child(bandeja_mudas)
	var lampada_ponto := Button.new()
	lampada_ponto.text = "LAMPADA DO PONTO (R$ %d) — a venda passiva do ponto sai 20%% mais rapido" % LampadaDoPonto.PRECO_LAMPADA
	lampada_ponto.disabled = LampadaDoPonto.comprada or Grana.grana < LampadaDoPonto.PRECO_LAMPADA
	lampada_ponto.pressed.connect(func() -> void:
		LampadaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(lampada_ponto)
	var chinelo_baile := Button.new()
	chinelo_baile.text = "CHINELO DO BAILE (R$ %d) — a venda errada do baile paga +R$10 de resenha" % ChineloDoBaile.PRECO_CHINELO
	chinelo_baile.disabled = ChineloDoBaile.comprada or Grana.grana < ChineloDoBaile.PRECO_CHINELO
	chinelo_baile.pressed.connect(func() -> void:
		ChineloDoBaile.comprar()
		_atualizar())
	_acoes.add_child(chinelo_baile)
	var cooler_adega := Button.new()
	cooler_adega.text = "COOLER DA ADEGA (R$ %d) — cada gelada vendida paga +R$5 de gorjeta" % CoolerDaAdega.PRECO_COOLER
	cooler_adega.disabled = CoolerDaAdega.comprada or Grana.grana < CoolerDaAdega.PRECO_COOLER
	cooler_adega.pressed.connect(func() -> void:
		CoolerDaAdega.comprar()
		_atualizar())
	_acoes.add_child(cooler_adega)
	var gaveta_fiado := Button.new()
	gaveta_fiado.text = "GAVETA DO FIADO (R$ %d) — pagou o fiado em dia, recebe +R$20 de volta" % GavetaDoFiado.PRECO_GAVETA
	gaveta_fiado.disabled = GavetaDoFiado.comprada or Grana.grana < GavetaDoFiado.PRECO_GAVETA
	gaveta_fiado.pressed.connect(func() -> void:
		GavetaDoFiado.comprar()
		_atualizar())
	_acoes.add_child(gaveta_fiado)
	var bancada_carga := Button.new()
	bancada_carga.text = "BANCADA DE CARGA (R$ %d) — cada entrega da Smokeway paga +R$15 sujo" % BancadaDeCarga.PRECO_BANCADA
	bancada_carga.disabled = BancadaDeCarga.comprada or Grana.grana < BancadaDeCarga.PRECO_BANCADA
	bancada_carga.pressed.connect(func() -> void:
		BancadaDeCarga.comprar()
		_atualizar())
	_acoes.add_child(bancada_carga)
	var varal_quintal := Button.new()
	varal_quintal.text = "VARAL DO QUINTAL (R$ %d) — cada visita rende +R$11 do cheiro que fica na roupa" % VaralDoQuintal.PRECO_VARAL
	varal_quintal.disabled = VaralDoQuintal.comprada or Grana.grana < VaralDoQuintal.PRECO_VARAL
	varal_quintal.pressed.connect(func() -> void:
		VaralDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(varal_quintal)
	var mangueira_quintal := Button.new()
	mangueira_quintal.text = "MANGUEIRA DO QUINTAL (R$ %d) — cada visita rende +R$11 a mangueira que molhava o calor inteiro" % MangueiraDoQuintal.PRECO_MANGUEIRA
	mangueira_quintal.disabled = MangueiraDoQuintal.comprada or Grana.grana < MangueiraDoQuintal.PRECO_MANGUEIRA
	mangueira_quintal.pressed.connect(func() -> void:
		MangueiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(mangueira_quintal)
	var cisterna_quintal := Button.new()
	cisterna_quintal.text = "CISTERNA DO QUINTAL (R$ %d) — cada visita rende +R$11 a cisterna que guardava agua pra seca" % CisternaDoQuintal.PRECO_CISTERNA
	cisterna_quintal.disabled = CisternaDoQuintal.comprada or Grana.grana < CisternaDoQuintal.PRECO_CISTERNA
	cisterna_quintal.pressed.connect(func() -> void:
		CisternaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(cisterna_quintal)
	var redinha_quintal := Button.new()
	redinha_quintal.text = "REDINHA DO QUINTAL (R$ %d) — cada visita rende +R$11 a redinha que pescava o almoco do domingo" % RedinhaDoQuintal.PRECO_REDINHA
	redinha_quintal.disabled = RedinhaDoQuintal.comprada or Grana.grana < RedinhaDoQuintal.PRECO_REDINHA
	redinha_quintal.pressed.connect(func() -> void:
		RedinhaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(redinha_quintal)
	var balcao_quintal := Button.new()
	balcao_quintal.text = "BALCAO DO QUINTAL (R$ %d) — cada visita rende +R$11 o balcao onde o cafe ficava de graca" % BalcaoDoQuintal.PRECO_BALCAO
	balcao_quintal.disabled = BalcaoDoQuintal.comprada or Grana.grana < BalcaoDoQuintal.PRECO_BALCAO
	balcao_quintal.pressed.connect(func() -> void:
		BalcaoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(balcao_quintal)
	var cacapa_mesinha := Button.new()
	cacapa_mesinha.text = "CACAPA DA MESINHA (R$ %d) — a aposta perdida da mesinha devolve +R$10" % CacapaDaMesinha.PRECO_CACAPA
	cacapa_mesinha.disabled = CacapaDaMesinha.comprada or Grana.grana < CacapaDaMesinha.PRECO_CACAPA
	cacapa_mesinha.pressed.connect(func() -> void:
		CacapaDaMesinha.comprar()
		_atualizar())
	_acoes.add_child(cacapa_mesinha)
	var paninho_esquina := Button.new()
	paninho_esquina.text = "PANINHO DA ESQUINA (R$ %d) — a venda tremida da esquina paga +R$10 de desculpa" % PaninhoDaEsquina.PRECO_PANINHO
	paninho_esquina.disabled = PaninhoDaEsquina.comprada or Grana.grana < PaninhoDaEsquina.PRECO_PANINHO
	paninho_esquina.pressed.connect(func() -> void:
		PaninhoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(paninho_esquina)
	var luvinha_bico := Button.new()
	luvinha_bico.text = "LUVINHA DO BICO (R$ %d) — o bico de laranja certo paga +R$15 sujo" % LuvinhaDoBico.PRECO_LUVINHA
	luvinha_bico.disabled = LuvinhaDoBico.comprada or Grana.grana < LuvinhaDoBico.PRECO_LUVINHA
	luvinha_bico.pressed.connect(func() -> void:
		LuvinhaDoBico.comprar()
		_atualizar())
	_acoes.add_child(luvinha_bico)
	var refil_ventilador := Button.new()
	refil_ventilador.text = "REFIL DO VENTILADOR (R$ %d) — cada colheita rende +1 brisa a mais ainda" % RefilDoVentilador.PRECO_REFIL
	refil_ventilador.disabled = RefilDoVentilador.comprada or Grana.grana < RefilDoVentilador.PRECO_REFIL
	refil_ventilador.pressed.connect(func() -> void:
		RefilDoVentilador.comprar()
		_atualizar())
	_acoes.add_child(refil_ventilador)
	var prateleira_armazem := Button.new()
	prateleira_armazem.text = "PRATELEIRA DO ARMAZEM (R$ %d) — cada lote do atacado paga +R$25 de gorjeta" % PrateleiraDoArmazem.PRECO_PRATELEIRA
	prateleira_armazem.disabled = PrateleiraDoArmazem.comprada or Grana.grana < PrateleiraDoArmazem.PRECO_PRATELEIRA
	prateleira_armazem.pressed.connect(func() -> void:
		PrateleiraDoArmazem.comprar()
		_atualizar())
	_acoes.add_child(prateleira_armazem)
	var fita_embalagem := Button.new()
	fita_embalagem.text = "FITA DE EMBALAGEM (R$ %d) — cada lote do atacado rende +R$14 da gorjeta do fardo fechado" % FitaDeEmbalagem.PRECO_FITA
	fita_embalagem.disabled = FitaDeEmbalagem.comprada or Grana.grana < FitaDeEmbalagem.PRECO_FITA
	fita_embalagem.pressed.connect(func() -> void:
		FitaDeEmbalagem.comprar()
		_atualizar())
	_acoes.add_child(fita_embalagem)
	var etiqueta_armazem := Button.new()
	etiqueta_armazem.text = "ETIQUETA DO ARMAZÉM (R$ %d) — cada lote do atacado rende +R$12 da gorjeta do lote rotulado" % EtiquetaDoArmazem.PRECO_ETIQUETA
	etiqueta_armazem.disabled = EtiquetaDoArmazem.comprada or Grana.grana < EtiquetaDoArmazem.PRECO_ETIQUETA
	etiqueta_armazem.pressed.connect(func() -> void:
		EtiquetaDoArmazem.comprar()
		_atualizar())
	_acoes.add_child(etiqueta_armazem)
	var barbante_fardo := Button.new()
	barbante_fardo.text = "BARBANTE DO FARDO (R$ %d) — cada lote do atacado rende +R$10 da gorjeta do fardo travado" % BarbanteDoFardo.PRECO_BARBANTE
	barbante_fardo.disabled = BarbanteDoFardo.comprada or Grana.grana < BarbanteDoFardo.PRECO_BARBANTE
	barbante_fardo.pressed.connect(func() -> void:
		BarbanteDoFardo.comprar()
		_atualizar())
	_acoes.add_child(barbante_fardo)
	var agua_zelador := Button.new()
	agua_zelador.text = "AGUA DO ZELADOR (R$ %d) — o bico de zelador certo paga +R$20" % AguaDoZelador.PRECO_AGUA
	agua_zelador.disabled = AguaDoZelador.comprada or Grana.grana < AguaDoZelador.PRECO_AGUA
	agua_zelador.pressed.connect(func() -> void:
		AguaDoZelador.comprar()
		_atualizar())
	_acoes.add_child(agua_zelador)
	var sabao_faxina := Button.new()
	sabao_faxina.text = "SABAO DA FAXINA (R$ %d) — a faxina certa do ponto paga +R$15 sujo" % SabaoDaFaxina.PRECO_SABAO
	sabao_faxina.disabled = SabaoDaFaxina.comprada or Grana.grana < SabaoDaFaxina.PRECO_SABAO
	sabao_faxina.pressed.connect(func() -> void:
		SabaoDaFaxina.comprar()
		_atualizar())
	_acoes.add_child(sabao_faxina)
	var radio_trailer := Button.new()
	radio_trailer.text = "RADIO DO TRAILER (R$ %d) — cola teu Spotify/YouTube Music e ouve as estacoes da Brisa" % RadioDoTrailer.PRECO_RADIO
	radio_trailer.disabled = RadioDoTrailer.comprada or Grana.grana < RadioDoTrailer.PRECO_RADIO
	radio_trailer.pressed.connect(func() -> void:
		RadioDoTrailer.comprar()
		_atualizar())
	_acoes.add_child(radio_trailer)
	var turbina_lavagem := Button.new()
	turbina_lavagem.text = "TURBINA DA LAVAGEM (R$ %d) — lavar pelo celular devolve +5%% a mais da suja" % TurbinaDaLavagem.PRECO_TURBINA
	turbina_lavagem.disabled = TurbinaDaLavagem.comprada or Grana.grana < TurbinaDaLavagem.PRECO_TURBINA
	turbina_lavagem.pressed.connect(func() -> void:
		TurbinaDaLavagem.comprar()
		_atualizar())
	_acoes.add_child(turbina_lavagem)
	var juros_cofre := Button.new()
	juros_cofre.text = "JUROS DO COFRE (R$ %d) — cada venda do ponto rende +R$2 com o cofre guardado" % CofreQueRende.PRECO_JUROS
	juros_cofre.disabled = CofreQueRende.comprada or Grana.grana < CofreQueRende.PRECO_JUROS
	juros_cofre.pressed.connect(func() -> void:
		CofreQueRende.comprar()
		_atualizar())
	_acoes.add_child(juros_cofre)
	var ficha_limpa := Button.new()
	ficha_limpa.text = "FICHA LIMPA (R$ %d) — pagar o Corredor em dia sobe o limite +R$150 pra sempre" % FichaLimpa.PRECO_FICHA
	ficha_limpa.disabled = FichaLimpa.comprada or Grana.grana < FichaLimpa.PRECO_FICHA
	ficha_limpa.pressed.connect(func() -> void:
		FichaLimpa.comprar()
		_atualizar())
	_acoes.add_child(ficha_limpa)
	var bone_madrugada := Button.new()
	bone_madrugada.text = "BONE DA MADRUGADA (R$ %d) — laranja feito de madrugada paga +R$20 sujo" % BoneDaMadrugada.PRECO_BONE
	bone_madrugada.disabled = BoneDaMadrugada.comprada or Grana.grana < BoneDaMadrugada.PRECO_BONE
	bone_madrugada.pressed.connect(func() -> void:
		BoneDaMadrugada.comprar()
		_atualizar())
	_acoes.add_child(bone_madrugada)
	var leitor_madrugada := Button.new()
	leitor_madrugada.text = "LEITOR DA MADRUGADA (R$ %d) — cartao feito de madrugada paga +R$30 sujo" % LeitorDaMadrugada.PRECO_LEITOR
	leitor_madrugada.disabled = LeitorDaMadrugada.comprada or Grana.grana < LeitorDaMadrugada.PRECO_LEITOR
	leitor_madrugada.pressed.connect(func() -> void:
		LeitorDaMadrugada.comprar()
		_atualizar())
	_acoes.add_child(leitor_madrugada)
	var vassoura_madrugada := Button.new()
	vassoura_madrugada.text = "VASSOURA DA MADRUGADA (R$ %d) — faxina de madrugada remove +5 de Calor a mais" % VassouraDaMadrugada.PRECO_VASSOURA
	vassoura_madrugada.disabled = VassouraDaMadrugada.comprada or Grana.grana < VassouraDaMadrugada.PRECO_VASSOURA
	vassoura_madrugada.pressed.connect(func() -> void:
		VassouraDaMadrugada.comprar()
		_atualizar())
	_acoes.add_child(vassoura_madrugada)
	var ficha_onibus := Button.new()
	ficha_onibus.text = "FICHA DO ONIBUS (R$ %d) — cobrador de madrugada recebe +R$15 de gorjeta" % FichaDoOnibus.PRECO_FICHA
	ficha_onibus.disabled = FichaDoOnibus.comprada or Grana.grana < FichaDoOnibus.PRECO_FICHA
	ficha_onibus.pressed.connect(func() -> void:
		FichaDoOnibus.comprar()
		_atualizar())
	_acoes.add_child(ficha_onibus)
	var lanterna_zelador := Button.new()
	lanterna_zelador.text = "LANTERNA DO ZELADOR (R$ %d) — zelador de madrugada recebe +R$20" % LanternaDoZelador.PRECO_LANTERNA
	lanterna_zelador.disabled = LanternaDoZelador.comprada or Grana.grana < LanternaDoZelador.PRECO_LANTERNA
	lanterna_zelador.pressed.connect(func() -> void:
		LanternaDoZelador.comprar()
		_atualizar())
	_acoes.add_child(lanterna_zelador)
	var campainha_sino := Button.new()
	campainha_sino.text = "CAMPAINHA DO SINO (R$ %d) — +10%% de chance de venda dupla no ponto" % CampainhaDoSino.PRECO_CAMPAINHA
	campainha_sino.disabled = CampainhaDoSino.comprada or Grana.grana < CampainhaDoSino.PRECO_CAMPAINHA
	campainha_sino.pressed.connect(func() -> void:
		CampainhaDoSino.comprar()
		_atualizar())
	_acoes.add_child(campainha_sino)
	var camisa_baile := Button.new()
	camisa_baile.text = "CAMISA DO BAILE (R$ %d) — cada entrada paga no baile sobe +1 de reputação" % CamisaDoBaile.PRECO_CAMISA
	camisa_baile.disabled = CamisaDoBaile.comprada or Grana.grana < CamisaDoBaile.PRECO_CAMISA
	camisa_baile.pressed.connect(func() -> void:
		CamisaDoBaile.comprar()
		_atualizar())
	_acoes.add_child(camisa_baile)
	var carrinho_atacado := Button.new()
	carrinho_atacado.text = "CARRINHO DO ATACADO (R$ %d) — o lote mínimo do atacado cai de 20 pra 15" % CarrinhoDoAtacado.PRECO_CARRINHO
	carrinho_atacado.disabled = CarrinhoDoAtacado.comprada or Grana.grana < CarrinhoDoAtacado.PRECO_CARRINHO
	carrinho_atacado.pressed.connect(func() -> void:
		CarrinhoDoAtacado.comprar()
		_atualizar())
	_acoes.add_child(carrinho_atacado)
	var premio_temporada := Button.new()
	premio_temporada.text = "PREMIO DA TEMPORADA (R$ %d) — fechar a temporada entrega +R$100 limpos" % PremioDaTemporada.PRECO_PREMIO
	premio_temporada.disabled = PremioDaTemporada.comprada or Grana.grana < PremioDaTemporada.PRECO_PREMIO
	premio_temporada.pressed.connect(func() -> void:
		PremioDaTemporada.comprar()
		_atualizar())
	_acoes.add_child(premio_temporada)
	var capa_entrega := Button.new()
	capa_entrega.text = "CAPA DA ENTREGA (R$ %d) — entrega da Smokeway com prazo folgado paga +R$15 sujo" % CapaDaEntrega.PRECO_CAPA
	capa_entrega.disabled = CapaDaEntrega.comprada or Grana.grana < CapaDaEntrega.PRECO_CAPA
	capa_entrega.pressed.connect(func() -> void:
		CapaDaEntrega.comprar()
		_atualizar())
	_acoes.add_child(capa_entrega)
	var gelo_madrugada := Button.new()
	gelo_madrugada.text = "GELO DA MADRUGADA (R$ %d) — gelada vendida de madrugada paga +R$10" % GeloDaMadrugada.PRECO_GELO
	gelo_madrugada.disabled = GeloDaMadrugada.comprada or Grana.grana < GeloDaMadrugada.PRECO_GELO
	gelo_madrugada.pressed.connect(func() -> void:
		GeloDaMadrugada.comprar()
		_atualizar())
	_acoes.add_child(gelo_madrugada)
	var apito_esquina := Button.new()
	apito_esquina.text = "APITO DA ESQUINA (R$ %d) — venda tremida de madrugada paga +R$10 de resenha" % ApitoDaEsquina.PRECO_APITO
	apito_esquina.disabled = ApitoDaEsquina.comprada or Grana.grana < ApitoDaEsquina.PRECO_APITO
	apito_esquina.pressed.connect(func() -> void:
		ApitoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(apito_esquina)
	var brasa_esquina := Button.new()
	brasa_esquina.text = "BRASA DA ESQUINA (R$ %d) — venda tremida rende +R$11 do alívio da brasa acesa" % BrasaDaEsquina.PRECO_BRASA
	brasa_esquina.disabled = BrasaDaEsquina.comprada or Grana.grana < BrasaDaEsquina.PRECO_BRASA
	brasa_esquina.pressed.connect(func() -> void:
		BrasaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(brasa_esquina)
	var cinzeiro_esquina := Button.new()
	cinzeiro_esquina.text = "CINZEIRO DA ESQUINA (R$ %d) — venda tremida rende +R$12 do desconto da paz na quadra" % CinzeiroDaEsquina.PRECO_CINZEIRO
	cinzeiro_esquina.disabled = CinzeiroDaEsquina.comprada or Grana.grana < CinzeiroDaEsquina.PRECO_CINZEIRO
	cinzeiro_esquina.pressed.connect(func() -> void:
		CinzeiroDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(cinzeiro_esquina)
	var difusor_quadra := Button.new()
	difusor_quadra.text = "DIFUSOR DA QUADRA (R$ %d) — venda tremida rende +R$11 do desconto da vizinhança calma" % DifusorDaQuadra.PRECO_DIFUSOR
	difusor_quadra.disabled = DifusorDaQuadra.comprada or Grana.grana < DifusorDaQuadra.PRECO_DIFUSOR
	difusor_quadra.pressed.connect(func() -> void:
		DifusorDaQuadra.comprar()
		_atualizar())
	_acoes.add_child(difusor_quadra)
	var brisa_escava := Button.new()
	brisa_escava.text = "BRISA DA ESCAVA (R$ %d) — cada escavada certa do quintal rende +1 brisa" % BrisaDaEscava.PRECO_PA
	brisa_escava.disabled = BrisaDaEscava.comprada or Grana.grana < BrisaDaEscava.PRECO_PA
	brisa_escava.pressed.connect(func() -> void:
		BrisaDaEscava.comprar()
		_atualizar())
	_acoes.add_child(brisa_escava)
	var ficha_segunda := Button.new()
	ficha_segunda.text = "FICHA DA SEGUNDA (R$ %d) — a virada do amuleto paga +R$25 extra" % FichaDaSegunda.PRECO_FICHA
	ficha_segunda.disabled = FichaDaSegunda.comprada or Grana.grana < FichaDaSegunda.PRECO_FICHA
	ficha_segunda.pressed.connect(func() -> void:
		FichaDaSegunda.comprar()
		_atualizar())
	_acoes.add_child(ficha_segunda)
	var chaleira_vip := Button.new()
	chaleira_vip.text = "CHALEIRA DA DONA SOL (R$ %d) — cada entrega no VIP paga +R$18 de chá" % ChaleiraDaDonaSol.PRECO_CHALEIRA
	chaleira_vip.disabled = ChaleiraDaDonaSol.comprada or Grana.grana < ChaleiraDaDonaSol.PRECO_CHALEIRA
	chaleira_vip.pressed.connect(func() -> void:
		ChaleiraDaDonaSol.comprar()
		_atualizar())
	_acoes.add_child(chaleira_vip)
	var carimbo_chefao := Button.new()
	carimbo_chefao.text = "CARIMBO DO CHEFAO (R$ %d) — contrato com folga no prazo paga +R$30 extra" % CarimboDoChefao.PRECO_CARIMBO
	carimbo_chefao.disabled = CarimboDoChefao.comprada or Grana.grana < CarimboDoChefao.PRECO_CARIMBO
	carimbo_chefao.pressed.connect(func() -> void:
		CarimboDoChefao.comprar()
		_atualizar())
	_acoes.add_child(carimbo_chefao)
	var peso_calibracao := Button.new()
	peso_calibracao.text = "PESO DE CALIBRACAO (R$ %d) — balança calibrada: cada venda na esquina paga +5%%" % PesoDeCalibracao.PRECO_PESO
	peso_calibracao.disabled = PesoDeCalibracao.comprada or Grana.grana < PesoDeCalibracao.PRECO_PESO
	peso_calibracao.pressed.connect(func() -> void:
		PesoDeCalibracao.comprar()
		_atualizar())
	_acoes.add_child(peso_calibracao)
	var canudo_sol := Button.new()
	canudo_sol.text = "CANUDO DO SOL (R$ %d) — gelada vendida de dia paga +R$8" % CanudoDoSol.PRECO_CANUDO
	canudo_sol.disabled = CanudoDoSol.comprada or Grana.grana < CanudoDoSol.PRECO_CANUDO
	canudo_sol.pressed.connect(func() -> void:
		CanudoDoSol.comprar()
		_atualizar())
	_acoes.add_child(canudo_sol)
	var pulseira_set := Button.new()
	pulseira_set.text = "PULSEIRA DO SET (R$ %d) — venda aprovada no baile paga +R$12 de cortesia" % PulseiraDoSet.PRECO_PULSEIRA
	pulseira_set.disabled = PulseiraDoSet.comprada or Grana.grana < PulseiraDoSet.PRECO_PULSEIRA
	pulseira_set.pressed.connect(func() -> void:
		PulseiraDoSet.comprar()
		_atualizar())
	_acoes.add_child(pulseira_set)
	var sirene_ronda := Button.new()
	sirene_ronda.text = "SIRENE DA RONDA (R$ %d) — venda durante o rush paga +R$10 de taxa de pressa" % SireneDaRonda.PRECO_SIRENE
	sirene_ronda.disabled = SireneDaRonda.comprada or Grana.grana < SireneDaRonda.PRECO_SIRENE
	sirene_ronda.pressed.connect(func() -> void:
		SireneDaRonda.comprar()
		_atualizar())
	_acoes.add_child(sirene_ronda)
	var fardamento_troco := Button.new()
	fardamento_troco.text = "FARDAMENTO DO TROCO (R$ %d) — cada venda passiva do ponto paga +R$12 de caixinha" % FardamentoDoTroco.PRECO_FARDA
	fardamento_troco.disabled = FardamentoDoTroco.comprada or Grana.grana < FardamentoDoTroco.PRECO_FARDA
	fardamento_troco.pressed.connect(func() -> void:
		FardamentoDoTroco.comprar()
		_atualizar())
	_acoes.add_child(fardamento_troco)
	var cupom_corrida := Button.new()
	cupom_corrida.text = "CUPOM DA CORRIDA (R$ %d) — cada corrida de taxi devolve +R$5 de troco" % CupomDaCorrida.PRECO_CUPOM
	cupom_corrida.disabled = CupomDaCorrida.comprada or Grana.grana < CupomDaCorrida.PRECO_CUPOM
	cupom_corrida.pressed.connect(func() -> void:
		CupomDaCorrida.comprar()
		_atualizar())
	_acoes.add_child(cupom_corrida)
	var cadeado_fiado := Button.new()
	cadeado_fiado.text = "CADEADO DO FIADO (R$ %d) — a cobrança do agiota sobe o Calor em 8.0 em vez de 15.0" % CadeadoDoFiado.PRECO_CADEADO
	cadeado_fiado.disabled = CadeadoDoFiado.comprada or Grana.grana < CadeadoDoFiado.PRECO_CADEADO
	cadeado_fiado.pressed.connect(func() -> void:
		CadeadoDoFiado.comprar()
		_atualizar())
	_acoes.add_child(cadeado_fiado)
	var cesta_feira := Button.new()
	cesta_feira.text = "CESTA DA FEIRA (R$ %d) — cada semente do mercado vem com +1 de brinde" % CestaDaFeira.PRECO_CESTA
	cesta_feira.disabled = CestaDaFeira.comprada or Grana.grana < CestaDaFeira.PRECO_CESTA
	cesta_feira.pressed.connect(func() -> void:
		CestaDaFeira.comprar()
		_atualizar())
	_acoes.add_child(cesta_feira)
	var calha_telhado := Button.new()
	calha_telhado.text = "CALHA DO TELHADO (R$ %d) — durante a chuva o Calor esfria 50%% a mais por cima do dobro" % CalhaDoTelhado.PRECO_CALHA
	calha_telhado.disabled = CalhaDoTelhado.comprada or Grana.grana < CalhaDoTelhado.PRECO_CALHA
	calha_telhado.pressed.connect(func() -> void:
		CalhaDoTelhado.comprar()
		_atualizar())
	_acoes.add_child(calha_telhado)
	var aperto_mao := Button.new()
	aperto_mao.text = "APERTO DE MÃO (R$ %d) — na aliança do Comendador, cada contrato cumprido paga +R$40 de gorjeta" % ApertoDeMao.PRECO_APERTO
	aperto_mao.disabled = ApertoDeMao.comprada or Grana.grana < ApertoDeMao.PRECO_APERTO
	aperto_mao.pressed.connect(func() -> void:
		ApertoDeMao.comprar()
		_atualizar())
	_acoes.add_child(aperto_mao)
	var taca_encore := Button.new()
	taca_encore.text = "TAÇA DO ENCORE (R$ %d) — cada venda aprovada no baile paga +R$15 de bis" % TacaDoEncore.PRECO_TACA
	taca_encore.disabled = TacaDoEncore.comprada or Grana.grana < TacaDoEncore.PRECO_TACA
	taca_encore.pressed.connect(func() -> void:
		TacaDoEncore.comprar()
		_atualizar())
	_acoes.add_child(taca_encore)
	var bandeira_taxi := Button.new()
	bandeira_taxi.text = "BANDEIRA DO TAXI (R$ %d) — de madrugada, cada corrida devolve +R$6 de desconto" % BandeiraDoTaxi.PRECO_BAND
	bandeira_taxi.disabled = BandeiraDoTaxi.comprada or Grana.grana < BandeiraDoTaxi.PRECO_BAND
	bandeira_taxi.pressed.connect(func() -> void:
		BandeiraDoTaxi.comprar()
		_atualizar())
	_acoes.add_child(bandeira_taxi)
	var copa_vip := Button.new()
	copa_vip.text = "COPA DA DONA (R$ %d) — cada entrega no VIP paga +R$10 de brindinho" % CopaDaDona.PRECO_COPA
	copa_vip.disabled = CopaDaDona.comprada or Grana.grana < CopaDaDona.PRECO_COPA
	copa_vip.pressed.connect(func() -> void:
		CopaDaDona.comprar()
		_atualizar())
	_acoes.add_child(copa_vip)
	var panela_gelada := Button.new()
	panela_gelada.text = "PANELA DA GELADA (R$ %d) — cada gelada vendida rende +R$12 de gorjeta" % PanelaDaGelada.PRECO_PANELA
	panela_gelada.disabled = PanelaDaGelada.comprada or Grana.grana < PanelaDaGelada.PRECO_PANELA
	panela_gelada.pressed.connect(func() -> void:
		PanelaDaGelada.comprar()
		_atualizar())
	_acoes.add_child(panela_gelada)
	var relogio_fiado := Button.new()
	relogio_fiado.text = "RELÓGIO DO FIADO (R$ %d) — cada cobrança do agiota devolve +R$15 do penhor" % RelogioDoFiado.PRECO_RELOGIO
	relogio_fiado.disabled = RelogioDoFiado.comprada or Grana.grana < RelogioDoFiado.PRECO_RELOGIO
	relogio_fiado.pressed.connect(func() -> void:
		RelogioDoFiado.comprar()
		_atualizar())
	_acoes.add_child(relogio_fiado)
	var caixa_ponto := Button.new()
	caixa_ponto.text = "CAIXINHA DO PONTO (R$ %d) — cada venda passiva do ponto rende +R$9 de gorjeta" % CaixinhaDoPonto.PRECO_CAIXA
	caixa_ponto.disabled = CaixinhaDoPonto.comprada or Grana.grana < CaixinhaDoPonto.PRECO_CAIXA
	caixa_ponto.pressed.connect(func() -> void:
		CaixinhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(caixa_ponto)
	var atacarejo := Button.new()
	atacarejo.text = "ATACAREJO DO DEDE (R$ %d) — cada semente do mercado sai 15%% mais barata" % AtacarejoDoDede.PRECO_ATA
	atacarejo.disabled = AtacarejoDoDede.comprada or Grana.grana < AtacarejoDoDede.PRECO_ATA
	atacarejo.pressed.connect(func() -> void:
		AtacarejoDoDede.comprar()
		_atualizar())
	_acoes.add_child(atacarejo)
	var placa_esquina := Button.new()
	placa_esquina.text = "PLACA DA ESQUINA (R$ %d) — cada venda aprovada na esquina paga +R$11 de meia-boca" % PlacaDaEsquina.PRECO_PLACA
	placa_esquina.disabled = PlacaDaEsquina.comprada or Grana.grana < PlacaDaEsquina.PRECO_PLACA
	placa_esquina.pressed.connect(func() -> void:
		PlacaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(placa_esquina)
	var fundo_cofre := Button.new()
	fundo_cofre.text = "FUNDO DO COFRE (R$ %d) — cada saque do cofre devolve 2%% pra carteira" % FundoDoCofre.PRECO_FUNDO
	fundo_cofre.disabled = FundoDoCofre.comprada or Grana.grana < FundoDoCofre.PRECO_FUNDO
	fundo_cofre.pressed.connect(func() -> void:
		FundoDoCofre.comprar()
		_atualizar())
	_acoes.add_child(fundo_cofre)
	var carrinho_laranja := Button.new()
	carrinho_laranja.text = "CARRINHO DO LARANJA (R$ %d) — cada bico de laranja rende +R$14 de frete" % CarrinhoDoLaranja.PRECO_CARRINHO
	carrinho_laranja.disabled = CarrinhoDoLaranja.comprada or Grana.grana < CarrinhoDoLaranja.PRECO_CARRINHO
	carrinho_laranja.pressed.connect(func() -> void:
		CarrinhoDoLaranja.comprar()
		_atualizar())
	_acoes.add_child(carrinho_laranja)
	var balde_lavagem := Button.new()
	balde_lavagem.text = "BALDE DA LAVAGEM (R$ %d) — cada lavagem de grana suja devolve +R$10 de bônus" % BaldeDaLavagem.PRECO_BALDE
	balde_lavagem.disabled = BaldeDaLavagem.comprada or Grana.grana < BaldeDaLavagem.PRECO_BALDE
	balde_lavagem.pressed.connect(func() -> void:
		BaldeDaLavagem.comprar()
		_atualizar())
	_acoes.add_child(balde_lavagem)
	var escudo_blitz := Button.new()
	escudo_blitz.text = "ESCUDO DA BLITZ (R$ %d) — quando a blitz começa, o Calor sobe 6 pontos a menos" % EscudoDaBlitz.PRECO_ESCUDO
	escudo_blitz.disabled = EscudoDaBlitz.comprada or Grana.grana < EscudoDaBlitz.PRECO_ESCUDO
	escudo_blitz.pressed.connect(func() -> void:
		EscudoDaBlitz.comprar()
		_atualizar())
	_acoes.add_child(escudo_blitz)
	var cracha_vendedor := Button.new()
	cracha_vendedor.text = "CRACHÁ DO VENDEDOR (R$ %d) — a venda passiva do ponto sai 10%% mais rápido" % CrachaDoVendedor.PRECO_CRACHA
	cracha_vendedor.disabled = CrachaDoVendedor.comprada or Grana.grana < CrachaDoVendedor.PRECO_CRACHA
	cracha_vendedor.pressed.connect(func() -> void:
		CrachaDoVendedor.comprar()
		_atualizar())
	_acoes.add_child(cracha_vendedor)
	var boleto_acordo := Button.new()
	boleto_acordo.text = "BOLETO DO ACORDO (R$ %d) — pagar o fiado em dia devolve +R$18 de troco" % BoletoDoAcordo.PRECO_BOLETO
	boleto_acordo.disabled = BoletoDoAcordo.comprada or Grana.grana < BoletoDoAcordo.PRECO_BOLETO
	boleto_acordo.pressed.connect(func() -> void:
		BoletoDoAcordo.comprar()
		_atualizar())
	_acoes.add_child(boleto_acordo)
	var tarifa_portaria := Button.new()
	tarifa_portaria.text = "TARIFA DA PORTARIA (R$ %d) — cada entrega no VIP paga +R$8 de gorjeta" % TarifaDaPortaria.PRECO_TARIFA
	tarifa_portaria.disabled = TarifaDaPortaria.comprada or Grana.grana < TarifaDaPortaria.PRECO_TARIFA
	tarifa_portaria.pressed.connect(func() -> void:
		TarifaDaPortaria.comprar()
		_atualizar())
	_acoes.add_child(tarifa_portaria)
	var isqueiro_baile := Button.new()
	isqueiro_baile.text = "ISQUEIRO DO BAILE (R$ %d) — venda reprovada no baile paga +R$12 de caixinha" % IsqueiroDoBaile.PRECO_ISQUEIRO
	isqueiro_baile.disabled = IsqueiroDoBaile.comprada or Grana.grana < IsqueiroDoBaile.PRECO_ISQUEIRO
	isqueiro_baile.pressed.connect(func() -> void:
		IsqueiroDoBaile.comprar()
		_atualizar())
	_acoes.add_child(isqueiro_baile)
	var cartela_motorista := Button.new()
	cartela_motorista.text = "CARTELA DO MOTORISTA (R$ %d) — a cada 4 corridas, a próxima sai de graça" % CartelaDoMotorista.PRECO_CARTELA
	cartela_motorista.disabled = CartelaDoMotorista.comprada or Grana.grana < CartelaDoMotorista.PRECO_CARTELA
	cartela_motorista.pressed.connect(func() -> void:
		CartelaDoMotorista.comprar()
		_atualizar())
	_acoes.add_child(cartela_motorista)
	var moedinha_carteira := Button.new()
	moedinha_carteira.text = "MOEDINHA DA CARTEIRA (R$ %d) — cada venda na esquina rende +R$7 de troco" % MoedinhaDaCarteira.PRECO_MOEDINHA
	moedinha_carteira.disabled = MoedinhaDaCarteira.comprada or Grana.grana < MoedinhaDaCarteira.PRECO_MOEDINHA
	moedinha_carteira.pressed.connect(func() -> void:
		MoedinhaDaCarteira.comprar()
		_atualizar())
	_acoes.add_child(moedinha_carteira)
	var tampa_caixa_som := Button.new()
	tampa_caixa_som.text = "TAMPA DA CAIXA DE SOM (R$ %d) — instalar o som da garagem devolve +R$25 de bônus" % TampaDaCaixaSom.PRECO_TAMPA
	tampa_caixa_som.disabled = TampaDaCaixaSom.comprada or Grana.grana < TampaDaCaixaSom.PRECO_TAMPA
	tampa_caixa_som.pressed.connect(func() -> void:
		TampaDaCaixaSom.comprar()
		_atualizar())
	_acoes.add_child(tampa_caixa_som)
	var luva_cofre := Button.new()
	luva_cofre.text = "LUVA DO COFRE (R$ %d) — cada guardada no cofre rende +R$5 de troquinho" % LuvaDoCofre.PRECO_LUVA
	luva_cofre.disabled = LuvaDoCofre.comprada or Grana.grana < LuvaDoCofre.PRECO_LUVA
	luva_cofre.pressed.connect(func() -> void:
		LuvaDoCofre.comprar()
		_atualizar())
	_acoes.add_child(luva_cofre)
	var gelo_rosca := Button.new()
	gelo_rosca.text = "GELO DA ROSCA (R$ %d) — cada gelada vendida rende +R$9 de gorjeta do padeiro" % GeloDaRosca.PRECO_GELO
	gelo_rosca.disabled = GeloDaRosca.comprada or Grana.grana < GeloDaRosca.PRECO_GELO
	gelo_rosca.pressed.connect(func() -> void:
		GeloDaRosca.comprar()
		_atualizar())
	_acoes.add_child(gelo_rosca)
	var gaveta_chefe := Button.new()
	gaveta_chefe.text = "GAVETA DO CHEFE (R$ %d) — cada contrato cumprido rende +R$22 de gratidão" % GavetaDoChefe.PRECO_GAVETA
	gaveta_chefe.disabled = GavetaDoChefe.comprada or Grana.grana < GavetaDoChefe.PRECO_GAVETA
	gaveta_chefe.pressed.connect(func() -> void:
		GavetaDoChefe.comprar()
		_atualizar())
	_acoes.add_child(gaveta_chefe)
	var gibao_fazendeiro := Button.new()
	gibao_fazendeiro.text = "GIBÃO DO FAZENDEIRO (R$ %d) — encomenda da roça entregue paga +R$30 de caixinha" % GibaoDoFazendeiro.PRECO_GIBAO
	gibao_fazendeiro.disabled = GibaoDoFazendeiro.comprada or Grana.grana < GibaoDoFazendeiro.PRECO_GIBAO
	gibao_fazendeiro.pressed.connect(func() -> void:
		GibaoDoFazendeiro.comprar()
		_atualizar())
	_acoes.add_child(gibao_fazendeiro)
	var capote_caminhao := Button.new()
	capote_caminhao.text = "CAPOTE DO CAMINHÃO (R$ %d) — encomenda da roça entregue paga +R$11 da caixinha da carga seca" % CapoteDoCaminhao.PRECO_CAPOTE
	capote_caminhao.disabled = CapoteDoCaminhao.comprada or Grana.grana < CapoteDoCaminhao.PRECO_CAPOTE
	capote_caminhao.pressed.connect(func() -> void:
		CapoteDoCaminhao.comprar()
		_atualizar())
	_acoes.add_child(capote_caminhao)
	var chapeu_colono := Button.new()
	chapeu_colono.text = "CHAPÉU DO COLONO (R$ %d) — cada semente do mercado devolve +R$1 de troquinho" % ChapeuDoColono.PRECO_CHAPEU
	chapeu_colono.disabled = ChapeuDoColono.comprada or Grana.grana < ChapeuDoColono.PRECO_CHAPEU
	chapeu_colono.pressed.connect(func() -> void:
		ChapeuDoColono.comprar()
		_atualizar())
	_acoes.add_child(chapeu_colono)
	var fardo_faxineiro := Button.new()
	fardo_faxineiro.text = "FARDO DO FAXINEIRO (R$ %d) — faxina aprovada paga +R$10 de gorjeta" % FardoDoFaxineiro.PRECO_FARDO
	fardo_faxineiro.disabled = FardoDoFaxineiro.comprada or Grana.grana < FardoDoFaxineiro.PRECO_FARDO
	fardo_faxineiro.pressed.connect(func() -> void:
		FardoDoFaxineiro.comprar()
		_atualizar())
	_acoes.add_child(fardo_faxineiro)
	var guarda_chuva := Button.new()
	guarda_chuva.text = "GUARDA-CHUVA DA QUEBRADA (R$ %d) — vendendo na chuva paga +R$15 por venda" % GuardaChuvaDaQuebrada.PRECO_GUARDA_CHUVA
	guarda_chuva.disabled = GuardaChuvaDaQuebrada.comprada or Grana.grana < GuardaChuvaDaQuebrada.PRECO_GUARDA_CHUVA
	guarda_chuva.pressed.connect(func() -> void:
		GuardaChuvaDaQuebrada.comprar()
		_atualizar())
	_acoes.add_child(guarda_chuva)
	var viseira_taxista := Button.new()
	viseira_taxista.text = "VISEIRA DO TAXISTA (R$ %d) — cada corrida rende +R$6 de gorjeta" % ViseiraDoTaxista.PRECO_VISEIRA
	viseira_taxista.disabled = ViseiraDoTaxista.comprada or Grana.grana < ViseiraDoTaxista.PRECO_VISEIRA
	viseira_taxista.pressed.connect(func() -> void:
		ViseiraDoTaxista.comprar()
		_atualizar())
	_acoes.add_child(viseira_taxista)
	var cuia_saque := Button.new()
	cuia_saque.text = "CUIA DO SAQUE (R$ %d) — cada saque do cofre devolve +R$4 de troco" % CuiaDoSaque.PRECO_CUIA
	cuia_saque.disabled = CuiaDoSaque.comprada or Grana.grana < CuiaDoSaque.PRECO_CUIA
	cuia_saque.pressed.connect(func() -> void:
		CuiaDoSaque.comprar()
		_atualizar())
	_acoes.add_child(cuia_saque)
	var gaita_rush := Button.new()
	gaita_rush.text = "GAITA DO RUSH (R$ %d) — vendendo no rush rende +R$12 de dedilhado" % GaitaDoRush.PRECO_GAITA
	gaita_rush.disabled = GaitaDoRush.comprada or Grana.grana < GaitaDoRush.PRECO_GAITA
	gaita_rush.pressed.connect(func() -> void:
		GaitaDoRush.comprar()
		_atualizar())
	_acoes.add_child(gaita_rush)
	var borracha_fiado := Button.new()
	borracha_fiado.text = "BORRACHA DO FIADO (R$ %d) — a cobrança apaga R$20 da dívida em atraso" % BorrachaDoFiado.PRECO_BORRACHA
	borracha_fiado.disabled = BorrachaDoFiado.comprada or Grana.grana < BorrachaDoFiado.PRECO_BORRACHA
	borracha_fiado.pressed.connect(func() -> void:
		BorrachaDoFiado.comprar()
		_atualizar())
	_acoes.add_child(borracha_fiado)
	var caneta_chefao := Button.new()
	caneta_chefao.text = "CANETA DO CHEFÃO (R$ %d) — cada contrato cumprido rende +R$18 de bônus" % CanetaDoChefao.PRECO_CANETA
	caneta_chefao.disabled = CanetaDoChefao.comprada or Grana.grana < CanetaDoChefao.PRECO_CANETA
	caneta_chefao.pressed.connect(func() -> void:
		CanetaDoChefao.comprar()
		_atualizar())
	_acoes.add_child(caneta_chefao)
	var cooler_portatil := Button.new()
	cooler_portatil.text = "COOLER PORTÁTIL (R$ %d) — cada gelada vendida rende +R$8 de caixinha" % CoolerPortatil.PRECO_COOLER
	cooler_portatil.disabled = CoolerPortatil.comprada or Grana.grana < CoolerPortatil.PRECO_COOLER
	cooler_portatil.pressed.connect(func() -> void:
		CoolerPortatil.comprar()
		_atualizar())
	_acoes.add_child(cooler_portatil)
	var flores_dona := Button.new()
	flores_dona.text = "FLORES DA DONA SOL (R$ %d) — cada entrega no prédio rende +R$6 de caixinha" % FloresDaDonaSol.PRECO_FLORES
	flores_dona.disabled = FloresDaDonaSol.comprada or Grana.grana < FloresDaDonaSol.PRECO_FLORES
	flores_dona.pressed.connect(func() -> void:
		FloresDaDonaSol.comprar()
		_atualizar())
	_acoes.add_child(flores_dona)
	var pulseira_aniversario := Button.new()
	pulseira_aniversario.text = "PULSEIRA DO ANIVERSÁRIO (R$ %d) — venda fechada no baile rende +R$10 de cortejo" % PulseiraDoAniversario.PRECO_PULSEIRA
	pulseira_aniversario.disabled = PulseiraDoAniversario.comprada or Grana.grana < PulseiraDoAniversario.PRECO_PULSEIRA
	pulseira_aniversario.pressed.connect(func() -> void:
		PulseiraDoAniversario.comprar()
		_atualizar())
	_acoes.add_child(pulseira_aniversario)
	var estrada_roca := Button.new()
	estrada_roca.text = "ESTRADA DA ROÇA (R$ %d) — encomenda da roça entregue rende +R$15 de frete" % EstradaDaRoca.PRECO_ESTRADA
	estrada_roca.disabled = EstradaDaRoca.comprada or Grana.grana < EstradaDaRoca.PRECO_ESTRADA
	estrada_roca.pressed.connect(func() -> void:
		EstradaDaRoca.comprar()
		_atualizar())
	_acoes.add_child(estrada_roca)
	var calota_sedan := Button.new()
	calota_sedan.text = "CALOTA DO SEDAN (R$ %d) — comprar o carro devolve +R$40 de rebate" % CalotaDoSedan.PRECO_CALOTA
	calota_sedan.disabled = CalotaDoSedan.comprada or Grana.grana < CalotaDoSedan.PRECO_CALOTA
	calota_sedan.pressed.connect(func() -> void:
		CalotaDoSedan.comprar()
		_atualizar())
	_acoes.add_child(calota_sedan)
	var assoalho_garagem := Button.new()
	assoalho_garagem.text = "ASSOALHO DA GARAGEM (R$ %d) — comprar o carro rende +R$12 do desconto do borracheiro" % AssoalhoDaGaragem.PRECO_ASSOALHO
	assoalho_garagem.disabled = AssoalhoDaGaragem.comprada or Grana.grana < AssoalhoDaGaragem.PRECO_ASSOALHO
	assoalho_garagem.pressed.connect(func() -> void:
		AssoalhoDaGaragem.comprar()
		_atualizar())
	_acoes.add_child(assoalho_garagem)
	var vela_motor := Button.new()
	vela_motor.text = "VELA DO MOTOR (R$ %d) — melhorar o motor rende +R$11 da gorjeta do arranque redondo" % VelaDoMotor.PRECO_VELA
	vela_motor.disabled = VelaDoMotor.comprada or Grana.grana < VelaDoMotor.PRECO_VELA
	vela_motor.pressed.connect(func() -> void:
		VelaDoMotor.comprar()
		_atualizar())
	_acoes.add_child(vela_motor)
	var embreagem_nitro := Button.new()
	embreagem_nitro.text = "EMBREAGEM DO NITRO (R$ %d) — instalar o motor turbo devolve +R$35 de desconto" % EmbreagemDoNitro.PRECO_EMBREAGEM
	embreagem_nitro.disabled = EmbreagemDoNitro.comprada or Grana.grana < EmbreagemDoNitro.PRECO_EMBREAGEM
	embreagem_nitro.pressed.connect(func() -> void:
		EmbreagemDoNitro.comprar()
		_atualizar())
	_acoes.add_child(embreagem_nitro)
	var balaio_colheita := Button.new()
	balaio_colheita.text = "BALAIO DA COLHEITA (R$ %d) — colher no quintal rende +R$25 a mais" % BalaioDaColheita.PRECO_BALAIO
	balaio_colheita.disabled = BalaioDaColheita.comprada or Grana.grana < BalaioDaColheita.PRECO_BALAIO
	balaio_colheita.pressed.connect(func() -> void:
		BalaioDaColheita.comprar()
		_atualizar())
	_acoes.add_child(balaio_colheita)
	var passagem_bonde := Button.new()
	passagem_bonde.text = "PASSAGEM DO BONDE (R$ %d) — bico de cobrador aprovado paga +R$14 a mais" % PassagemDoBonde.PRECO_PASSAGEM
	passagem_bonde.disabled = PassagemDoBonde.comprada or Grana.grana < PassagemDoBonde.PRECO_PASSAGEM
	passagem_bonde.pressed.connect(func() -> void:
		PassagemDoBonde.comprar()
		_atualizar())
	_acoes.add_child(passagem_bonde)
	var rodinho_corredor := Button.new()
	rodinho_corredor.text = "RODINHO DO CORREDOR (R$ %d) — ronda de zelador aprovada paga +R$13 a mais" % RodinhoDoCorredor.PRECO_RODINHO
	rodinho_corredor.disabled = RodinhoDoCorredor.comprada or Grana.grana < RodinhoDoCorredor.PRECO_RODINHO
	rodinho_corredor.pressed.connect(func() -> void:
		RodinhoDoCorredor.comprar()
		_atualizar())
	_acoes.add_child(rodinho_corredor)
	var guarita_boqueira := Button.new()
	guarita_boqueira.text = "GUARITA DA BOQUEIRA (R$ %d) — bico de laranja aprovado rende +R$16 de gorjeta" % GuaritaDaBoqueira.PRECO_GUARITA
	guarita_boqueira.disabled = GuaritaDaBoqueira.comprada or Grana.grana < GuaritaDaBoqueira.PRECO_GUARITA
	guarita_boqueira.pressed.connect(func() -> void:
		GuaritaDaBoqueira.comprar()
		_atualizar())
	_acoes.add_child(guarita_boqueira)
	var chip_cartao := Button.new()
	chip_cartao.text = "CHIP DO CARTAO (R$ %d) — bico de cartão aprovado rende +R$18 de gorjeta" % ChipDoCartao.PRECO_CHIP
	chip_cartao.disabled = ChipDoCartao.comprada or Grana.grana < ChipDoCartao.PRECO_CHIP
	chip_cartao.pressed.connect(func() -> void:
		ChipDoCartao.comprar()
		_atualizar())
	_acoes.add_child(chip_cartao)
	var peneira_lavagem := Button.new()
	peneira_lavagem.text = "PENEIRA DA LAVAGEM (R$ %d) — lavar a grana deixa +R$22 de sobra" % PeneiraDaLavagem.PRECO_PENEIRA
	peneira_lavagem.disabled = PeneiraDaLavagem.comprada or Grana.grana < PeneiraDaLavagem.PRECO_PENEIRA
	peneira_lavagem.pressed.connect(func() -> void:
		PeneiraDaLavagem.comprar()
		_atualizar())
	_acoes.add_child(peneira_lavagem)
	var mapa_taxista := Button.new()
	mapa_taxista.text = "MAPA DO TAXISTA (R$ %d) — cada corrida rende +R$9 de atalho" % MapaDoTaxista.PRECO_MAPA
	mapa_taxista.disabled = MapaDoTaxista.comprada or Grana.grana < MapaDoTaxista.PRECO_MAPA
	mapa_taxista.pressed.connect(func() -> void:
		MapaDoTaxista.comprar()
		_atualizar())
	_acoes.add_child(mapa_taxista)
	var gaveta_banca := Button.new()
	gaveta_banca.text = "GAVETA DA BANCA (R$ %d) — cada venda da rua deixa +R$11 de troco" % GavetaDaBanca.PRECO_GAVETA
	gaveta_banca.disabled = GavetaDaBanca.comprada or Grana.grana < GavetaDaBanca.PRECO_GAVETA
	gaveta_banca.pressed.connect(func() -> void:
		GavetaDaBanca.comprar()
		_atualizar())
	_acoes.add_child(gaveta_banca)
	var caneca_pixote := Button.new()
	caneca_pixote.text = "CANECA DO PIXOTE (R$ %d) — cada óleo vendido no bar deixa +R$5 de gorjeta" % CanecaDoPixote.PRECO_CANECA
	caneca_pixote.disabled = CanecaDoPixote.comprada or Grana.grana < CanecaDoPixote.PRECO_CANECA
	caneca_pixote.pressed.connect(func() -> void:
		CanecaDoPixote.comprar()
		_atualizar())
	_acoes.add_child(caneca_pixote)
	var ventilador_adega := Button.new()
	ventilador_adega.text = "VENTILADOR DA ADEGA (R$ %d) — cada gelada vendida rende +R$7 de gorjeta" % VentiladorDaAdega.PRECO_VENTILADOR
	ventilador_adega.disabled = VentiladorDaAdega.comprada or Grana.grana < VentiladorDaAdega.PRECO_VENTILADOR
	ventilador_adega.pressed.connect(func() -> void:
		VentiladorDaAdega.comprar()
		_atualizar())
	_acoes.add_child(ventilador_adega)
	var toldo_esquina := Button.new()
	toldo_esquina.text = "TOLDO DA ESQUINA (R$ %d) — venda aprovada rende +R$10 de gorjeta na sombra" % ToldoDaEsquina.PRECO_TOLDO
	toldo_esquina.disabled = ToldoDaEsquina.comprada or Grana.grana < ToldoDaEsquina.PRECO_TOLDO
	toldo_esquina.pressed.connect(func() -> void:
		ToldoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(toldo_esquina)
	var caixa_fiado := Button.new()
	caixa_fiado.text = "CAIXA DO FIADO (R$ %d) — cobrança em atraso apaga +R$15 da dívida" % CaixaDoFiado.PRECO_CAIXA
	caixa_fiado.disabled = CaixaDoFiado.comprada or Grana.grana < CaixaDoFiado.PRECO_CAIXA
	caixa_fiado.pressed.connect(func() -> void:
		CaixaDoFiado.comprar()
		_atualizar())
	_acoes.add_child(caixa_fiado)
	var gibi_fiado := Button.new()
	gibi_fiado.text = "GIBI DO FIADO (R$ %d) — cobrança em atraso baixa +R$18 da dívida" % GibiDoFiado.PRECO_GIBI
	gibi_fiado.disabled = GibiDoFiado.comprada or Grana.grana < GibiDoFiado.PRECO_GIBI
	gibi_fiado.pressed.connect(func() -> void:
		GibiDoFiado.comprar()
		_atualizar())
	_acoes.add_child(gibi_fiado)
	var corrente_baile := Button.new()
	corrente_baile.text = "CORRENTE DO BAILE (R$ %d) — venda aprovada rende +R$12 de gorjeta dos coro" % CorrenteDoBaile.PRECO_CORRENTE
	corrente_baile.disabled = CorrenteDoBaile.comprada or Grana.grana < CorrenteDoBaile.PRECO_CORRENTE
	corrente_baile.pressed.connect(func() -> void:
		CorrenteDoBaile.comprar()
		_atualizar())
	_acoes.add_child(corrente_baile)
	var bandeija_dona := Button.new()
	bandeija_dona.text = "BANDEIJA DA DONA (R$ %d) — entrega da Dona Sol rende +R$13 de gorjeta" % BandeijaDaDona.PRECO_BANDEIJA
	bandeija_dona.disabled = BandeijaDaDona.comprada or Grana.grana < BandeijaDaDona.PRECO_BANDEIJA
	bandeija_dona.pressed.connect(func() -> void:
		BandeijaDaDona.comprar()
		_atualizar())
	_acoes.add_child(bandeija_dona)
	var sacola_feira := Button.new()
	sacola_feira.text = "SACOLA DA FEIRA (R$ %d) — cada semente devolve +R$8 no caixa" % SacolaDaFeira.PRECO_SACOLA
	sacola_feira.disabled = SacolaDaFeira.comprada or Grana.grana < SacolaDaFeira.PRECO_SACOLA
	sacola_feira.pressed.connect(func() -> void:
		SacolaDaFeira.comprar()
		_atualizar())
	_acoes.add_child(sacola_feira)
	var antena_taxi := Button.new()
	antena_taxi.text = "ANTENA DO TAXI (R$ %d) — cada corrida rende +R$7 de gorjeta do som" % AntenaDoTaxi.PRECO_ANTENA
	antena_taxi.disabled = AntenaDoTaxi.comprada or Grana.grana < AntenaDoTaxi.PRECO_ANTENA
	antena_taxi.pressed.connect(func() -> void:
		AntenaDoTaxi.comprar()
		_atualizar())
	_acoes.add_child(antena_taxi)
	var capota_som := Button.new()
	capota_som.text = "CAPOTA DO SOM (R$ %d) — instalar o som rende +R$18 de gratidão" % CapotaDoSom.PRECO_CAPOTA
	capota_som.disabled = CapotaDoSom.comprada or Grana.grana < CapotaDoSom.PRECO_CAPOTA
	capota_som.pressed.connect(func() -> void:
		CapotaDoSom.comprar()
		_atualizar())
	_acoes.add_child(capota_som)
	var cortina_bar := Button.new()
	cortina_bar.text = "CORTINA DO BAR (R$ %d) — cada óleo no bar rende +R$6 de gorjeta" % CortinaDoBar.PRECO_CORTINA
	cortina_bar.disabled = CortinaDoBar.comprada or Grana.grana < CortinaDoBar.PRECO_CORTINA
	cortina_bar.pressed.connect(func() -> void:
		CortinaDoBar.comprar()
		_atualizar())
	_acoes.add_child(cortina_bar)
	var porta_adega := Button.new()
	porta_adega.text = "PORTA DA ADEGA (R$ %d) — cada pacote rende +R$9 de agradinho" % PortaDaAdega.PRECO_PORTA
	porta_adega.disabled = PortaDaAdega.comprada or Grana.grana < PortaDaAdega.PRECO_PORTA
	porta_adega.pressed.connect(func() -> void:
		PortaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(porta_adega)
	var carrinho_de_mao := Button.new()
	carrinho_de_mao.text = "CARRINHO DE MAO (R$ %d) — cada colheita rende +R$14 de gorjeta" % CarrinhoDeMao.PRECO_CARRINHO
	carrinho_de_mao.disabled = CarrinhoDeMao.comprada or Grana.grana < CarrinhoDeMao.PRECO_CARRINHO
	carrinho_de_mao.pressed.connect(func() -> void:
		CarrinhoDeMao.comprar()
		_atualizar())
	_acoes.add_child(carrinho_de_mao)
	var cacimba_ponto := Button.new()
	cacimba_ponto.text = "CACIMBA DO PONTO (R$ %d) — cada venda da rua rende +R$12 de gorjeta" % CacimbaDoPonto.PRECO_CACIMBA
	cacimba_ponto.disabled = CacimbaDoPonto.comprada or Grana.grana < CacimbaDoPonto.PRECO_CACIMBA
	cacimba_ponto.pressed.connect(func() -> void:
		CacimbaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(cacimba_ponto)
	var caixa_de_giz := Button.new()
	caixa_de_giz.text = "CAIXA DE GIZ (R$ %d) — cada oferta aprovada rende +R$11 de gorjeta" % CaixaDeGiz.PRECO_CAIXA
	caixa_de_giz.disabled = CaixaDeGiz.comprada or Grana.grana < CaixaDeGiz.PRECO_CAIXA
	caixa_de_giz.pressed.connect(func() -> void:
		CaixaDeGiz.comprar()
		_atualizar())
	_acoes.add_child(caixa_de_giz)
	var caderninho_veludo := Button.new()
	caderninho_veludo.text = "CADERNINHO DE VELUDO (R$ %d) — pagar o fiado rende +R$10 de caixinha" % CaderninhoDeVeludo.PRECO_CADERNINHO
	caderninho_veludo.disabled = CaderninhoDeVeludo.comprada or Grana.grana < CaderninhoDeVeludo.PRECO_CADERNINHO
	caderninho_veludo.pressed.connect(func() -> void:
		CaderninhoDeVeludo.comprar()
		_atualizar())
	_acoes.add_child(caderninho_veludo)
	var ventarola_quintal := Button.new()
	ventarola_quintal.text = "VENTAROLA DO QUINTAL (R$ %d) — cada rega rende +R$2 de brisa" % VentarolaDoQuintal.PRECO_VENTAROLA
	ventarola_quintal.disabled = VentarolaDoQuintal.comprada or Grana.grana < VentarolaDoQuintal.PRECO_VENTAROLA
	ventarola_quintal.pressed.connect(func() -> void:
		VentarolaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(ventarola_quintal)
	var sinuca_do_bar := Button.new()
	sinuca_do_bar.text = "SINUCA DO BAR (R$ %d) — cada venda de oleo rende +R$10 de aposta" % SinucaDoBar.PRECO_SINUCA
	sinuca_do_bar.disabled = SinucaDoBar.comprada or Grana.grana < SinucaDoBar.PRECO_SINUCA
	sinuca_do_bar.pressed.connect(func() -> void:
		SinucaDoBar.comprar()
		_atualizar())
	_acoes.add_child(sinuca_do_bar)
	var maquina_de_suco := Button.new()
	maquina_de_suco.text = "MAQUINA DE SUCO (R$ %d) — cada entrega rende +R$12 de copo" % MaquinaDeSuco.PRECO_MAQUINA
	maquina_de_suco.disabled = MaquinaDeSuco.comprada or Grana.grana < MaquinaDeSuco.PRECO_MAQUINA
	maquina_de_suco.pressed.connect(func() -> void:
		MaquinaDeSuco.comprar()
		_atualizar())
	_acoes.add_child(maquina_de_suco)
	var balanca_do_baile := Button.new()
	balanca_do_baile.text = "BALANCA DO BAILE (R$ %d) — cada venda aprovada rende +R$13 de troco" % BalancaDoBaile.PRECO_BALANCA
	balanca_do_baile.disabled = BalancaDoBaile.comprada or Grana.grana < BalancaDoBaile.PRECO_BALANCA
	balanca_do_baile.pressed.connect(func() -> void:
		BalancaDoBaile.comprar()
		_atualizar())
	_acoes.add_child(balanca_do_baile)
	var pedidos_da_radio := Button.new()
	pedidos_da_radio.text = "PEDIDOS DA RADIO (R$ %d) — cada corrida rende +R$7 de gorjeta" % PedidosDaRadio.PRECO_RADIO
	pedidos_da_radio.disabled = PedidosDaRadio.comprada or Grana.grana < PedidosDaRadio.PRECO_RADIO
	pedidos_da_radio.pressed.connect(func() -> void:
		PedidosDaRadio.comprar()
		_atualizar())
	_acoes.add_child(pedidos_da_radio)
	var prateleira_de_conservas := Button.new()
	prateleira_de_conservas.text = "PRATELEIRA DE CONSERVAS (R$ %d) — cada gelada rende +R$8 de pinguinha" % PrateleiraDeConservas.PRECO_PRATELEIRA
	prateleira_de_conservas.disabled = PrateleiraDeConservas.comprada or Grana.grana < PrateleiraDeConservas.PRECO_PRATELEIRA
	prateleira_de_conservas.pressed.connect(func() -> void:
		PrateleiraDeConservas.comprar()
		_atualizar())
	_acoes.add_child(prateleira_de_conservas)
	var caderno_do_caixa := Button.new()
	caderno_do_caixa.text = "CADERNO DO CAIXA (R$ %d) — cada semente rende +R$9 de troquinho" % CadernoDoCaixa.PRECO_CADERNO
	caderno_do_caixa.disabled = CadernoDoCaixa.comprada or Grana.grana < CadernoDoCaixa.PRECO_CADERNO
	caderno_do_caixa.pressed.connect(func() -> void:
		CadernoDoCaixa.comprar()
		_atualizar())
	_acoes.add_child(caderno_do_caixa)
	var carteira_de_couro := Button.new()
	carteira_de_couro.text = "CARTEIRA DE COURO (R$ %d) — cada oferta aprovada rende +R$12 de gorjeta" % CarteiraDeCouro.PRECO_CARTEIRA
	carteira_de_couro.disabled = CarteiraDeCouro.comprada or Grana.grana < CarteiraDeCouro.PRECO_CARTEIRA
	carteira_de_couro.pressed.connect(func() -> void:
		CarteiraDeCouro.comprar()
		_atualizar())
	_acoes.add_child(carteira_de_couro)
	var luminaria_do_ponto := Button.new()
	luminaria_do_ponto.text = "LUMINARIA DO PONTO (R$ %d) — cada venda da rua rende +R$9 de gorjeta" % LuminariaDoPonto.PRECO_LUMINARIA
	luminaria_do_ponto.disabled = LuminariaDoPonto.comprada or Grana.grana < LuminariaDoPonto.PRECO_LUMINARIA
	luminaria_do_ponto.pressed.connect(func() -> void:
		LuminariaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(luminaria_do_ponto)
	var caixa_de_fosforo := Button.new()
	caixa_de_fosforo.text = "CAIXA DE FOSFORO (R$ %d) — cada venda de oleo no baile rende +R$8 de palito" % CaixaDeFosforo.PRECO_CAIXINHA
	caixa_de_fosforo.disabled = CaixaDeFosforo.comprada or Grana.grana < CaixaDeFosforo.PRECO_CAIXINHA
	caixa_de_fosforo.pressed.connect(func() -> void:
		CaixaDeFosforo.comprar()
		_atualizar())
	_acoes.add_child(caixa_de_fosforo)
	var tampinha_do_fiado := Button.new()
	tampinha_do_fiado.text = "TAMPINHA DO FIADO (R$ %d) — cada pagamento de divida rende +R$8 de troquinho" % TampinhaDoFiado.PRECO_TAMPINHA
	tampinha_do_fiado.disabled = TampinhaDoFiado.comprada or Grana.grana < TampinhaDoFiado.PRECO_TAMPINHA
	tampinha_do_fiado.pressed.connect(func() -> void:
		TampinhaDoFiado.comprar()
		_atualizar())
	_acoes.add_child(tampinha_do_fiado)
	var cafe_da_garrafa := Button.new()
	cafe_da_garrafa.text = "CAFE DA GARRAFA (R$ %d) — cada evento que acaba rende +R$9 de troco" % CafeDaGarrafa.PRECO_GARRAFA_CAFE
	cafe_da_garrafa.disabled = CafeDaGarrafa.comprada or Grana.grana < CafeDaGarrafa.PRECO_GARRAFA_CAFE
	cafe_da_garrafa.pressed.connect(func() -> void:
		CafeDaGarrafa.comprar()
		_atualizar())
	_acoes.add_child(cafe_da_garrafa)
	var bandeirola_vizinho := Button.new()
	bandeirola_vizinho.text = "BANDEIROLA DO VIZINHO (R$ %d) — cada virada de temporada rende +R$11 de caixinha" % BandeirolaVizinho.PRECO_BANDEIROLA
	bandeirola_vizinho.disabled = BandeirolaVizinho.comprada or Grana.grana < BandeirolaVizinho.PRECO_BANDEIROLA
	bandeirola_vizinho.pressed.connect(func() -> void:
		BandeirolaVizinho.comprar()
		_atualizar())
	_acoes.add_child(bandeirola_vizinho)
	var bolsinha_do_cartao := Button.new()
	bolsinha_do_cartao.text = "BOLSINHA DO CARTAO (R$ %d) — cada cartao aprovado rende +R$10 de agradecimento" % BolsinhaDoCartao.PRECO_BOLSINHA
	bolsinha_do_cartao.disabled = BolsinhaDoCartao.comprada or Grana.grana < BolsinhaDoCartao.PRECO_BOLSINHA
	bolsinha_do_cartao.pressed.connect(func() -> void:
		BolsinhaDoCartao.comprar()
		_atualizar())
	_acoes.add_child(bolsinha_do_cartao)
	var dado_da_mesa := Button.new()
	dado_da_mesa.text = "DADO DA MESA (R$ %d) — cada venda de oleo no bar rende +R$7 de aposta" % DadoDaMesa.PRECO_DADO
	dado_da_mesa.disabled = DadoDaMesa.comprada or Grana.grana < DadoDaMesa.PRECO_DADO
	dado_da_mesa.pressed.connect(func() -> void:
		DadoDaMesa.comprar()
		_atualizar())
	_acoes.add_child(dado_da_mesa)
	var isqueiro_prata := Button.new()
	isqueiro_prata.text = "ISQUEIRO DE PRATA (R$ %d) — cada venda errada no baile rende +R$12 de consolo" % IsqueiroDePrata.PRECO_PRATA
	isqueiro_prata.disabled = IsqueiroDePrata.comprada or Grana.grana < IsqueiroDePrata.PRECO_PRATA
	isqueiro_prata.pressed.connect(func() -> void:
		IsqueiroDePrata.comprar()
		_atualizar())
	_acoes.add_child(isqueiro_prata)
	var perfume_bolso := Button.new()
	perfume_bolso.text = "PERFUME DE BOLSO (R$ %d) — cada venda errada no baile rende +R$10 de consolo do borrifão" % PerfumeDoBolso.PRECO_PERFUME
	perfume_bolso.disabled = PerfumeDoBolso.comprada or Grana.grana < PerfumeDoBolso.PRECO_PERFUME
	perfume_bolso.pressed.connect(func() -> void:
		PerfumeDoBolso.comprar()
		_atualizar())
	_acoes.add_child(perfume_bolso)
	var encosto_gel := Button.new()
	encosto_gel.text = "ENCOSTO DE GEL (R$ %d) — cada corrida de taxi rende +R$10 de gorjeta de assento" % EncostoDeGel.PRECO_ENCOSTO
	encosto_gel.disabled = EncostoDeGel.comprada or Grana.grana < EncostoDeGel.PRECO_ENCOSTO
	encosto_gel.pressed.connect(func() -> void:
		EncostoDeGel.comprar()
		_atualizar())
	_acoes.add_child(encosto_gel)
	var vaso_ornamental := Button.new()
	vaso_ornamental.text = "VASO ORNAMENTAL (R$ %d) — cada colheita do quintal rende +R$13 de enfeite" % VasoOrnamental.PRECO_VASO
	vaso_ornamental.disabled = VasoOrnamental.comprada or Grana.grana < VasoOrnamental.PRECO_VASO
	vaso_ornamental.pressed.connect(func() -> void:
		VasoOrnamental.comprar()
		_atualizar())
	_acoes.add_child(vaso_ornamental)
	var cafeteira_sala := Button.new()
	cafeteira_sala.text = "CAFETEIRA DA SALA (R$ %d) — cada entrega pra Dona Sol rende +R$11 de generosidade" % CafeteiraDaSala.PRECO_CAFETEIRA
	cafeteira_sala.disabled = CafeteiraDaSala.comprada or Grana.grana < CafeteiraDaSala.PRECO_CAFETEIRA
	cafeteira_sala.pressed.connect(func() -> void:
		CafeteiraDaSala.comprar()
		_atualizar())
	_acoes.add_child(cafeteira_sala)
	var esteira_caixa := Button.new()
	esteira_caixa.text = "ESTEIRA DO CAIXA (R$ %d) — cada semente do mercado rende +R$10 de troquinho do bip" % EsteiraDoCaixa.PRECO_ESTEIRA
	esteira_caixa.disabled = EsteiraDoCaixa.comprada or Grana.grana < EsteiraDoCaixa.PRECO_ESTEIRA
	esteira_caixa.pressed.connect(func() -> void:
		EsteiraDoCaixa.comprar()
		_atualizar())
	_acoes.add_child(esteira_caixa)
	var rodinha_isopor := Button.new()
	rodinha_isopor.text = "RODINHA DO ISOPOR (R$ %d) — cada pacote repostado na adega rende +R$12 de gorjeta da chegada" % RodinhaDoIsopor.PRECO_RODINHA
	rodinha_isopor.disabled = RodinhaDoIsopor.comprada or Grana.grana < RodinhaDoIsopor.PRECO_RODINHA
	rodinha_isopor.pressed.connect(func() -> void:
		RodinhaDoIsopor.comprar()
		_atualizar())
	_acoes.add_child(rodinha_isopor)
	var pombo_poste := Button.new()
	pombo_poste.text = "POMBO DO POSTE (R$ %d) — cada venda aprovada na esquina rende +R$9 de gorjeta da companhia" % PomboDoPoste.PRECO_POMBO
	pombo_poste.disabled = PomboDoPoste.comprada or Grana.grana < PomboDoPoste.PRECO_POMBO
	pombo_poste.pressed.connect(func() -> void:
		PomboDoPoste.comprar()
		_atualizar())
	_acoes.add_child(pombo_poste)
	var abrigo_ponto := Button.new()
	abrigo_ponto.text = "ABRIGO DO PONTO (R$ %d) — cada venda no ponto de ônibus rende +R$8 de gorjeta da sombra" % AbrigoDoPonto.PRECO_ABRIGO
	abrigo_ponto.disabled = AbrigoDoPonto.comprada or Grana.grana < AbrigoDoPonto.PRECO_ABRIGO
	abrigo_ponto.pressed.connect(func() -> void:
		AbrigoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(abrigo_ponto)
	var cerca_bambu := Button.new()
	cerca_bambu.text = "CERCA DE BAMBU (R$ %d) — cada plantio no quintal rende +3 de brisa da segurança" % CercaDeBambu.PRECO_CERCA
	cerca_bambu.disabled = CercaDeBambu.comprada or Grana.grana < CercaDeBambu.PRECO_CERCA
	cerca_bambu.pressed.connect(func() -> void:
		CercaDeBambu.comprar()
		_atualizar())
	_acoes.add_child(cerca_bambu)
	var flamula_baile := Button.new()
	flamula_baile.text = "FLÂMULA DO BAILE (R$ %d) — cada evento encerrado rende +R$10 de troco da foto" % FlamulaDoBaile.PRECO_FLAMULA
	flamula_baile.disabled = FlamulaDoBaile.comprada or Grana.grana < FlamulaDoBaile.PRECO_FLAMULA
	flamula_baile.pressed.connect(func() -> void:
		FlamulaDoBaile.comprar()
		_atualizar())
	_acoes.add_child(flamula_baile)
	var cumbuca_fiado := Button.new()
	cumbuca_fiado.text = "CUMBUCA DO FIADO (R$ %d) — cada dívida quitada na vendinha rende +R$9 de moeda da boa vontade" % CumbucaDoFiado.PRECO_CUMBUCA
	cumbuca_fiado.disabled = CumbucaDoFiado.comprada or Grana.grana < CumbucaDoFiado.PRECO_CUMBUCA
	cumbuca_fiado.pressed.connect(func() -> void:
		CumbucaDoFiado.comprar()
		_atualizar())
	_acoes.add_child(cumbuca_fiado)
	var pendura_taxi := Button.new()
	pendura_taxi.text = "PENDURA DO RETROVISOR (R$ %d) — cada corrida de taxi rende +R$8 de gorjeta da proteção" % PenduraDoRetrovisor.PRECO_PENDURA
	pendura_taxi.disabled = PenduraDoRetrovisor.comprada or Grana.grana < PenduraDoRetrovisor.PRECO_PENDURA
	pendura_taxi.pressed.connect(func() -> void:
		PenduraDoRetrovisor.comprar()
		_atualizar())
	_acoes.add_child(pendura_taxi)
	var bolinho_dona := Button.new()
	bolinho_dona.text = "BOLINHO DA DONA (R$ %d) — cada entrega pra Dona Sol rende +R$12 de caixinha do quitute" % BolinhoDaDona.PRECO_BOLINHO
	bolinho_dona.disabled = BolinhoDaDona.comprada or Grana.grana < BolinhoDaDona.PRECO_BOLINHO
	bolinho_dona.pressed.connect(func() -> void:
		BolinhoDaDona.comprar()
		_atualizar())
	_acoes.add_child(bolinho_dona)
	var geleia_dona := Button.new()
	geleia_dona.text = "GELEIA DA DONA (R$ %d) — cada entrega pra Dona Sol rende +R$10 de caixinha da colheita" % GeleiaDaDona.PRECO_GELEIA
	geleia_dona.disabled = GeleiaDaDona.comprada or Grana.grana < GeleiaDaDona.PRECO_GELEIA
	geleia_dona.pressed.connect(func() -> void:
		GeleiaDaDona.comprar()
		_atualizar())
	_acoes.add_child(geleia_dona)
	var tapete_sala := Button.new()
	tapete_sala.text = "TAPETE DA SALA (R$ %d) — cada entrega pra Dona Sol rende +R$10 da caixinha do tear" % TapeteDaSala.PRECO_TAPETE
	tapete_sala.disabled = TapeteDaSala.comprada or Grana.grana < TapeteDaSala.PRECO_TAPETE
	tapete_sala.pressed.connect(func() -> void:
		TapeteDaSala.comprar()
		_atualizar())
	_acoes.add_child(tapete_sala)
	var espelho_sala := Button.new()
	espelho_sala.text = "ESPELHO DA SALA (R$ %d) — cada entrega pra Dona Sol rende +R$11 da caixinha da sala vistosa" % EspelhoDaSala.PRECO_ESPELHO
	espelho_sala.disabled = EspelhoDaSala.comprada or Grana.grana < EspelhoDaSala.PRECO_ESPELHO
	espelho_sala.pressed.connect(func() -> void:
		EspelhoDaSala.comprar()
		_atualizar())
	_acoes.add_child(espelho_sala)
	var toalhinha_dona := Button.new()
	toalhinha_dona.text = "TOALHINHA DA DONA (R$ %d) — cada entrega pra Dona Sol rende +R$11 da caixinha da bandeja caprichada" % ToalhinhaDaDona.PRECO_TOALHINHA
	toalhinha_dona.disabled = ToalhinhaDaDona.comprada or Grana.grana < ToalhinhaDaDona.PRECO_TOALHINHA
	toalhinha_dona.pressed.connect(func() -> void:
		ToalhinhaDaDona.comprar()
		_atualizar())
	_acoes.add_child(toalhinha_dona)
	var cesto_laranja := Button.new()
	cesto_laranja.text = "CESTO DO LARANJA (R$ %d) — cada bico do laranja rende +R$11 de gorjeta da cesta cheia" % CestoDoLaranja.PRECO_CESTO
	cesto_laranja.disabled = CestoDoLaranja.comprada or Grana.grana < CestoDoLaranja.PRECO_CESTO
	cesto_laranja.pressed.connect(func() -> void:
		CestoDoLaranja.comprar()
		_atualizar())
	_acoes.add_child(cesto_laranja)
	var cera_faxina := Button.new()
	cera_faxina.text = "CERA DA FAXINA (R$ %d) — cada faxina rende +R$9 de gorjeta do brilho do piso" % CeraDaFaxina.PRECO_CERA
	cera_faxina.disabled = CeraDaFaxina.comprada or Grana.grana < CeraDaFaxina.PRECO_CERA
	cera_faxina.pressed.connect(func() -> void:
		CeraDaFaxina.comprar()
		_atualizar())
	_acoes.add_child(cera_faxina)
	var petisco_casa := Button.new()
	petisco_casa.text = "PETISCO DA CASA (R$ %d) — cada venda de óleo no bar rende +R$10 da tábua da casa" % PetiscoDaCasa.PRECO_PETISCO
	petisco_casa.disabled = PetiscoDaCasa.comprada or Grana.grana < PetiscoDaCasa.PRECO_PETISCO
	petisco_casa.pressed.connect(func() -> void:
		PetiscoDaCasa.comprar()
		_atualizar())
	_acoes.add_child(petisco_casa)
	var esponja_tanque := Button.new()
	esponja_tanque.text = "ESPONJA DO TANQUE (R$ %d) — cada lavagem de dinheiro rende +R$13 de bônus da espuma" % EsponjaDoTanque.PRECO_ESPONJA
	esponja_tanque.disabled = EsponjaDoTanque.comprada or Grana.grana < EsponjaDoTanque.PRECO_ESPONJA
	esponja_tanque.pressed.connect(func() -> void:
		EsponjaDoTanque.comprar()
		_atualizar())
	_acoes.add_child(esponja_tanque)
	var fita_zebrada := Button.new()
	fita_zebrada.text = "FITA ZEBRADA (R$ %d) — cada zelador aprovado rende +R$12 de gorjeta da ronda oficial" % FitaZebrada.PRECO_FITA
	fita_zebrada.disabled = FitaZebrada.comprada or Grana.grana < FitaZebrada.PRECO_FITA
	fita_zebrada.pressed.connect(func() -> void:
		FitaZebrada.comprar()
		_atualizar())
	_acoes.add_child(fita_zebrada)
	var adesivo_onibus := Button.new()
	adesivo_onibus.text = "ADESIVO DO ONIBUS (R$ %d) — cada corrida de cobrador rende +R$10 de gorjeta do som da linha" % AdesivoDoOnibus.PRECO_ADESIVO
	adesivo_onibus.disabled = AdesivoDoOnibus.comprada or Grana.grana < AdesivoDoOnibus.PRECO_ADESIVO
	adesivo_onibus.pressed.connect(func() -> void:
		AdesivoDoOnibus.comprar()
		_atualizar())
	_acoes.add_child(adesivo_onibus)
	var redinha_fruta := Button.new()
	redinha_fruta.text = "REDINHA DA FRUTA (R$ %d) — cada bico do laranja rende +R$8 de gorjeta da porção pronta" % RedinhaDaFruta.PRECO_REDINHA
	redinha_fruta.disabled = RedinhaDaFruta.comprada or Grana.grana < RedinhaDaFruta.PRECO_REDINHA
	redinha_fruta.pressed.connect(func() -> void:
		RedinhaDaFruta.comprar()
		_atualizar())
	_acoes.add_child(redinha_fruta)
	var rodo_faxina := Button.new()
	rodo_faxina.text = "RODO DA FAXINA (R$ %d) — cada faxina aprovada rende +R$11 de gorjeta do piso seco" % RodoDaFaxina.PRECO_RODO
	rodo_faxina.disabled = RodoDaFaxina.comprada or Grana.grana < RodoDaFaxina.PRECO_RODO
	rodo_faxina.pressed.connect(func() -> void:
		RodoDaFaxina.comprar()
		_atualizar())
	_acoes.add_child(rodo_faxina)
	var coxinha_evento := Button.new()
	coxinha_evento.text = "COXINHA DO EVENTO (R$ %d) — cada evento encerrado rende +R$9 de gorjeta do lanche da saída" % CoxinhaDoEvento.PRECO_COXINHA
	coxinha_evento.disabled = CoxinhaDoEvento.comprada or Grana.grana < CoxinhaDoEvento.PRECO_COXINHA
	coxinha_evento.pressed.connect(func() -> void:
		CoxinhaDoEvento.comprar()
		_atualizar())
	_acoes.add_child(coxinha_evento)
	var foguete_temporada := Button.new()
	foguete_temporada.text = "FOGUETE DA TEMPORADA (R$ %d) — cada virada de temporada rende +R$10 de gorjeta do estrondo" % FogueteDaTemporada.PRECO_FOGUETE
	foguete_temporada.disabled = FogueteDaTemporada.comprada or Grana.grana < FogueteDaTemporada.PRECO_FOGUETE
	foguete_temporada.pressed.connect(func() -> void:
		FogueteDaTemporada.comprar()
		_atualizar())
	_acoes.add_child(foguete_temporada)
	var caixote_colheita := Button.new()
	caixote_colheita.text = "CAIXOTE DA COLHEITA (R$ %d) — cada colheita rende +R$12 de troco da venda extra" % CaixoteDaColheita.PRECO_CAIXOTE
	caixote_colheita.disabled = CaixoteDaColheita.comprada or Grana.grana < CaixoteDaColheita.PRECO_CAIXOTE
	caixote_colheita.pressed.connect(func() -> void:
		CaixoteDaColheita.comprar()
		_atualizar())
	_acoes.add_child(caixote_colheita)
	var registradora_caixa := Button.new()
	registradora_caixa.text = "REGISTRADORA DO CAIXA (R$ %d) — cada semente comprada rende +R$10 de troquinho do bip extra" % RegistradoraDoCaixa.PRECO_REGISTRADORA
	registradora_caixa.disabled = RegistradoraDoCaixa.comprada or Grana.grana < RegistradoraDoCaixa.PRECO_REGISTRADORA
	registradora_caixa.pressed.connect(func() -> void:
		RegistradoraDoCaixa.comprar()
		_atualizar())
	_acoes.add_child(registradora_caixa)
	var portacopos_adega := Button.new()
	portacopos_adega.text = "PORTA COPOS DA ADEGA (R$ %d) — cada gelada vendida rende +R$9 de gorjeta do apoio" % PortaCoposDaAdega.PRECO_PORTACOPOS
	portacopos_adega.disabled = PortaCoposDaAdega.comprada or Grana.grana < PortaCoposDaAdega.PRECO_PORTACOPOS
	portacopos_adega.pressed.connect(func() -> void:
		PortaCoposDaAdega.comprar()
		_atualizar())
	_acoes.add_child(portacopos_adega)
	var banco_calcada := Button.new()
	banco_calcada.text = "BANCO DA CALÇADA (R$ %d) — cada venda do ponto rende +R$8 de gorjeta do assento" % BancoDaCalcada.PRECO_BANCO
	banco_calcada.disabled = BancoDaCalcada.comprada or Grana.grana < BancoDaCalcada.PRECO_BANCO
	banco_calcada.pressed.connect(func() -> void:
		BancoDaCalcada.comprar()
		_atualizar())
	_acoes.add_child(banco_calcada)
	var esfregao_faxina := Button.new()
	esfregao_faxina.text = "ESFREGÃO DA FAXINA (R$ %d) — cada faxina rende +R$10 de gorjeta do brilho fundo" % EsfregaoDaFaxina.PRECO_ESFREGAO
	esfregao_faxina.disabled = EsfregaoDaFaxina.comprada or Grana.grana < EsfregaoDaFaxina.PRECO_ESFREGAO
	esfregao_faxina.pressed.connect(func() -> void:
		EsfregaoDaFaxina.comprar()
		_atualizar())
	_acoes.add_child(esfregao_faxina)
	var chocolate_evento := Button.new()
	chocolate_evento.text = "CHOCOLATE DO EVENTO (R$ %d) — cada evento encerrado rende +R$11 de troquinho do doce da saída" % ChocolateDoEvento.PRECO_CHOCOLATE
	chocolate_evento.disabled = ChocolateDoEvento.comprada or Grana.grana < ChocolateDoEvento.PRECO_CHOCOLATE
	chocolate_evento.pressed.connect(func() -> void:
		ChocolateDoEvento.comprar()
		_atualizar())
	_acoes.add_child(chocolate_evento)
	var passadeira_zelador := Button.new()
	passadeira_zelador.text = "PASSADEIRA DO ZELADOR (R$ %d) — cada zelada aprovada rende +R$11 de gorjeta do polido" % PassadeiraDoZelador.PRECO_PASSADEIRA
	passadeira_zelador.disabled = PassadeiraDoZelador.comprada or Grana.grana < PassadeiraDoZelador.PRECO_PASSADEIRA
	passadeira_zelador.pressed.connect(func() -> void:
		PassadeiraDoZelador.comprar()
		_atualizar())
	_acoes.add_child(passadeira_zelador)
	var notinha_fiado := Button.new()
	notinha_fiado.text = "NOTINHA DO FIADO (R$ %d) — cada pagamento de dívida rende +R$9 de troquinho da notinha" % NotinhaDoFiado.PRECO_NOTINHA
	notinha_fiado.disabled = NotinhaDoFiado.comprada or Grana.grana < NotinhaDoFiado.PRECO_NOTINHA
	notinha_fiado.pressed.connect(func() -> void:
		NotinhaDoFiado.comprar()
		_atualizar())
	_acoes.add_child(notinha_fiado)
	var pamonha_laranja := Button.new()
	pamonha_laranja.text = "PAMONHA DO LARANJA (R$ %d) — cada bico do laranja rende +R$12 de gorjeta do prato quente" % PamonhaDoLaranja.PRECO_PAMONHA
	pamonha_laranja.disabled = PamonhaDoLaranja.comprada or Grana.grana < PamonhaDoLaranja.PRECO_PAMONHA
	pamonha_laranja.pressed.connect(func() -> void:
		PamonhaDoLaranja.comprar()
		_atualizar())
	_acoes.add_child(pamonha_laranja)
	var prendedor_corda := Button.new()
	prendedor_corda.text = "PRENDEDOR DA CORDA (R$ %d) — cada lavagem rende +R$11 de bônus da roupa seca" % PrendedorDaCorda.PRECO_PRENDEDOR
	prendedor_corda.disabled = PrendedorDaCorda.comprada or Grana.grana < PrendedorDaCorda.PRECO_PRENDEDOR
	prendedor_corda.pressed.connect(func() -> void:
		PrendedorDaCorda.comprar()
		_atualizar())
	_acoes.add_child(prendedor_corda)
	var oleo_catraca := Button.new()
	oleo_catraca.text = "ÓLEO DA CATRACA (R$ %d) — cada bico de cobrador rende +R$11 de bônus do giro macio" % OleoDaCatraca.PRECO_OLEO
	oleo_catraca.disabled = OleoDaCatraca.comprada or Grana.grana < OleoDaCatraca.PRECO_OLEO
	oleo_catraca.pressed.connect(func() -> void:
		OleoDaCatraca.comprar()
		_atualizar())
	_acoes.add_child(oleo_catraca)
	var guardanapo_gelada := Button.new()
	guardanapo_gelada.text = "GUARDANAPO DA GELADA (R$ %d) — cada gelada vendida rende +R$9 de gorjeta do cheirinho limpo" % GuardanapoDaGelada.PRECO_GUARDANAPO
	guardanapo_gelada.disabled = GuardanapoDaGelada.comprada or Grana.grana < GuardanapoDaGelada.PRECO_GUARDANAPO
	guardanapo_gelada.pressed.connect(func() -> void:
		GuardanapoDaGelada.comprar()
		_atualizar())
	_acoes.add_child(guardanapo_gelada)
	var pipoqueira_evento := Button.new()
	pipoqueira_evento.text = "PIPOQUEIRA DO EVENTO (R$ %d) — cada evento encerrado rende +R$10 de gorjeta do saquinho quente" % PipoqueiraDoEvento.PRECO_PIPOQUEIRA
	pipoqueira_evento.disabled = PipoqueiraDoEvento.comprada or Grana.grana < PipoqueiraDoEvento.PRECO_PIPOQUEIRA
	pipoqueira_evento.pressed.connect(func() -> void:
		PipoqueiraDoEvento.comprar()
		_atualizar())
	_acoes.add_child(pipoqueira_evento)
	var flanela_faxina := Button.new()
	flanela_faxina.text = "FLANELA DA FAXINA (R$ %d) — cada faxina rende +R$11 de gorjeta do espelho polido" % FlanelaDaFaxina.PRECO_FLANELA
	flanela_faxina.disabled = FlanelaDaFaxina.comprada or Grana.grana < FlanelaDaFaxina.PRECO_FLANELA
	flanela_faxina.pressed.connect(func() -> void:
		FlanelaDaFaxina.comprar()
		_atualizar())
	_acoes.add_child(flanela_faxina)
	var moedeiro_balcao := Button.new()
	moedeiro_balcao.text = "MOEDEIRO DO BALCÃO (R$ %d) — cada fiado pago rende +R$10 de bonificação na lata" % MoedeiroDoBalcao.PRECO_MOEDEIRO
	moedeiro_balcao.disabled = MoedeiroDoBalcao.comprada or Grana.grana < MoedeiroDoBalcao.PRECO_MOEDEIRO
	moedeiro_balcao.pressed.connect(func() -> void:
		MoedeiroDoBalcao.comprar()
		_atualizar())
	_acoes.add_child(moedeiro_balcao)
	var caneta_fiado := Button.new()
	caneta_fiado.text = "CANETA DO FIADO (R$ %d) — cada fiado pago rende +R$9 da gorjeta do risco bonito" % CanetaDoFiado.PRECO_CANETA
	caneta_fiado.disabled = CanetaDoFiado.comprada or Grana.grana < CanetaDoFiado.PRECO_CANETA
	caneta_fiado.pressed.connect(func() -> void:
		CanetaDoFiado.comprar()
		_atualizar())
	_acoes.add_child(caneta_fiado)
	var grampo_caderno := Button.new()
	grampo_caderno.text = "GRAMPO DO CADERNO (R$ %d) — cada fiado pago rende +R$8 da gorjeta da folha que não voa" % GrampoDoCaderno.PRECO_GRAMPO
	grampo_caderno.disabled = GrampoDoCaderno.comprada or Grana.grana < GrampoDoCaderno.PRECO_GRAMPO
	grampo_caderno.pressed.connect(func() -> void:
		GrampoDoCaderno.comprar()
		_atualizar())
	_acoes.add_child(grampo_caderno)
	var dobradica_caderno := Button.new()
	dobradica_caderno.text = "DOBRADIÇA DO CADERNO (R$ %d) — cada fiado pago rende +R$9 da gorjeta da capa firme" % DobradiçaDoCaderno.PRECO_DOBRADICA
	dobradica_caderno.disabled = DobradiçaDoCaderno.comprada or Grana.grana < DobradiçaDoCaderno.PRECO_DOBRADICA
	dobradica_caderno.pressed.connect(func() -> void:
		DobradiçaDoCaderno.comprar()
		_atualizar())
	_acoes.add_child(dobradica_caderno)
	var tonel_da_chuva := Button.new()
	tonel_da_chuva.text = "TONEL DA CHUVA (R$ %d) — a brisa do tonel transborda +2 a cada plantio" % TonelDaChuva.PRECO_TONEL
	tonel_da_chuva.disabled = TonelDaChuva.comprada or Grana.grana < TonelDaChuva.PRECO_TONEL
	tonel_da_chuva.pressed.connect(func() -> void:
		TonelDaChuva.comprar()
		_atualizar())
	_acoes.add_child(tonel_da_chuva)
	var lustra_vidro := Button.new()
	lustra_vidro.text = "LUSTRA-VIDRO DA FAXINA (R$ %d) — cada faxina aprovada rende +R$12 de gorjeta do vidro" % LustraVidroDaFaxina.PRECO_LUSTRA
	lustra_vidro.disabled = LustraVidroDaFaxina.comprada or Grana.grana < LustraVidroDaFaxina.PRECO_LUSTRA
	lustra_vidro.pressed.connect(func() -> void:
		LustraVidroDaFaxina.comprar()
		_atualizar())
	_acoes.add_child(lustra_vidro)
	var baldinho_faxina := Button.new()
	baldinho_faxina.text = "BALDINHO DA FAXINA (R$ %d) — cada faxina aprovada rende +R$10 de gorjeta do baldinho de roda" % BaldinhoDaFaxina.PRECO_BALDINHO
	baldinho_faxina.disabled = BaldinhoDaFaxina.comprada or Grana.grana < BaldinhoDaFaxina.PRECO_BALDINHO
	baldinho_faxina.pressed.connect(func() -> void:
		BaldinhoDaFaxina.comprar()
		_atualizar())
	_acoes.add_child(baldinho_faxina)
	var rodela_limao := Button.new()
	rodela_limao.text = "RODELA DE LIMÃO (R$ %d) — toda gelada rende +R$9 de gorjeta do limão na beirada" % RodelaDeLimao.PRECO_RODELA
	rodela_limao.disabled = RodelaDeLimao.comprada or Grana.grana < RodelaDeLimao.PRECO_RODELA
	rodela_limao.pressed.connect(func() -> void:
		RodelaDeLimao.comprar()
		_atualizar())
	_acoes.add_child(rodela_limao)
	var rolha_adega := Button.new()
	rolha_adega.text = "ROLHA DA ADEGA (R$ %d) — toda gelada rende +R$11 da gorjeta da garrafa bem vedada" % RolhaDaAdega.PRECO_ROLHA
	rolha_adega.disabled = RolhaDaAdega.comprada or Grana.grana < RolhaDaAdega.PRECO_ROLHA
	rolha_adega.pressed.connect(func() -> void:
		RolhaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(rolha_adega)
	var copinho_adega := Button.new()
	copinho_adega.text = "COPINHO DA ADEGA (R$ %d) — toda gelada rende +R$9 da gorjeta do copo certo" % CopinhoDaAdega.PRECO_COPINHO
	copinho_adega.disabled = CopinhoDaAdega.comprada or Grana.grana < CopinhoDaAdega.PRECO_COPINHO
	copinho_adega.pressed.connect(func() -> void:
		CopinhoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(copinho_adega)
	var gelo_vovo := Button.new()
	gelo_vovo.text = "GELO DA VOVÓ (R$ %d) — toda gelada rende +R$10 da gorjeta do gelo da casa" % GeloDaVovó.PRECO_GELO
	gelo_vovo.disabled = GeloDaVovó.comprada or Grana.grana < GeloDaVovó.PRECO_GELO
	gelo_vovo.pressed.connect(func() -> void:
		GeloDaVovó.comprar()
		_atualizar())
	_acoes.add_child(gelo_vovo)
	var taximetro_painel := Button.new()
	taximetro_painel.text = "TAXÍMETRO DO PAINEL (R$ %d) — cada corrida rende +R$8 de gorjeta da conta honesta" % TaximetroDoPainel.PRECO_TAXIMETRO
	taximetro_painel.disabled = TaximetroDoPainel.comprada or Grana.grana < TaximetroDoPainel.PRECO_TAXIMETRO
	taximetro_painel.pressed.connect(func() -> void:
		TaximetroDoPainel.comprar()
		_atualizar())
	_acoes.add_child(taximetro_painel)
	var aroma_taxi := Button.new()
	aroma_taxi.text = "AROMA DO TAXI (R$ %d) — cada corrida rende +R$9 da gorjeta do aroma de pinho" % AromaDoTaxi.PRECO_AROMA
	aroma_taxi.disabled = AromaDoTaxi.comprada or Grana.grana < AromaDoTaxi.PRECO_AROMA
	aroma_taxi.pressed.connect(func() -> void:
		AromaDoTaxi.comprar()
		_atualizar())
	_acoes.add_child(aroma_taxi)
	var bandeja_moedas := Button.new()
	bandeja_moedas.text = "BANDEJA DE MOEDAS (R$ %d) — cada corrida rende +R$10 da gorjeta do troquinho" % BandejaMoedas.PRECO_BANDEJA
	bandeja_moedas.disabled = BandejaMoedas.comprada or Grana.grana < BandejaMoedas.PRECO_BANDEJA
	bandeja_moedas.pressed.connect(func() -> void:
		BandejaMoedas.comprar()
		_atualizar())
	_acoes.add_child(bandeja_moedas)
	var cinto_passageiro := Button.new()
	cinto_passageiro.text = "CINTO DO PASSAGEIRO (R$ %d) — cada corrida rende +R$9 da gorjeta da corrida segura" % CintoDoPassageiro.PRECO_CINTO
	cinto_passageiro.disabled = CintoDoPassageiro.comprada or Grana.grana < CintoDoPassageiro.PRECO_CINTO
	cinto_passageiro.pressed.connect(func() -> void:
		CintoDoPassageiro.comprar()
		_atualizar())
	_acoes.add_child(cinto_passageiro)
	var sementeira_balcao := Button.new()
	sementeira_balcao.text = "SEMENTEIRA DO BALCÃO (R$ %d) — cada semente comprada rende +R$9 do troquinho da brotação" % SementeiraDoBalcao.PRECO_SEMENTEIRA
	sementeira_balcao.disabled = SementeiraDoBalcao.comprada or Grana.grana < SementeiraDoBalcao.PRECO_SEMENTEIRA
	sementeira_balcao.pressed.connect(func() -> void:
		SementeiraDoBalcao.comprar()
		_atualizar())
	_acoes.add_child(sementeira_balcao)
	var doce_barraca := Button.new()
	doce_barraca.text = "DOCE DA BARRACA (R$ %d) — cada semente comprada rende +R$8 da gratidão do doce de amostra" % DoceDaBarraca.PRECO_DOCE
	doce_barraca.disabled = DoceDaBarraca.comprada or Grana.grana < DoceDaBarraca.PRECO_DOCE
	doce_barraca.pressed.connect(func() -> void:
		DoceDaBarraca.comprar()
		_atualizar())
	_acoes.add_child(doce_barraca)
	var lupinha_caixa := Button.new()
	lupinha_caixa.text = "LUPINHA DO CAIXA (R$ %d) — cada semente comprada rende +R$7 da gorjeta do troco conferido" % LupinhaDoCaixa.PRECO_LUPINHA
	lupinha_caixa.disabled = LupinhaDoCaixa.comprada or Grana.grana < LupinhaDoCaixa.PRECO_LUPINHA
	lupinha_caixa.pressed.connect(func() -> void:
		LupinhaDoCaixa.comprar()
		_atualizar())
	_acoes.add_child(lupinha_caixa)
	var bandejinha_caixa := Button.new()
	bandejinha_caixa.text = "BANDEJINHA DO CAIXA (R$ %d) — cada semente comprada rende +R$8 da gorjeta da moeda certinha" % BandejinhaDoCaixa.PRECO_BANDEJINHA
	bandejinha_caixa.disabled = BandejinhaDoCaixa.comprada or Grana.grana < BandejinhaDoCaixa.PRECO_BANDEJINHA
	bandejinha_caixa.pressed.connect(func() -> void:
		BandejinhaDoCaixa.comprar()
		_atualizar())
	_acoes.add_child(bandejinha_caixa)
	var taco_sinuca := Button.new()
	taco_sinuca.text = "TACO DA SINUCA (R$ %d) — cada venda de óleo no bar rende +R$10 da mesa limpa" % TacoDaSinuca.PRECO_TACO
	taco_sinuca.disabled = TacoDaSinuca.comprada or Grana.grana < TacoDaSinuca.PRECO_TACO
	taco_sinuca.pressed.connect(func() -> void:
		TacoDaSinuca.comprar()
		_atualizar())
	_acoes.add_child(taco_sinuca)
	var porta_copos_bar := Button.new()
	porta_copos_bar.text = "PORTA-COPOS DO BAR (R$ %d) — cada venda de óleo no bar rende +R$10 da gorjeta da cortiça" % PortaCoposDoBar.PRECO_PORTACOPOS
	porta_copos_bar.disabled = PortaCoposDoBar.comprada or Grana.grana < PortaCoposDoBar.PRECO_PORTACOPOS
	porta_copos_bar.pressed.connect(func() -> void:
		PortaCoposDoBar.comprar()
		_atualizar())
	_acoes.add_child(porta_copos_bar)
	var guardanapo_bar := Button.new()
	guardanapo_bar.text = "GUARDANAPO DO BAR (R$ %d) — cada venda de óleo no bar rende +R$9 da gorjeta da mesinha limpa" % GuardanapoDoBar.PRECO_GUARDANAPO
	guardanapo_bar.disabled = GuardanapoDoBar.comprada or Grana.grana < GuardanapoDoBar.PRECO_GUARDANAPO
	guardanapo_bar.pressed.connect(func() -> void:
		GuardanapoDoBar.comprar()
		_atualizar())
	_acoes.add_child(guardanapo_bar)
	var palito_bar := Button.new()
	palito_bar.text = "PALITO DO BAR (R$ %d) — cada venda de óleo no bar rende +R$8 da gorjeta do palitinho" % PalitoDoBar.PRECO_PALITO
	palito_bar.disabled = PalitoDoBar.comprada or Grana.grana < PalitoDoBar.PRECO_PALITO
	palito_bar.pressed.connect(func() -> void:
		PalitoDoBar.comprar()
		_atualizar())
	_acoes.add_child(palito_bar)
	var cardapio_bar := Button.new()
	cardapio_bar.text = "CARDÁPIO DO BAR (R$ %d) — cada venda de óleo no bar rende +R$9 da gorjeta do pedido rápido" % CardápioDoBar.PRECO_CARDAPIO
	cardapio_bar.disabled = CardápioDoBar.comprada or Grana.grana < CardápioDoBar.PRECO_CARDAPIO
	cardapio_bar.pressed.connect(func() -> void:
		CardápioDoBar.comprar()
		_atualizar())
	_acoes.add_child(cardapio_bar)
	var guardanapo_dona := Button.new()
	guardanapo_dona.text = "GUARDANAPO DA DONA (R$ %d) — cada entrega no VIP rende +R$9 da gorjeta do capricho" % GuardanapoDaDona.PRECO_GUARDANAPO
	guardanapo_dona.disabled = GuardanapoDaDona.comprada or Grana.grana < GuardanapoDaDona.PRECO_GUARDANAPO
	guardanapo_dona.pressed.connect(func() -> void:
		GuardanapoDaDona.comprar()
		_atualizar())
	_acoes.add_child(guardanapo_dona)
	var cartaozinho_esquina := Button.new()
	cartaozinho_esquina.text = "CARTÃOZINHO DA ESQUINA (R$ %d) — cada oferta aprovada rende +R$9 do cliente que volta sempre" % CartaozinhoDaEsquina.PRECO_CARTAOZINHO
	cartaozinho_esquina.disabled = CartaozinhoDaEsquina.comprada or Grana.grana < CartaozinhoDaEsquina.PRECO_CARTAOZINHO
	cartaozinho_esquina.pressed.connect(func() -> void:
		CartaozinhoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(cartaozinho_esquina)
	var balaozinho_venda := Button.new()
	balaozinho_venda.text = "BALÃOZINHO DA VENDA (R$ %d) — cada oferta aprovada rende +R$8 da alegria do balão de brinde" % BalaozinhoDaVenda.PRECO_BALAO
	balaozinho_venda.disabled = BalaozinhoDaVenda.comprada or Grana.grana < BalaozinhoDaVenda.PRECO_BALAO
	balaozinho_venda.pressed.connect(func() -> void:
		BalaozinhoDaVenda.comprar()
		_atualizar())
	_acoes.add_child(balaozinho_venda)
	var banquinho_poste := Button.new()
	banquinho_poste.text = "BANQUINHO DO POSTE (R$ %d) — cada oferta aprovada rende +R$10 da gorjeta do cliente sentado" % BanquinhoDoPoste.PRECO_BANQUINHO
	banquinho_poste.disabled = BanquinhoDoPoste.comprada or Grana.grana < BanquinhoDoPoste.PRECO_BANQUINHO
	banquinho_poste.pressed.connect(func() -> void:
		BanquinhoDoPoste.comprar()
		_atualizar())
	_acoes.add_child(banquinho_poste)
	var isqueiro_banca := Button.new()
	isqueiro_banca.text = "ISQUEIRO DA BANCA (R$ %d) — cada venda da rua rende +R$9 da gorjeta da chama firme" % IsqueiroDaBanca.PRECO_ISQUEIRO
	isqueiro_banca.disabled = IsqueiroDaBanca.comprada or Grana.grana < IsqueiroDaBanca.PRECO_ISQUEIRO
	isqueiro_banca.pressed.connect(func() -> void:
		IsqueiroDaBanca.comprar()
		_atualizar())
	_acoes.add_child(isqueiro_banca)
	var cadeira_ponto := Button.new()
	cadeira_ponto.text = "CADEIRA DO PONTO (R$ %d) — cada venda da rua rende +R$11 da gorjeta do fregues confortável" % CadeiraDoPonto.PRECO_CADEIRA
	cadeira_ponto.disabled = CadeiraDoPonto.comprada or Grana.grana < CadeiraDoPonto.PRECO_CADEIRA
	cadeira_ponto.pressed.connect(func() -> void:
		CadeiraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(cadeira_ponto)
	var ventilador_banca := Button.new()
	ventilador_banca.text = "VENTILADOR DA BANCA (R$ %d) — cada venda da rua rende +R$9 da gorjeta do ventinho" % VentiladorDaBanca.PRECO_VENTILADOR
	ventilador_banca.disabled = VentiladorDaBanca.comprada or Grana.grana < VentiladorDaBanca.PRECO_VENTILADOR
	ventilador_banca.pressed.connect(func() -> void:
		VentiladorDaBanca.comprar()
		_atualizar())
	_acoes.add_child(ventilador_banca)
	var sombrinha_banca := Button.new()
	sombrinha_banca.text = "SOMBRINHA DA BANCA (R$ %d) — cada venda da rua rende +R$11 da gorjeta da sombra fresca" % SombrinhaDaBanca.PRECO_SOMBRINHA
	sombrinha_banca.disabled = SombrinhaDaBanca.comprada or Grana.grana < SombrinhaDaBanca.PRECO_SOMBRINHA
	sombrinha_banca.pressed.connect(func() -> void:
		SombrinhaDaBanca.comprar()
		_atualizar())
	_acoes.add_child(sombrinha_banca)
	var termica_banca := Button.new()
	termica_banca.text = "TÉRMICA DA BANCA (R$ %d) — cada venda da rua rende +R$9 da gorjeta da prosa quentinha" % TermicaDaBanca.PRECO_TERMICA
	termica_banca.disabled = TermicaDaBanca.comprada or Grana.grana < TermicaDaBanca.PRECO_TERMICA
	termica_banca.pressed.connect(func() -> void:
		TermicaDaBanca.comprar()
		_atualizar())
	_acoes.add_child(termica_banca)
	var torneira_lavagem := Button.new()
	torneira_lavagem.text = "TORNEIRA DA LAVAGEM (R$ %d) — cada lavagem rende +R$12 da água forte" % TorneiraDaLavagem.PRECO_TORNEIRA
	torneira_lavagem.disabled = TorneiraDaLavagem.comprada or Grana.grana < TorneiraDaLavagem.PRECO_TORNEIRA
	torneira_lavagem.pressed.connect(func() -> void:
		TorneiraDaLavagem.comprar()
		_atualizar())
	_acoes.add_child(torneira_lavagem)
	var esponja_lavagem := Button.new()
	esponja_lavagem.text = "ESPONJA DA LAVAGEM (R$ %d) — cada lavagem rende +R$10 da gorjeta do brilho de espuma" % EsponjaDaLavagem.PRECO_ESPONJA
	esponja_lavagem.disabled = EsponjaDaLavagem.comprada or Grana.grana < EsponjaDaLavagem.PRECO_ESPONJA
	esponja_lavagem.pressed.connect(func() -> void:
		EsponjaDaLavagem.comprar()
		_atualizar())
	_acoes.add_child(esponja_lavagem)
	var cera_capo := Button.new()
	cera_capo.text = "CERA DO CAPÔ (R$ %d) — cada lavagem rende +R$11 da gorjeta do carro espelhando" % CeraDoCapô.PRECO_CERA
	cera_capo.disabled = CeraDoCapô.comprada or Grana.grana < CeraDoCapô.PRECO_CERA
	cera_capo.pressed.connect(func() -> void:
		CeraDoCapô.comprar()
		_atualizar())
	_acoes.add_child(cera_capo)
	var lampiao_baile := Button.new()
	lampiao_baile.text = "LAMPIÃO DO BAILE (R$ %d) — cada venda aprovada no baile rende +R$11 da luz quente" % LampiaoDoBaile.PRECO_LAMPIAO
	lampiao_baile.disabled = LampiaoDoBaile.comprada or Grana.grana < LampiaoDoBaile.PRECO_LAMPIAO
	lampiao_baile.pressed.connect(func() -> void:
		LampiaoDoBaile.comprar()
		_atualizar())
	_acoes.add_child(lampiao_baile)
	var purpurina_baile := Button.new()
	purpurina_baile.text = "PURPURINA DO BAILE (R$ %d) — cada venda aprovada no baile rende +R$10 do brilho da pista" % PurpurinaDoBaile.PRECO_PURPURINA
	purpurina_baile.disabled = PurpurinaDoBaile.comprada or Grana.grana < PurpurinaDoBaile.PRECO_PURPURINA
	purpurina_baile.pressed.connect(func() -> void:
		PurpurinaDoBaile.comprar()
		_atualizar())
	_acoes.add_child(purpurina_baile)
	var viola_baile := Button.new()
	viola_baile.text = "VIOLA DO BAILE (R$ %d) — cada venda aprovada no baile rende +R$12 da gorjeta da palhada" % ViolaDoBaile.PRECO_VIOLA
	viola_baile.disabled = ViolaDoBaile.comprada or Grana.grana < ViolaDoBaile.PRECO_VIOLA
	viola_baile.pressed.connect(func() -> void:
		ViolaDoBaile.comprar()
		_atualizar())
	_acoes.add_child(viola_baile)
	var sapato_baile := Button.new()
	sapato_baile.text = "SAPATO DO BAILE (R$ %d) — cada venda aprovada no baile rende +R$11 da gorjeta do elogio" % SapatoDoBaile.PRECO_SAPATO
	sapato_baile.disabled = SapatoDoBaile.comprada or Grana.grana < SapatoDoBaile.PRECO_SAPATO
	sapato_baile.pressed.connect(func() -> void:
		SapatoDoBaile.comprar()
		_atualizar())
	_acoes.add_child(sapato_baile)
	var broche_camisa := Button.new()
	broche_camisa.text = "BROCHE DA CAMISA (R$ %d) — cada venda aprovada no baile rende +R$10 da gorjeta do lampejo do baile" % BrocheDaCamisa.PRECO_BROCHE
	broche_camisa.disabled = BrocheDaCamisa.comprada or Grana.grana < BrocheDaCamisa.PRECO_BROCHE
	broche_camisa.pressed.connect(func() -> void:
		BrocheDaCamisa.comprar()
		_atualizar())
	_acoes.add_child(broche_camisa)
	var cobertor_evento := Button.new()
	cobertor_evento.text = "COBERTOR DO EVENTO (R$ %d) — cada evento encerrado rende +R$10 do cantinho quente" % CobertorDoEvento.PRECO_COBERTOR
	cobertor_evento.disabled = CobertorDoEvento.comprada or Grana.grana < CobertorDoEvento.PRECO_COBERTOR
	cobertor_evento.pressed.connect(func() -> void:
		CobertorDoEvento.comprar()
		_atualizar())
	_acoes.add_child(cobertor_evento)
	var buque_colheita := Button.new()
	buque_colheita.text = "BUQUE DA COLHEITA (R$ %d) — cada colheita rende +R$10 do buque vendido na porta" % BuqueDaColheita.PRECO_BUQUE
	buque_colheita.disabled = BuqueDaColheita.comprada or Grana.grana < BuqueDaColheita.PRECO_BUQUE
	buque_colheita.pressed.connect(func() -> void:
		BuqueDaColheita.comprar()
		_atualizar())
	_acoes.add_child(buque_colheita)
	var estaca_tomate := Button.new()
	estaca_tomate.text = "ESTACA DO TOMATE (R$ %d) — cada colheita rende +R$12 da gorjeta do pé bem amparado" % EstacaDoTomate.PRECO_ESTACA
	estaca_tomate.disabled = EstacaDoTomate.comprada or Grana.grana < EstacaDoTomate.PRECO_ESTACA
	estaca_tomate.pressed.connect(func() -> void:
		EstacaDoTomate.comprar()
		_atualizar())
	_acoes.add_child(estaca_tomate)
	var jardineira_vovo := Button.new()
	jardineira_vovo.text = "JARDINEIRA DA VÓ (R$ %d) — cada colheita rende +R$11 da gorjeta do matinho bem acomodado" % JardineiraDaVovó.PRECO_JARDINEIRA
	jardineira_vovo.disabled = JardineiraDaVovó.comprada or Grana.grana < JardineiraDaVovó.PRECO_JARDINEIRA
	jardineira_vovo.pressed.connect(func() -> void:
		JardineiraDaVovó.comprar()
		_atualizar())
	_acoes.add_child(jardineira_vovo)
	var luva_planta := Button.new()
	luva_planta.text = "LUVA DE PLANTA (R$ %d) — cada colheita rende +R$10 da gorjeta da colheita inteira" % LuvaDePlanta.PRECO_LUVA
	luva_planta.disabled = LuvaDePlanta.comprada or Grana.grana < LuvaDePlanta.PRECO_LUVA
	luva_planta.pressed.connect(func() -> void:
		LuvaDePlanta.comprar()
		_atualizar())
	_acoes.add_child(luva_planta)
	var estopa_zelador := Button.new()
	estopa_zelador.text = "ESTOPA DO ZELADOR (R$ %d) — cada ronda aprovada rende +R$9 do brilho final" % EstopaDoZelador.PRECO_ESTOPA
	estopa_zelador.disabled = EstopaDoZelador.comprada or Grana.grana < EstopaDoZelador.PRECO_ESTOPA
	estopa_zelador.pressed.connect(func() -> void:
		EstopaDoZelador.comprar()
		_atualizar())
	_acoes.add_child(estopa_zelador)
	var capacho_zelador := Button.new()
	capacho_zelador.text = "CAPACHO DO ZELADOR (R$ %d) — cada zelada aprovada rende +R$10 da gratidão do capacho" % CapachoDoZelador.PRECO_CAPACHO
	capacho_zelador.disabled = CapachoDoZelador.comprada or Grana.grana < CapachoDoZelador.PRECO_CAPACHO
	capacho_zelador.pressed.connect(func() -> void:
		CapachoDoZelador.comprar()
		_atualizar())
	_acoes.add_child(capacho_zelador)
	var talco_corredor := Button.new()
	talco_corredor.text = "TALCO DO CORREDOR (R$ %d) — cada zelada aprovada rende +R$10 da gorjeta da ronda fresca" % TalcoDoCorredor.PRECO_TALCO
	talco_corredor.disabled = TalcoDoCorredor.comprada or Grana.grana < TalcoDoCorredor.PRECO_TALCO
	talco_corredor.pressed.connect(func() -> void:
		TalcoDoCorredor.comprar()
		_atualizar())
	_acoes.add_child(talco_corredor)
	var cartaz_linha := Button.new()
	cartaz_linha.text = "CARTAZ DA LINHA (R$ %d) — cada bico do cobrador aprovado rende +R$8 do cartaz" % CartazDaLinha.PRECO_CARTAZ
	cartaz_linha.disabled = CartazDaLinha.comprada or Grana.grana < CartazDaLinha.PRECO_CARTAZ
	cartaz_linha.pressed.connect(func() -> void:
		CartazDaLinha.comprar()
		_atualizar())
	_acoes.add_child(cartaz_linha)
	var canivete_laranja := Button.new()
	canivete_laranja.text = "CANIVETE DO LARANJA (R$ %d) — cada bico do laranja rende +R$9 sujo da descascada rápida" % CaniveteDoLaranja.PRECO_CANIVETE
	canivete_laranja.disabled = CaniveteDoLaranja.comprada or Grana.grana < CaniveteDoLaranja.PRECO_CANIVETE
	canivete_laranja.pressed.connect(func() -> void:
		CaniveteDoLaranja.comprar()
		_atualizar())
	_acoes.add_child(canivete_laranja)
	var fita_catraca := Button.new()
	fita_catraca.text = "FITA DA CATRACA (R$ %d) — cada bico do cobrador aprovado rende +R$9 da gorjeta da fila organizada" % FitaDaCatraca.PRECO_FITA
	fita_catraca.disabled = FitaDaCatraca.comprada or Grana.grana < FitaDaCatraca.PRECO_FITA
	fita_catraca.pressed.connect(func() -> void:
		FitaDaCatraca.comprar()
		_atualizar())
	_acoes.add_child(fita_catraca)
	var pasta_acordo := Button.new()
	pasta_acordo.text = "PASTA DO ACORDO (R$ %d) — cada contrato cumprido rende +R$10 da gorjeta do acordo" % PastaDoAcordo.PRECO_PASTA
	pasta_acordo.disabled = PastaDoAcordo.comprada or Grana.grana < PastaDoAcordo.PRECO_PASTA
	pasta_acordo.pressed.connect(func() -> void:
		PastaDoAcordo.comprar()
		_atualizar())
	_acoes.add_child(pasta_acordo)
	var pulseira_chefao := Button.new()
	pulseira_chefao.text = "PULSEIRA DO CHEFAO (R$ %d) — cada contrato cumprido rende +R$9 da cortesia do couro" % PulseiraDoChefao.PRECO_PULSEIRA
	pulseira_chefao.disabled = PulseiraDoChefao.comprada or Grana.grana < PulseiraDoChefao.PRECO_PULSEIRA
	pulseira_chefao.pressed.connect(func() -> void:
		PulseiraDoChefao.comprar()
		_atualizar())
	_acoes.add_child(pulseira_chefao)
	var selo_acordo := Button.new()
	selo_acordo.text = "SELO DO ACORDO (R$ %d) — cada contrato cumprido rende +R$10 da gorjeta do acordo lacrado" % SeloDoAcordo.PRECO_SELO
	selo_acordo.disabled = SeloDoAcordo.comprada or Grana.grana < SeloDoAcordo.PRECO_SELO
	selo_acordo.pressed.connect(func() -> void:
		SeloDoAcordo.comprar()
		_atualizar())
	_acoes.add_child(selo_acordo)
	var lenco_encontro := Button.new()
	lenco_encontro.text = "LENÇO DO ENCONTRO (R$ %d) — cada contrato cumprido rende +R$9 da gorjeta do cheiro bom do aperto" % LençoDoEncontro.PRECO_LENCO
	lenco_encontro.disabled = LençoDoEncontro.comprada or Grana.grana < LençoDoEncontro.PRECO_LENCO
	lenco_encontro.pressed.connect(func() -> void:
		LençoDoEncontro.comprar()
		_atualizar())
	_acoes.add_child(lenco_encontro)
	var pomada_aperto := Button.new()
	pomada_aperto.text = "POMADA DO APERTO (R$ %d) — cada contrato cumprido rende +R$10 da gorjeta da mão fria" % PomadaDoAperto.PRECO_POMADA
	pomada_aperto.disabled = PomadaDoAperto.comprada or Grana.grana < PomadaDoAperto.PRECO_POMADA
	pomada_aperto.pressed.connect(func() -> void:
		PomadaDoAperto.comprar()
		_atualizar())
	_acoes.add_child(pomada_aperto)
	var corda_frete := Button.new()
	corda_frete.text = "CORDA DO FRETE (R$ %d) — cada frete no prazo rende +R$8 sujo da encomenda firme" % CordaDoFrete.PRECO_CORDA
	corda_frete.disabled = CordaDoFrete.comprada or Grana.grana < CordaDoFrete.PRECO_CORDA
	corda_frete.pressed.connect(func() -> void:
		CordaDoFrete.comprar()
		_atualizar())
	_acoes.add_child(corda_frete)
	var caixa_frete := Button.new()
	caixa_frete.text = "CAIXA DO FRETE (R$ %d) — cada frete no prazo rende +R$12 sujo da encomenda inteira" % CaixaDoFrete.PRECO_CAIXA
	caixa_frete.disabled = CaixaDoFrete.comprada or Grana.grana < CaixaDoFrete.PRECO_CAIXA
	caixa_frete.pressed.connect(func() -> void:
		CaixaDoFrete.comprar()
		_atualizar())
	_acoes.add_child(caixa_frete)
	var luva_garupa := Button.new()
	luva_garupa.text = "LUVA DA GARUPA (R$ %d) — cada frete no prazo rende +R$11 sujo do guidão firme" % LuvaDaGarupa.PRECO_LUVA
	luva_garupa.disabled = LuvaDaGarupa.comprada or Grana.grana < LuvaDaGarupa.PRECO_LUVA
	luva_garupa.pressed.connect(func() -> void:
		LuvaDaGarupa.comprar()
		_atualizar())
	_acoes.add_child(luva_garupa)
	var espelho_retrovisor := Button.new()
	espelho_retrovisor.text = "RETROVISOR DO SUCATA (R$ %d) — cada frete no prazo rende +R$10 sujo do retorno limpo" % EspelhoRetrovisor.PRECO_ESPELHO
	espelho_retrovisor.disabled = EspelhoRetrovisor.comprada or Grana.grana < EspelhoRetrovisor.PRECO_ESPELHO
	espelho_retrovisor.pressed.connect(func() -> void:
		EspelhoRetrovisor.comprar()
		_atualizar())
	_acoes.add_child(espelho_retrovisor)
	var bagageiro_moto := Button.new()
	bagageiro_moto.text = "BAGAGEIRO DA MOTO (R$ %d) — cada frete no prazo rende +R$12 sujo da carga inteira" % BagageiroDaMoto.PRECO_BAGAGEIRO
	bagageiro_moto.disabled = BagageiroDaMoto.comprada or Grana.grana < BagageiroDaMoto.PRECO_BAGAGEIRO
	bagageiro_moto.pressed.connect(func() -> void:
		BagageiroDaMoto.comprar()
		_atualizar())
	_acoes.add_child(bagageiro_moto)
	var forro_cofre := Button.new()
	forro_cofre.text = "FORRO DO COFRE (R$ %d) — cada guardada rende +R$8 da gorjeta do silêncio" % ForroDoCofre.PRECO_FORRO
	forro_cofre.disabled = ForroDoCofre.comprada or Grana.grana < ForroDoCofre.PRECO_FORRO
	forro_cofre.pressed.connect(func() -> void:
		ForroDoCofre.comprar()
		_atualizar())
	_acoes.add_child(forro_cofre)
	var pano_saque := Button.new()
	pano_saque.text = "PANO DO SAQUE (R$ %d) — cada saque rende +R$8 da gorjeta do deslize doce" % PanoDoSaque.PRECO_PANO
	pano_saque.disabled = PanoDoSaque.comprada or Grana.grana < PanoDoSaque.PRECO_PANO
	pano_saque.pressed.connect(func() -> void:
		PanoDoSaque.comprar()
		_atualizar())
	_acoes.add_child(pano_saque)
	var lata_troco := Button.new()
	lata_troco.text = "LATA DO TROCO (R$ %d) — cada saque rende +R$8 da gorjeta do troco certinho" % LataDoTroco.PRECO_LATA
	lata_troco.disabled = LataDoTroco.comprada or Grana.grana < LataDoTroco.PRECO_LATA
	lata_troco.pressed.connect(func() -> void:
		LataDoTroco.comprar()
		_atualizar())
	_acoes.add_child(lata_troco)
	var lampada_cofre := Button.new()
	lampada_cofre.text = "LAMPADA DO COFRE (R$ %d) — cada guardada rende +R$8 da gorjeta da contagem na luz" % LampadaDoCofre.PRECO_LAMPADA
	lampada_cofre.disabled = LampadaDoCofre.comprada or Grana.grana < LampadaDoCofre.PRECO_LAMPADA
	lampada_cofre.pressed.connect(func() -> void:
		LampadaDoCofre.comprar()
		_atualizar())
	_acoes.add_child(lampada_cofre)
	var elastico_notinha := Button.new()
	elastico_notinha.text = "ELÁSTICO DA NOTINHA (R$ %d) — cada guardada rende +R$7 da gorjeta da notinha arrumada" % ElásticoDaNotinha.PRECO_ELASTICO
	elastico_notinha.disabled = ElásticoDaNotinha.comprada or Grana.grana < ElásticoDaNotinha.PRECO_ELASTICO
	elastico_notinha.pressed.connect(func() -> void:
		ElásticoDaNotinha.comprar()
		_atualizar())
	_acoes.add_child(elastico_notinha)
	if RadioDoTrailer.comprada:
		var campo_spotify := LineEdit.new()
		campo_spotify.placeholder_text = "cola aqui o link do teu Spotify"
		campo_spotify.text = RadioDoTrailer.link_spotify
		_acoes.add_child(campo_spotify)
		var salvar_spotify := Button.new()
		salvar_spotify.text = "SALVAR TEU SPOTIFY"
		salvar_spotify.pressed.connect(func() -> void:
			RadioDoTrailer.guardar_spotify(campo_spotify.text)
			_atualizar())
		_acoes.add_child(salvar_spotify)
		var ouvir_spotify := Button.new()
		ouvir_spotify.text = "OUVIR TEU SPOTIFY"
		ouvir_spotify.disabled = RadioDoTrailer.link_spotify == ""
		ouvir_spotify.pressed.connect(func() -> void:
			RadioDoTrailer.abrir_spotify()
			_atualizar())
		_acoes.add_child(ouvir_spotify)
		var campo_youtube := LineEdit.new()
		campo_youtube.placeholder_text = "cola aqui o link do teu YouTube Music"
		campo_youtube.text = RadioDoTrailer.link_youtube
		_acoes.add_child(campo_youtube)
		var salvar_youtube := Button.new()
		salvar_youtube.text = "SALVAR TEU YOUTUBE MUSIC"
		salvar_youtube.pressed.connect(func() -> void:
			RadioDoTrailer.guardar_youtube(campo_youtube.text)
			_atualizar())
		_acoes.add_child(salvar_youtube)
		var ouvir_youtube := Button.new()
		ouvir_youtube.text = "OUVIR TEU YOUTUBE MUSIC"
		ouvir_youtube.disabled = RadioDoTrailer.link_youtube == ""
		ouvir_youtube.pressed.connect(func() -> void:
			RadioDoTrailer.abrir_youtube()
			_atualizar())
		_acoes.add_child(ouvir_youtube)
		for estacao in RadioDoTrailer.nomes_das_estacoes():
			var botao_estacao := Button.new()
			botao_estacao.text = "RADIO: %s" % estacao
			botao_estacao.pressed.connect(RadioDoTrailer.abrir_estacao.bind(estacao))
			_acoes.add_child(botao_estacao)
	var botao_cerca_quintal := Button.new()
	botao_cerca_quintal.text = "CERCA DE MADEIRA DO QUINTAL (R$ %d) — cada visita rende +R$11 a cerca de madeira clara em volta do quintal emendava com os campos de trigo da vila e a visita chegava e tirava foto da cerca com o dourado atras e cada visita rendia prata" % CercaDeMadeiraDoQuintal.PRECO_CERCA
	botao_cerca_quintal.disabled = CercaDeMadeiraDoQuintal.comprada or Grana.grana < CercaDeMadeiraDoQuintal.PRECO_CERCA
	botao_cerca_quintal.pressed.connect(func() -> void:
		CercaDeMadeiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cerca_quintal)
	var botao_neon_bar := Button.new()
	botao_neon_bar.text = "PLACA DE NEON DO BAR (R$ %d) — cada visita rende +R$11 a placa de neon amarela na janela do bar acendia quando escurecia e o fregues de longe ja sabia onde era o ponto e cada visita rendia prata" % PlacaDeNeonDoBar.PRECO_NEON
	botao_neon_bar.disabled = PlacaDeNeonDoBar.comprada or Grana.grana < PlacaDeNeonDoBar.PRECO_NEON
	botao_neon_bar.pressed.connect(func() -> void:
		PlacaDeNeonDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_neon_bar)
	var botao_som_esquina := Button.new()
	botao_som_esquina.text = "CAIXA DE SOM DA ESQUINA (R$ %d) — cada visita rende +R$11 a caixa de som no parapeito da esquina tocava o pagode do Nino baixinho e a visita parava o pe no chao e ficava ouvindo e cada visita rendia prata" % CaixaDeSomDaEsquina.PRECO_SOM
	botao_som_esquina.disabled = CaixaDeSomDaEsquina.comprada or Grana.grana < CaixaDeSomDaEsquina.PRECO_SOM
	botao_som_esquina.pressed.connect(func() -> void:
		CaixaDeSomDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_som_esquina)
	var botao_barril_adega := Button.new()
	botao_barril_adega.text = "BARRIL DE CARVALHO DA ADEGA (R$ %d) — cada visita rende +R$11 o barril de carvalho encostado no balcao da adega soltava aquele cheiro de madeira boa e a visita pedia uma dose so pra sentir o aroma e cada visita rendia prata" % BarrilDeCarvalhoDaAdega.PRECO_BARRIL
	botao_barril_adega.disabled = BarrilDeCarvalhoDaAdega.comprada or Grana.grana < BarrilDeCarvalhoDaAdega.PRECO_BARRIL
	botao_barril_adega.pressed.connect(func() -> void:
		BarrilDeCarvalhoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_barril_adega)
	var botao_balcao_ponto := Button.new()
	botao_balcao_ponto.text = "BALCAO DE FUMEWAY DO PONTO (R$ %d) — cada visita rende +R$11 o balcao de madeira clara do ponto ficava de frente pro campo e a visita encostava ali pra bater papo vendo o trigo la fora e cada visita rendia prata" % BalcaoDeFumewayDoPonto.PRECO_BALCAO
	botao_balcao_ponto.disabled = BalcaoDeFumewayDoPonto.comprada or Grana.grana < BalcaoDeFumewayDoPonto.PRECO_BALCAO
	botao_balcao_ponto.pressed.connect(func() -> void:
		BalcaoDeFumewayDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_balcao_ponto)
	var botao_rede_quintal := Button.new()
	botao_rede_quintal.text = "REDE DE DESCANSO DO QUINTAL (R$ %d) — cada visita rende +R$11 a rede de descanso no varal do quintal balancava no vento do campo e a visita deitava cinco minutos e nao queria mais levantar e cada visita rendia prata" % RedeDeDescansoDoQuintal.PRECO_REDE
	botao_rede_quintal.disabled = RedeDeDescansoDoQuintal.comprada or Grana.grana < RedeDeDescansoDoQuintal.PRECO_REDE
	botao_rede_quintal.pressed.connect(func() -> void:
		RedeDeDescansoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_rede_quintal)
	var botao_cavaco_bar := Button.new()
	botao_cavaco_bar.text = "CAVAQUINHO DO BAR (R$ %d) — cada visita rende +R$11 o cavaquinho encostado no balcao do bar puxava roda de samba no fim de tarde e a visita que sabia o refrao ficava ate fechar e cada visita rendia prata" % CavaquinhoDoBar.PRECO_CAVACO
	botao_cavaco_bar.disabled = CavaquinhoDoBar.comprada or Grana.grana < CavaquinhoDoBar.PRECO_CAVACO
	botao_cavaco_bar.pressed.connect(func() -> void:
		CavaquinhoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cavaco_bar)
	var botao_lampada_esquina := Button.new()
	botao_lampada_esquina.text = "LANTERNA VERDE DA ESQUINA (R$ %d) — cada visita rende +R$11 a lanterna verde no poste da esquina acendia a noite e virava ponto de encontro de quem voltava tarde e cada visita rendia prata" % LanternaVerdeDaEsquina.PRECO_LAMPADA
	botao_lampada_esquina.disabled = LanternaVerdeDaEsquina.comprada or Grana.grana < LanternaVerdeDaEsquina.PRECO_LAMPADA
	botao_lampada_esquina.pressed.connect(func() -> void:
		LanternaVerdeDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_lampada_esquina)
	var botao_tonel_adega := Button.new()
	botao_tonel_adega.text = "TONEL DOURADO DA ADEGA (R$ %d) — cada visita rende +R$11 o tonel dourado no fundo da adega guardava a dose especial do fim de semana e a visita que provava voltava na semana seguinte e cada visita rendia prata" % TonelDouradoDaAdega.PRECO_TONEL
	botao_tonel_adega.disabled = TonelDouradoDaAdega.comprada or Grana.grana < TonelDouradoDaAdega.PRECO_TONEL
	botao_tonel_adega.pressed.connect(func() -> void:
		TonelDouradoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_tonel_adega)
	var botao_placa_sw_ponto := Button.new()
	botao_placa_sw_ponto.text = "PLACA SMOKE WAY DO PONTO (R$ %d) — cada visita rende +R$11 a placa SMOKE WAY cravejada na fachada do ponto brilhava sob o sol do campo e a visita via de longe e ja vinha sabendo o que queria e cada visita rendia prata" % PlacaSmokeWayDoPonto.PRECO_PLACA_SW
	botao_placa_sw_ponto.disabled = PlacaSmokeWayDoPonto.comprada or Grana.grana < PlacaSmokeWayDoPonto.PRECO_PLACA_SW
	botao_placa_sw_ponto.pressed.connect(func() -> void:
		PlacaSmokeWayDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_placa_sw_ponto)

	var botao_varal_quintal := Button.new()
	botao_varal_quintal.text = "VARAL DE ROUPA DO QUINTAL (R$ %d) — cada visita rende +R$11 o varal de roupa no quintal estendia camiseta lavada no sol do campo e a visita chegava com cheiro de roupa limpa e ficava mais tempo e cada visita rendia prata" % VaralDeRoupaDoQuintal.PRECO_VARAL
	botao_varal_quintal.disabled = VaralDeRoupaDoQuintal.comprada or Grana.grana < VaralDeRoupaDoQuintal.PRECO_VARAL
	botao_varal_quintal.pressed.connect(func() -> void:
		VaralDeRoupaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_varal_quintal)

	var botao_fliperama_bar := Button.new()
	botao_fliperama_bar.text = "FLIPERAMA DO BAR (R$ %d) — cada visita rende +R$11 o fliperama no canto do bar puxava fila de quem queria bater o recorde do galo e a visita ficava jogando ate tarde e cada visita rendia prata" % FliperamaDoBar.PRECO_FLIPERAMA
	botao_fliperama_bar.disabled = FliperamaDoBar.comprada or Grana.grana < FliperamaDoBar.PRECO_FLIPERAMA
	botao_fliperama_bar.pressed.connect(func() -> void:
		FliperamaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_fliperama_bar)

	var botao_poste_esquina := Button.new()
	botao_poste_esquina.text = "POSTE DE LUZ DA ESQUINA (R$ %d) — cada visita rende +R$11 o poste de luz na esquina acendia a noite toda e a visita achava a esquina de longe e parava pra bater papo e cada visita rendia prata" % PosteDeLuzDaEsquina.PRECO_POSTE
	botao_poste_esquina.disabled = PosteDeLuzDaEsquina.comprada or Grana.grana < PosteDeLuzDaEsquina.PRECO_POSTE
	botao_poste_esquina.pressed.connect(func() -> void:
		PosteDeLuzDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_poste_esquina)

	var botao_estante_adega := Button.new()
	botao_estante_adega.text = "ESTANTE DE GARRAFAS DA ADEGA (R$ %d) — cada visita rende +R$11 a estante de garrafas na parede da adega mostrava o estoque todo arrumado e a visita confiava na prateleira e pedia sem medo e cada visita rendia prata" % EstanteDeGarrafasDaAdega.PRECO_ESTANTE
	botao_estante_adega.disabled = EstanteDeGarrafasDaAdega.comprada or Grana.grana < EstanteDeGarrafasDaAdega.PRECO_ESTANTE
	botao_estante_adega.pressed.connect(func() -> void:
		EstanteDeGarrafasDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_estante_adega)

	var botao_banco_ponto := Button.new()
	botao_banco_ponto.text = "BANCO DE PRACA DO PONTO (R$ %d) — cada visita rende +R$11 o banco de praca em frente ao ponto dava vista pro campo de trigo e a visita sentava pra esperar a vez conversando e cada visita rendia prata" % BancoDePracaDoPonto.PRECO_BANCO
	botao_banco_ponto.disabled = BancoDePracaDoPonto.comprada or Grana.grana < BancoDePracaDoPonto.PRECO_BANCO
	botao_banco_ponto.pressed.connect(func() -> void:
		BancoDePracaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_banco_ponto)

	var botao_horta_quintal := Button.new()
	botao_horta_quintal.text = "HORTA DA VOVO DO QUINTAL (R$ %d) — cada visita rende +R$11 a horta da vovo no quintal dava tempero pro cheiro da vila e a visita provava o cha de hortalica e queria a receita e cada visita rendia prata" % HortaDaVovoDoQuintal.PRECO_HORTA
	botao_horta_quintal.disabled = HortaDaVovoDoQuintal.comprada or Grana.grana < HortaDaVovoDoQuintal.PRECO_HORTA
	botao_horta_quintal.pressed.connect(func() -> void:
		HortaDaVovoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_horta_quintal)

	var botao_geladeira_bar := Button.new()
	botao_geladeira_bar.text = "GELADEIRA DO BAR (R$ %d) — cada visita rende +R$11 a geladeira branca do bar mantinha a gelada no ponto certo e a visita abria a porta e ja sentia o ar gelado e ficava mais uma e cada visita rendia prata" % GeladeiraDoBar.PRECO_GELADEIRA
	botao_geladeira_bar.disabled = GeladeiraDoBar.comprada or Grana.grana < GeladeiraDoBar.PRECO_GELADEIRA
	botao_geladeira_bar.pressed.connect(func() -> void:
		GeladeiraDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_geladeira_bar)

	var botao_caixa_esquina := Button.new()
	botao_caixa_esquina.text = "CAIXA DE CORREIO DA ESQUINA (R$ %d) — cada visita rende +R$11 a caixa de correio na esquina recebia carta de quem morava longe e a visita que escrevia voltava pra ler a resposta e cada visita rendia prata" % CaixaDeCorreioDaEsquina.PRECO_CAIXA
	botao_caixa_esquina.disabled = CaixaDeCorreioDaEsquina.comprada or Grana.grana < CaixaDeCorreioDaEsquina.PRECO_CAIXA
	botao_caixa_esquina.pressed.connect(func() -> void:
		CaixaDeCorreioDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_esquina)

	var botao_balanca_adega := Button.new()
	botao_balanca_adega.text = "BALANCA DA ADEGA (R$ %d) — cada visita rende +R$11 a balanca da adega pesava a compra na frente do fregues e a visita via que nada era caixinha de surpresa e voltava sempre e cada visita rendia prata" % BalancaDaAdega.PRECO_BALANCA
	botao_balanca_adega.disabled = BalancaDaAdega.comprada or Grana.grana < BalancaDaAdega.PRECO_BALANCA
	botao_balanca_adega.pressed.connect(func() -> void:
		BalancaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_balanca_adega)

	var botao_orelhao_ponto := Button.new()
	botao_orelhao_ponto.text = "ORELHAO DO PONTO (R$ %d) — cada visita rende +R$11 o orelhao na esquina do ponto tocava na hora do pao e a visita parava pra ligar pra familia e contava do cheiro da vila e cada visita rendia prata" % OrelhaoDoPonto.PRECO_ORELHAO
	botao_orelhao_ponto.disabled = OrelhaoDoPonto.comprada or Grana.grana < OrelhaoDoPonto.PRECO_ORELHAO
	botao_orelhao_ponto.pressed.connect(func() -> void:
		OrelhaoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_orelhao_ponto)
	var botao_barril_de_gelo_do_ponto := Button.new()
	botao_barril_de_gelo_do_ponto.text = "BARRIL DE GELO DO PONTO (R$ %d) — cada visita rende +R$11 o barril de gelo na porta do ponto esfriava as geladas a beira da calçada e a visita pegava a sua ja gelada e nao ia procurar em outro lugar e cada visita rendia prata" % BarrilDeGeloDoPonto.PRECO_BARRIL
	botao_barril_de_gelo_do_ponto.disabled = BarrilDeGeloDoPonto.comprada or Grana.grana < BarrilDeGeloDoPonto.PRECO_BARRIL
	botao_barril_de_gelo_do_ponto.pressed.connect(func() -> void:
		BarrilDeGeloDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_barril_de_gelo_do_ponto)
	var botao_toalha_vermelha_do_bar := Button.new()
	botao_toalha_vermelha_do_bar.text = "TOALHA VERMELHA DO BAR (R$ %d) — cada visita rende +R$11 a toalha vermelha xadrez no balcão do bar dava cara de casa pro boteco e a visita sentava como se fosse na mesa da mãe e cada visita rendia prata e cada visita rendia prata" % ToalhaVermelhaDoBar.PRECO_TOALHA
	botao_toalha_vermelha_do_bar.disabled = ToalhaVermelhaDoBar.comprada or Grana.grana < ToalhaVermelhaDoBar.PRECO_TOALHA
	botao_toalha_vermelha_do_bar.pressed.connect(func() -> void:
		ToalhaVermelhaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_toalha_vermelha_do_bar)
	var botao_bicicleta_da_esquina := Button.new()
	botao_bicicleta_da_esquina.text = "BICICLETA DA ESQUINA (R$ %d) — cada visita rende +R$11 a bicicleta encostada no poste da esquina com o capacete no guidão virava assunto de quem passava e a visita parava pra elogiar o batch e cada visita rendia prata e cada visita rendia prata" % BicicletaDaEsquina.PRECO_BICI
	botao_bicicleta_da_esquina.disabled = BicicletaDaEsquina.comprada or Grana.grana < BicicletaDaEsquina.PRECO_BICI
	botao_bicicleta_da_esquina.pressed.connect(func() -> void:
		BicicletaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_bicicleta_da_esquina)
	var botao_balde_da_adega := Button.new()
	botao_balde_da_adega.text = "BALDE DA ADEGA (R$ %d) — cada visita rende +R$11 o balde de gelo no balcão da adega segurava as garrafas do fregues da tarde e a visita via a sua gelada esperando e ficava pra conversar e cada visita rendia prata e cada visita rendia prata" % BaldeDaAdega.PRECO_BALDE
	botao_balde_da_adega.disabled = BaldeDaAdega.comprada or Grana.grana < BaldeDaAdega.PRECO_BALDE
	botao_balde_da_adega.pressed.connect(func() -> void:
		BaldeDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_balde_da_adega)
	var botao_pia_do_quintal := Button.new()
	botao_pia_do_quintal.text = "PIA DO QUINTAL (R$ %d) — cada visita rende +R$11 a pia de cimento no quintal lavava a louça da vila sob a mangueira e a visita que ajudava a lavar virava da família e cada visita rendia prata e cada visita rendia prata" % PiaDoQuintal.PRECO_PIA
	botao_pia_do_quintal.disabled = PiaDoQuintal.comprada or Grana.grana < PiaDoQuintal.PRECO_PIA
	botao_pia_do_quintal.pressed.connect(func() -> void:
		PiaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pia_do_quintal)
	var botao_radio_do_ponto := Button.new()
	botao_radio_do_ponto.text = "RADIO DO PONTO (R$ %d) — cada visita rende +R$11 o rádio velho no balcão do ponto tocava o jogo do time no volume certo e a visita que chegava pra ouvir ficava até o apito final e cada visita rendia prata e cada visita rendia prata" % RadioDoPonto.PRECO_RADIO
	botao_radio_do_ponto.disabled = RadioDoPonto.comprada or Grana.grana < RadioDoPonto.PRECO_RADIO
	botao_radio_do_ponto.pressed.connect(func() -> void:
		RadioDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_radio_do_ponto)
	var botao_jukebox_do_bar := Button.new()
	botao_jukebox_do_bar.text = "JUKEBOX DO BAR (R$ %d) — cada visita rende +R$11 a jukebox no fundo do bar tocava a escolha da visita por uma moeda e a roda de música no meio da noite puxava dança e cada visita rendia prata e cada visita rendia prata" % JukeboxDoBar.PRECO_JUKE
	botao_jukebox_do_bar.disabled = JukeboxDoBar.comprada or Grana.grana < JukeboxDoBar.PRECO_JUKE
	botao_jukebox_do_bar.pressed.connect(func() -> void:
		JukeboxDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_jukebox_do_bar)
	var botao_bola_de_gude_da_esquina := Button.new()
	botao_bola_de_gude_da_esquina.text = "BOLA DE GUDE DA ESQUINA (R$ %d) — cada visita rende +R$11 as bolas de gude desenhadas na calçada da esquina chamavam a meninada da vila pra rodada e os pais que vinham buscar ficavam vendo o jogo e cada visita rendia prata e cada visita rendia prata" % BolaDeGudeDaEsquina.PRECO_GUDE
	botao_bola_de_gude_da_esquina.disabled = BolaDeGudeDaEsquina.comprada or Grana.grana < BolaDeGudeDaEsquina.PRECO_GUDE
	botao_bola_de_gude_da_esquina.pressed.connect(func() -> void:
		BolaDeGudeDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_bola_de_gude_da_esquina)
	var botao_vela_da_adega := Button.new()
	botao_vela_da_adega.text = "VELA DA ADEGA (R$ %d) — cada visita rende +R$11 a vela de cera na mesa da adega acendia quando escurecia e o fregues da última dose ficava pro papo a luz de vela e cada visita rendia prata e cada visita rendia prata" % VelaDaAdega.PRECO_VELA
	botao_vela_da_adega.disabled = VelaDaAdega.comprada or Grana.grana < VelaDaAdega.PRECO_VELA
	botao_vela_da_adega.pressed.connect(func() -> void:
		VelaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_vela_da_adega)
	var botao_mesa_do_quintal := Button.new()
	botao_mesa_do_quintal.text = "MESA DO QUINTAL (R$ %d) — cada visita rende +R$11 a mesa de madeira grossa debaixo da árvore do quintal recebia o café da tarde da vila e a visita que sentava nela não queria saber de ir embora e cada visita rendia prata e cada visita rendia prata" % MesaDoQuintal.PRECO_MESA
	botao_mesa_do_quintal.disabled = MesaDoQuintal.comprada or Grana.grana < MesaDoQuintal.PRECO_MESA
	botao_mesa_do_quintal.pressed.connect(func() -> void:
		MesaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_mesa_do_quintal)
	var botao_prateleira_do_ponto := Button.new()
	botao_prateleira_do_ponto.text = "PRATELEIRA DO PONTO (R$ %d) — cada visita rende +R$11 a prateleira de madeira na parede do ponto expunha as latinhas de requeijao e o mel da vila e a visita comprava um pote por impulso e cada visita rendia prata" % PrateleiraDoPonto.PRECO_PRATELEIRA
	botao_prateleira_do_ponto.disabled = PrateleiraDoPonto.comprada or Grana.grana < PrateleiraDoPonto.PRECO_PRATELEIRA
	botao_prateleira_do_ponto.pressed.connect(func() -> void:
		PrateleiraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_prateleira_do_ponto)
	var botao_porta_chaves_do_bar := Button.new()
	botao_porta_chaves_do_bar.text = "PORTA-CHAVES DO BAR (R$ %d) — cada visita rende +R$11 o porta-chaves de couro atrás do balcão do bar guardava a chave do boteco com fita vermelha e a visita que esquecia a chave dormia na calçada segura e cada visita rendia prata" % PortaChavesDoBar.PRECO_CHAVES
	botao_porta_chaves_do_bar.disabled = PortaChavesDoBar.comprada or Grana.grana < PortaChavesDoBar.PRECO_CHAVES
	botao_porta_chaves_do_bar.pressed.connect(func() -> void:
		PortaChavesDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_chaves_do_bar)
	var botao_floreira_da_esquina := Button.new()
	botao_floreira_da_esquina.text = "FLOREIRA DA ESQUINA (R$ %d) — cada visita rende +R$11 a floreira de cimento no canto da esquina dava cor com os cravos da vizinha e a visita parava pra cheirar e começava o papo e cada visita rendia prata" % FloreiraDaEsquina.PRECO_FLOREIRA
	botao_floreira_da_esquina.disabled = FloreiraDaEsquina.comprada or Grana.grana < FloreiraDaEsquina.PRECO_FLOREIRA
	botao_floreira_da_esquina.pressed.connect(func() -> void:
		FloreiraDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_floreira_da_esquina)
	var botao_porta_guardanapo_da_adega := Button.new()
	botao_porta_guardanapo_da_adega.text = "PORTA-GUARDANAPO DA ADEGA (R$ %d) — cada visita rende +R$11 o porta-guardanapo de lata na mesa da adega segurava o guardanapo de papel da semana e a visita limpava a boca e pedia mais uma dose e cada visita rendia prata" % PortaGuardanapoDaAdega.PRECO_GUARDANAPO
	botao_porta_guardanapo_da_adega.disabled = PortaGuardanapoDaAdega.comprada or Grana.grana < PortaGuardanapoDaAdega.PRECO_GUARDANAPO
	botao_porta_guardanapo_da_adega.pressed.connect(func() -> void:
		PortaGuardanapoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_guardanapo_da_adega)
	var botao_vassoura_do_quintal := Button.new()
	botao_vassoura_do_quintal.text = "VASSOURA DO QUINTAL (R$ %d) — cada visita rende +R$11 a vassoura de galho encostada no portão do quintal varria a calçada todo dia e a visita chegava com a entrada limpa e já entrava bem humorada e cada visita rendia prata" % VassouraDoQuintal.PRECO_VASSOURA
	botao_vassoura_do_quintal.disabled = VassouraDoQuintal.comprada or Grana.grana < VassouraDoQuintal.PRECO_VASSOURA
	botao_vassoura_do_quintal.pressed.connect(func() -> void:
		VassouraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_vassoura_do_quintal)
	var botao_mural_de_avisos_do_ponto := Button.new()
	botao_mural_de_avisos_do_ponto.text = "MURAL DE AVISOS DO PONTO (R$ %d) — cada visita rende +R$11 o mural de cortiça na parede do ponto pregava o aviso da partida de futebol da vila e a visita liu o mural e ficava pro jogo e cada visita rendia prata" % MuralDeAvisosDoPonto.PRECO_MURAL
	botao_mural_de_avisos_do_ponto.disabled = MuralDeAvisosDoPonto.comprada or Grana.grana < MuralDeAvisosDoPonto.PRECO_MURAL
	botao_mural_de_avisos_do_ponto.pressed.connect(func() -> void:
		MuralDeAvisosDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_mural_de_avisos_do_ponto)
	var botao_placa_de_saida_do_bar := Button.new()
	botao_placa_de_saida_do_bar.text = "PLACA DE SAIDA DO BAR (R$ %d) — cada visita rende +R$11 a placa de SAIDA luminosa acima da porta do bar mostrava o caminho pro fregues bêbado e a visita saia pela porta certa sem derrubar o copo e cada visita rendia prata" % PlacaDeSaidaDoBar.PRECO_SAIDA
	botao_placa_de_saida_do_bar.disabled = PlacaDeSaidaDoBar.comprada or Grana.grana < PlacaDeSaidaDoBar.PRECO_SAIDA
	botao_placa_de_saida_do_bar.pressed.connect(func() -> void:
		PlacaDeSaidaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_placa_de_saida_do_bar)
	var botao_lixeira_da_esquina := Button.new()
	botao_lixeira_da_esquina.text = "LIXEIRA DA ESQUINA (R$ %d) — cada visita rende +R$11 a lixeira pintada de verde no canto da esquina mantinha a calçada limpa da vila e a visita que jogava o papel no lugar certo elogiava a quadra e cada visita rendia prata" % LixeiraDaEsquina.PRECO_LIXEIRA
	botao_lixeira_da_esquina.disabled = LixeiraDaEsquina.comprada or Grana.grana < LixeiraDaEsquina.PRECO_LIXEIRA
	botao_lixeira_da_esquina.pressed.connect(func() -> void:
		LixeiraDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_lixeira_da_esquina)
	var botao_cumbuca_da_adega := Button.new()
	botao_cumbuca_da_adega.text = "CUMBUCA DA ADEGA (R$ %d) — cada visita rende +R$11 a cumbuca de barro na mesa da adega servia o amendoim torrado da casa e a visita que provava ficava pro segundo gole e cada visita rendia prata" % CumbucaDaAdega.PRECO_CUMBUCA
	botao_cumbuca_da_adega.disabled = CumbucaDaAdega.comprada or Grana.grana < CumbucaDaAdega.PRECO_CUMBUCA
	botao_cumbuca_da_adega.pressed.connect(func() -> void:
		CumbucaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_cumbuca_da_adega)
	var botao_portao_novo_do_quintal := Button.new()
	botao_portao_novo_do_quintal.text = "PORTAO NOVO DO QUINTAL (R$ %d) — cada visita rende +R$11 o portão novo de ferro pintado de azul do quintal não rangia mais e a visita entrava sem anunciar e sem susto e cada visita rendia prata" % PortaoNovoDoQuintal.PRECO_PORTAO
	botao_portao_novo_do_quintal.disabled = PortaoNovoDoQuintal.comprada or Grana.grana < PortaoNovoDoQuintal.PRECO_PORTAO
	botao_portao_novo_do_quintal.pressed.connect(func() -> void:
		PortaoNovoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_portao_novo_do_quintal)
	var botao_ventilador_de_teto_do_ponto := Button.new()
	botao_ventilador_de_teto_do_ponto.text = "VENTILADOR DE TETO DO PONTO (R$ %d) — cada visita rende +R$11 o ventilador de teto com a hélice torta girava sobre as mesas do ponto e a visita sentava embaixo dele na tarde quente e ficava o dobro do tempo e cada visita rendia prata" % VentiladorDeTetoDoPonto.PRECO_VENTILADOR
	botao_ventilador_de_teto_do_ponto.disabled = VentiladorDeTetoDoPonto.comprada or Grana.grana < VentiladorDeTetoDoPonto.PRECO_VENTILADOR
	botao_ventilador_de_teto_do_ponto.pressed.connect(func() -> void:
		VentiladorDeTetoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_ventilador_de_teto_do_ponto)
	var botao_espelho_do_bar := Button.new()
	botao_espelho_do_bar.text = "ESPELHO DO BAR (R$ %d) — cada visita rende +R$11 o espelho grande atrás do balcão do bar devolvia o sorriso de quem tomava a primeira e a visita se olhava arrumava o cabelo e pedia mais uma e cada visita rendia prata" % EspelhoDoBar.PRECO_ESPELHO
	botao_espelho_do_bar.disabled = EspelhoDoBar.comprada or Grana.grana < EspelhoDoBar.PRECO_ESPELHO
	botao_espelho_do_bar.pressed.connect(func() -> void:
		EspelhoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_espelho_do_bar)
	var botao_ferradura_da_esquina := Button.new()
	botao_ferradura_da_esquina.text = "FERRADURA DA ESQUINA (R$ %d) — cada visita rende +R$11 a ferradura enferrujada pendurada no poste da esquina era amuleto de sorte da quadra e a visita tocava nela antes de seguir viagem e cada visita rendia prata" % FerraduraDaEsquina.PRECO_FERRADURA
	botao_ferradura_da_esquina.disabled = FerraduraDaEsquina.comprada or Grana.grana < FerraduraDaEsquina.PRECO_FERRADURA
	botao_ferradura_da_esquina.pressed.connect(func() -> void:
		FerraduraDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_ferradura_da_esquina)
	var botao_cesto_de_vime_da_adega := Button.new()
	botao_cesto_de_vime_da_adega.text = "CESTO DE VIME DA ADEGA (R$ %d) — cada visita rende +R$11 o cesto de vime no balcão da adega entregava a compra com cheiro de palha boa e a visita levava o cesto pra casa e voltava pra devolver e cada visita rendia prata" % CestoDeVimeDaAdega.PRECO_CESTO
	botao_cesto_de_vime_da_adega.disabled = CestoDeVimeDaAdega.comprada or Grana.grana < CestoDeVimeDaAdega.PRECO_CESTO
	botao_cesto_de_vime_da_adega.pressed.connect(func() -> void:
		CestoDeVimeDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_cesto_de_vime_da_adega)
	var botao_comedouro_do_quintal := Button.new()
	botao_comedouro_do_quintal.text = "COMEDOURO DO QUINTAL (R$ %d) — cada visita rende +R$11 o comedouro de barro no quintal alimentava o cachorro da vila e a visita chegava e era recebida com rabo abanando e sorriso e cada visita rendia prata" % ComedouroDoQuintal.PRECO_COMEDOURO
	botao_comedouro_do_quintal.disabled = ComedouroDoQuintal.comprada or Grana.grana < ComedouroDoQuintal.PRECO_COMEDOURO
	botao_comedouro_do_quintal.pressed.connect(func() -> void:
		ComedouroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_comedouro_do_quintal)
	var botao_quadro_do_time_do_ponto := Button.new()
	botao_quadro_do_time_do_ponto.text = "QUADRO DO TIME DO PONTO (R$ %d) — cada visita rende +R$11 o quadro com a foto do time da vila de 1985 na parede do ponto puxava história antiga e a visita contava o gol que viu e não saia mais e cada visita rendia prata" % QuadroDoTimeDoPonto.PRECO_QUADRO
	botao_quadro_do_time_do_ponto.disabled = QuadroDoTimeDoPonto.comprada or Grana.grana < QuadroDoTimeDoPonto.PRECO_QUADRO
	botao_quadro_do_time_do_ponto.pressed.connect(func() -> void:
		QuadroDoTimeDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_quadro_do_time_do_ponto)
	var botao_abridor_de_parede_do_bar := Button.new()
	botao_abridor_de_parede_do_bar.text = "ABRIDOR DE PAREDE DO BAR (R$ %d) — cada visita rende +R$11 o abridor parafusado na porta do bar abria a gelada com um estalo e o som do estalo chamava o próximo da fila e cada visita rendia prata" % AbridorDeParedeDoBar.PRECO_ABRIDOR
	botao_abridor_de_parede_do_bar.disabled = AbridorDeParedeDoBar.comprada or Grana.grana < AbridorDeParedeDoBar.PRECO_ABRIDOR
	botao_abridor_de_parede_do_bar.pressed.connect(func() -> void:
		AbridorDeParedeDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_abridor_de_parede_do_bar)
	var botao_guitarra_da_esquina := Button.new()
	botao_guitarra_da_esquina.text = "GUITARRA DA ESQUINA (R$ %d) — cada visita rende +R$11 a guitarra emprestada encostada no muro da esquina virava roda de música no sábado e a visita que sabia um solo ficava a noite toda e cada visita rendia prata" % GuitarraDaEsquina.PRECO_GUITARRA
	botao_guitarra_da_esquina.disabled = GuitarraDaEsquina.comprada or Grana.grana < GuitarraDaEsquina.PRECO_GUITARRA
	botao_guitarra_da_esquina.pressed.connect(func() -> void:
		GuitarraDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_guitarra_da_esquina)
	var botao_abajur_da_adega := Button.new()
	botao_abajur_da_adega.text = "ABAJUR DA ADEGA (R$ %d) — cada visita rende +R$11 o abajur de pano nas mesas da adega deixava a luz amarela e o papo longo e a visita perdia a hora sem perceber e cada visita rendia prata" % AbajurDaAdega.PRECO_ABAJUR
	botao_abajur_da_adega.disabled = AbajurDaAdega.comprada or Grana.grana < AbajurDaAdega.PRECO_ABAJUR
	botao_abajur_da_adega.pressed.connect(func() -> void:
		AbajurDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_abajur_da_adega)
	var botao_cadeira_de_balanco_do_quintal := Button.new()
	botao_cadeira_de_balanco_do_quintal.text = "CADEIRA DE BALANCO DO QUINTAL (R$ %d) — cada visita rende +R$11 a cadeira de balanço na varanda do quintal balançava devagar no vento da tarde e a visita que sentava nela cochilava feliz e cada visita rendia prata" % CadeiraDeBalancoDoQuintal.PRECO_BALANCO
	botao_cadeira_de_balanco_do_quintal.disabled = CadeiraDeBalancoDoQuintal.comprada or Grana.grana < CadeiraDeBalancoDoQuintal.PRECO_BALANCO
	botao_cadeira_de_balanco_do_quintal.pressed.connect(func() -> void:
		CadeiraDeBalancoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cadeira_de_balanco_do_quintal)
	var botao_espiral_do_ponto := Button.new()
	botao_espiral_do_ponto.text = "ESPIRAL DO PONTO (R$ %d) — cada visita rende +R$11 o espiral verde pendurado no alpendre do ponto espantava o mosquito da tarde e a visita ficava na mesa de fora sem se coçar e cada visita rendia prata" % EspiralDoPonto.PRECO_ESPIRAL
	botao_espiral_do_ponto.disabled = EspiralDoPonto.comprada or Grana.grana < EspiralDoPonto.PRECO_ESPIRAL
	botao_espiral_do_ponto.pressed.connect(func() -> void:
		EspiralDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_espiral_do_ponto)
	var botao_palpiteiro_do_bar := Button.new()
	botao_palpiteiro_do_bar.text = "PALPITEIRO DO BAR (R$ %d) — cada visita rende +R$11 o caderninho de palpite no balcão do bar guardava o placar que cada um chutava pro jogo de domingo e quem acertava ganhava a gelada da casa e cada visita rendia prata" % PalpiteiroDoBar.PRECO_PALPITE
	botao_palpiteiro_do_bar.disabled = PalpiteiroDoBar.comprada or Grana.grana < PalpiteiroDoBar.PRECO_PALPITE
	botao_palpiteiro_do_bar.pressed.connect(func() -> void:
		PalpiteiroDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_palpiteiro_do_bar)
	var botao_grafite_da_esquina := Button.new()
	botao_grafite_da_esquina.text = "GRAFITE DA ESQUINA (R$ %d) — cada visita rende +R$11 o grafite do menino de boné no muro da esquina virava ponto de foto e a visita tirava retrato e contava que veio pela arte e cada visita rendia prata" % GrafiteDaEsquina.PRECO_GRAFITE
	botao_grafite_da_esquina.disabled = GrafiteDaEsquina.comprada or Grana.grana < GrafiteDaEsquina.PRECO_GRAFITE
	botao_grafite_da_esquina.pressed.connect(func() -> void:
		GrafiteDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_grafite_da_esquina)
	var botao_tampa_de_barro_da_adega := Button.new()
	botao_tampa_de_barro_da_adega.text = "TAMPA DE BARRO DA ADEGA (R$ %d) — cada visita rende +R$11 a tampa de barro assado no gargalo da garrafa da adega vedava a gelada do jeito do tempo da vovo e o fregues antigo pedia a garrafa com tampa e cada visita rendia prata" % TampaDeBarroDaAdega.PRECO_TAMPA
	botao_tampa_de_barro_da_adega.disabled = TampaDeBarroDaAdega.comprada or Grana.grana < TampaDeBarroDaAdega.PRECO_TAMPA
	botao_tampa_de_barro_da_adega.pressed.connect(func() -> void:
		TampaDeBarroDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_tampa_de_barro_da_adega)
	var botao_regador_do_quintal := Button.new()
	botao_regador_do_quintal.text = "REGADOR DO QUINTAL (R$ %d) — cada visita rende +R$11 o regador de latinha furada no quintal molhava as mudas na hora certa e a visita que chegava regava uma planta e se sentia dona de um canto e cada visita rendia prata" % RegadorDoQuintal.PRECO_REGADOR
	botao_regador_do_quintal.disabled = RegadorDoQuintal.comprada or Grana.grana < RegadorDoQuintal.PRECO_REGADOR
	botao_regador_do_quintal.pressed.connect(func() -> void:
		RegadorDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_regador_do_quintal)
	var botao_livro_de_contas_do_ponto := Button.new()
	botao_livro_de_contas_do_ponto.text = "LIVRO DE CONTAS DO PONTO (R$ %d) — cada visita rende +R$11 o livro de contas de capa dura no balcão do ponto anotava o fiado da vila com nome e data e a visita que pagava o fiado saia de cabeça erguida e cada visita rendia prata" % LivroDeContasDoPonto.PRECO_LIVRO
	botao_livro_de_contas_do_ponto.disabled = LivroDeContasDoPonto.comprada or Grana.grana < LivroDeContasDoPonto.PRECO_LIVRO
	botao_livro_de_contas_do_ponto.pressed.connect(func() -> void:
		LivroDeContasDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_livro_de_contas_do_ponto)
	var botao_cortininha_do_bar := Button.new()
	botao_cortininha_do_bar.text = "CORTININHA DO BAR (R$ %d) — cada visita rende +R$11 a cortininha de renda na janela do bar deixava entrar a luz da tarde em pedaços e a visita sentava no feixe de luz e pedia a última e cada visita rendia prata" % CortininhaDoBar.PRECO_CORTININHA
	botao_cortininha_do_bar.disabled = CortininhaDoBar.comprada or Grana.grana < CortininhaDoBar.PRECO_CORTININHA
	botao_cortininha_do_bar.pressed.connect(func() -> void:
		CortininhaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cortininha_do_bar)
	var botao_tabuleiro_de_dama_da_esquina := Button.new()
	botao_tabuleiro_de_dama_da_esquina.text = "TABULEIRO DE DAMA DA ESQUINA (R$ %d) — cada visita rende +R$11 o tabuleiro de dama pintado na caixa de banana da esquina puxava campeonato de calçada e a rodada de espectadores não deixava ninguém ir embora e cada visita rendia prata" % TabuleiroDeDamaDaEsquina.PRECO_DAMA
	botao_tabuleiro_de_dama_da_esquina.disabled = TabuleiroDeDamaDaEsquina.comprada or Grana.grana < TabuleiroDeDamaDaEsquina.PRECO_DAMA
	botao_tabuleiro_de_dama_da_esquina.pressed.connect(func() -> void:
		TabuleiroDeDamaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_tabuleiro_de_dama_da_esquina)
	var botao_viola_da_adega := Button.new()
	botao_viola_da_adega.text = "VIOLA DA ADEGA (R$ %d) — cada visita rende +R$11 a viola de dez cordas pendurada na parede da adega tocava moda de viola na sexta e o fregues cantava baixinho junto e pedia mais uma e cada visita rendia prata" % ViolaDaAdega.PRECO_VIOLA
	botao_viola_da_adega.disabled = ViolaDaAdega.comprada or Grana.grana < ViolaDaAdega.PRECO_VIOLA
	botao_viola_da_adega.pressed.connect(func() -> void:
		ViolaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_viola_da_adega)
	var botao_banco_de_tronco_do_quintal := Button.new()
	botao_banco_de_tronco_do_quintal.text = "BANCO DE TRONCO DO QUINTAL (R$ %d) — cada visita rende +R$11 o banco de tronco de aroeira em volta da árvore do quintal sentava a roda da tarde inteira e ninguém ficava de pé e cada visita rendia prata" % BancoDeTroncoDoQuintal.PRECO_BANCO
	botao_banco_de_tronco_do_quintal.disabled = BancoDeTroncoDoQuintal.comprada or Grana.grana < BancoDeTroncoDoQuintal.PRECO_BANCO
	botao_banco_de_tronco_do_quintal.pressed.connect(func() -> void:
		BancoDeTroncoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_banco_de_tronco_do_quintal)
	var botao_porta_bilhete_do_ponto := Button.new()
	botao_porta_bilhete_do_ponto.text = "PORTA-BILHETE DO PONTO (R$ %d) — cada visita rende +R$11 a portinhola de bilhetes na parede do ponto trocava recado entre a moçada da vila e a visita que lia o bilhete engraçado ficava rindo na mesa e cada visita rendia prata" % PortaBilheteDoPonto.PRECO_BILHETE
	botao_porta_bilhete_do_ponto.disabled = PortaBilheteDoPonto.comprada or Grana.grana < PortaBilheteDoPonto.PRECO_BILHETE
	botao_porta_bilhete_do_ponto.pressed.connect(func() -> void:
		PortaBilheteDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_bilhete_do_ponto)
	var botao_quadro_de_recorde_do_bar := Button.new()
	botao_quadro_de_recorde_do_bar.text = "QUADRO DE RECORDE DO BAR (R$ %d) — cada visita rende +R$11 o quadro de giz com os recordes do fliperama do bar despertava rivalidade boa e a visita jogava mais uma ficha pra subir no quadro e cada visita rendia prata" % QuadroDeRecordeDoBar.PRECO_RECORDE
	botao_quadro_de_recorde_do_bar.disabled = QuadroDeRecordeDoBar.comprada or Grana.grana < QuadroDeRecordeDoBar.PRECO_RECORDE
	botao_quadro_de_recorde_do_bar.pressed.connect(func() -> void:
		QuadroDeRecordeDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_quadro_de_recorde_do_bar)
	var botao_faixa_de_pedestre_da_esquina := Button.new()
	botao_faixa_de_pedestre_da_esquina.text = "FAIXA DE PEDESTRE DA ESQUINA (R$ %d) — cada visita rende +R$11 a faixa de pedestre repintada em frente a esquina deixava a travessia segura e a mae da vila parava pra agradecer e puxava papo e cada visita rendia prata" % FaixaDePedestreDaEsquina.PRECO_FAIXA
	botao_faixa_de_pedestre_da_esquina.disabled = FaixaDePedestreDaEsquina.comprada or Grana.grana < FaixaDePedestreDaEsquina.PRECO_FAIXA
	botao_faixa_de_pedestre_da_esquina.pressed.connect(func() -> void:
		FaixaDePedestreDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_faixa_de_pedestre_da_esquina)
	var botao_garrafao_de_vidro_da_adega := Button.new()
	botao_garrafao_de_vidro_da_adega.text = "GARRAFÃO DE VIDRO DA ADEGA (R$ %d) — cada visita rende +R$11 o garrafão de vidro de vinte litros no balcão da adega mostrava a cor da cana da semana e o fregues olhava a cor e pedia a dose da semana e cada visita rendia prata" % GarrafaoDeVidroDaAdega.PRECO_GARRAFAO
	botao_garrafao_de_vidro_da_adega.disabled = GarrafaoDeVidroDaAdega.comprada or Grana.grana < GarrafaoDeVidroDaAdega.PRECO_GARRAFAO
	botao_garrafao_de_vidro_da_adega.pressed.connect(func() -> void:
		GarrafaoDeVidroDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_garrafao_de_vidro_da_adega)
	var botao_caminho_de_pedra_do_quintal := Button.new()
	botao_caminho_de_pedra_do_quintal.text = "CAMINHO DE PEDRA DO QUINTAL (R$ %d) — cada visita rende +R$11 o caminho de pedras do portao ate a porta do quintal nao virava lama na chuva e a visita chegava com o sapato limpo e o bom humor junto e cada visita rendia prata" % CaminhoDePedraDoQuintal.PRECO_CAMINHO
	botao_caminho_de_pedra_do_quintal.disabled = CaminhoDePedraDoQuintal.comprada or Grana.grana < CaminhoDePedraDoQuintal.PRECO_CAMINHO
	botao_caminho_de_pedra_do_quintal.pressed.connect(func() -> void:
		CaminhoDePedraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_caminho_de_pedra_do_quintal)
	var botao_padeira_do_ponto := Button.new()
	botao_padeira_do_ponto.text = "PADEIRA DO PONTO (R$ %d) — cada visita rende +R$11 a padeira da vila deixava o pão da manhã na janela do ponto e o cheiro de pão quente puxava fila antes do sol nascer e cada visita rendia prata" % PadeiraDoPonto.PRECO_PADEIRA
	botao_padeira_do_ponto.disabled = PadeiraDoPonto.comprada or Grana.grana < PadeiraDoPonto.PRECO_PADEIRA
	botao_padeira_do_ponto.pressed.connect(func() -> void:
		PadeiraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_padeira_do_ponto)
	var botao_porta_dentes_do_bar := Button.new()
	botao_porta_dentes_do_bar.text = "PORTA-DENTES DO BAR (R$ %d) — cada visita rende +R$11 o porta-dentes de porcelana atrás do balcão do bar guardava o dente de ouro do seu Zé e a história do dente rendia uma rodada inteira de conversa e cada visita rendia prata" % PortaDentesDoBar.PRECO_DENTES
	botao_porta_dentes_do_bar.disabled = PortaDentesDoBar.comprada or Grana.grana < PortaDentesDoBar.PRECO_DENTES
	botao_porta_dentes_do_bar.pressed.connect(func() -> void:
		PortaDentesDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_dentes_do_bar)
	var botao_campainha_da_esquina := Button.new()
	botao_campainha_da_esquina.text = "CAMPAINHA DA ESQUINA (R$ %d) — cada visita rende +R$11 a campainha de metal no muro da esquina avisava a chegada do vizinho e o toque curto chamava todo mundo pra janela e cada visita rendia prata" % CampainhaDaEsquina.PRECO_CAMPAINHA
	botao_campainha_da_esquina.disabled = CampainhaDaEsquina.comprada or Grana.grana < CampainhaDaEsquina.PRECO_CAMPAINHA
	botao_campainha_da_esquina.pressed.connect(func() -> void:
		CampainhaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_campainha_da_esquina)
	var botao_castical_da_adega := Button.new()
	botao_castical_da_adega.text = "CASTICAL DA ADEGA (R$ %d) — cada visita rende +R$11 o castical de lata na mesa da adega segurava a vela firme no vento da porta e a luz parada deixava o papo comprido e cada visita rendia prata" % CasticalDaAdega.PRECO_CASTICAL
	botao_castical_da_adega.disabled = CasticalDaAdega.comprada or Grana.grana < CasticalDaAdega.PRECO_CASTICAL
	botao_castical_da_adega.pressed.connect(func() -> void:
		CasticalDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_castical_da_adega)
	var botao_lampiao_de_querosene_do_quintal := Button.new()
	botao_lampiao_de_querosene_do_quintal.text = "LAMPIAO DO QUINTAL (R$ %d) — cada visita rende +R$11 o lampião de querosene no poste do quintal acendia ao anoitecer e a visita que chegava tarde achava a porta acesa e o café pronto e cada visita rendia prata" % LampiaoDeQueroseneDoQuintal.PRECO_LAMPIAO
	botao_lampiao_de_querosene_do_quintal.disabled = LampiaoDeQueroseneDoQuintal.comprada or Grana.grana < LampiaoDeQueroseneDoQuintal.PRECO_LAMPIAO
	botao_lampiao_de_querosene_do_quintal.pressed.connect(func() -> void:
		LampiaoDeQueroseneDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_lampiao_de_querosene_do_quintal)
	var botao_bandeija_do_ponto := Button.new()
	botao_bandeija_do_ponto.text = "BANDEIJA DO PONTO (R$ %d) — cada visita rende +R$11 a bandeija de alumínio no balcão do ponto servia o café com o pão juntos e a visita que recebia na bandeija se sentia cliente de casa e cada visita rendia prata" % BandeijaDoPonto.PRECO_BANDEIJA
	botao_bandeija_do_ponto.disabled = BandeijaDoPonto.comprada or Grana.grana < BandeijaDoPonto.PRECO_BANDEIJA
	botao_bandeija_do_ponto.pressed.connect(func() -> void:
		BandeijaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_bandeija_do_ponto)
	var botao_cesto_de_lata_do_bar := Button.new()
	botao_cesto_de_lata_do_bar.text = "CESTO DE LATA DO BAR (R$ %d) — cada visita rende +R$11 o cesto de lata galvanizado no canto do bar recolhia as tampinhas de gelada e a visita que acertava a tampinha no cesto ganhava aplauso da roda e cada visita rendia prata" % CestoDeLataDoBar.PRECO_CESTO
	botao_cesto_de_lata_do_bar.disabled = CestoDeLataDoBar.comprada or Grana.grana < CestoDeLataDoBar.PRECO_CESTO
	botao_cesto_de_lata_do_bar.pressed.connect(func() -> void:
		CestoDeLataDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cesto_de_lata_do_bar)
	var botao_caixa_dagua_da_esquina := Button.new()
	botao_caixa_dagua_da_esquina.text = "CAIXA D'AGUA DA ESQUINA (R$ %d) — cada visita rende +R$11 a caixa d'agua pintada de azul no alto da esquina era o marco da quadra e quem voltava pra vila sabia que tinha chegado quando via ela e cada visita rendia prata" % CaixaDaguaDaEsquina.PRECO_CAIXADAGUA
	botao_caixa_dagua_da_esquina.disabled = CaixaDaguaDaEsquina.comprada or Grana.grana < CaixaDaguaDaEsquina.PRECO_CAIXADAGUA
	botao_caixa_dagua_da_esquina.pressed.connect(func() -> void:
		CaixaDaguaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_dagua_da_esquina)
	var botao_porta_tampa_da_adega := Button.new()
	botao_porta_tampa_da_adega.text = "PORTA-TAMPA DA ADEGA (R$ %d) — cada visita rende +R$11 o porta-tampa de madeira no balcão da adega guardava as tampinhas de cortiça da semana e o fregues colecionava a dele na mesa e cada visita rendia prata" % PortaTampaDaAdega.PRECO_PORTATAMPA
	botao_porta_tampa_da_adega.disabled = PortaTampaDaAdega.comprada or Grana.grana < PortaTampaDaAdega.PRECO_PORTATAMPA
	botao_porta_tampa_da_adega.pressed.connect(func() -> void:
		PortaTampaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_tampa_da_adega)
	var botao_pedra_da_sorte_do_quintal := Button.new()
	botao_pedra_da_sorte_do_quintal.text = "PEDRA DA SORTE DO QUINTAL (R$ %d) — cada visita rende +R$11 a pedra redonda na entrada do quintal era a sorte da casa e a visita que pisava nela ao entrar entrava rindo e apostava a colheita do dia e cada visita rendia prata" % PedraDaSorteDoQuintal.PRECO_PEDRA
	botao_pedra_da_sorte_do_quintal.disabled = PedraDaSorteDoQuintal.comprada or Grana.grana < PedraDaSorteDoQuintal.PRECO_PEDRA
	botao_pedra_da_sorte_do_quintal.pressed.connect(func() -> void:
		PedraDaSorteDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pedra_da_sorte_do_quintal)
	var botao_ferro_de_passar_do_ponto := Button.new()
	botao_ferro_de_passar_do_ponto.text = "FERRO DE PASSAR DO PONTO (R$ %d) — cada visita rende +R$11 o ferro de carvão no canto do ponto passava a camisa do fregues apressado e quem saia arrumado pra entrevista voltava com a boa notícia e cada visita rendia prata" % FerroDePassarDoPonto.PRECO_FERRO
	botao_ferro_de_passar_do_ponto.disabled = FerroDePassarDoPonto.comprada or Grana.grana < FerroDePassarDoPonto.PRECO_FERRO
	botao_ferro_de_passar_do_ponto.pressed.connect(func() -> void:
		FerroDePassarDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_ferro_de_passar_do_ponto)
	var botao_bola_de_bilhar_do_bar := Button.new()
	botao_bola_de_bilhar_do_bar.text = "BOLA DE BILHAR DO BAR (R$ %d) — cada visita rende +R$11 a bola oito encostada no balcão do bar era o trofeu da mesa de sinuca da noite e a visita que embolsava oito chamava a rodada e cada visita rendia prata" % BolaDeBilharDoBar.PRECO_BOLA
	botao_bola_de_bilhar_do_bar.disabled = BolaDeBilharDoBar.comprada or Grana.grana < BolaDeBilharDoBar.PRECO_BOLA
	botao_bola_de_bilhar_do_bar.pressed.connect(func() -> void:
		BolaDeBilharDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_bola_de_bilhar_do_bar)
	var botao_planta_pendurada_da_esquina := Button.new()
	botao_planta_pendurada_da_esquina.text = "PLANTA PENDURADA DA ESQUINA (R$ %d) — cada visita rende +R$11 a planta pendurada no beiral da esquina caia em cascata verde e a visita parava pra perguntar o nome dela e levava um mudinha de presente e cada visita rendia prata" % PlantaPenduradaDaEsquina.PRECO_PLANTA
	botao_planta_pendurada_da_esquina.disabled = PlantaPenduradaDaEsquina.comprada or Grana.grana < PlantaPenduradaDaEsquina.PRECO_PLANTA
	botao_planta_pendurada_da_esquina.pressed.connect(func() -> void:
		PlantaPenduradaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_planta_pendurada_da_esquina)
	var botao_cepo_de_corte_da_adega := Button.new()
	botao_cepo_de_corte_da_adega.text = "CEPO DE CORTE DA ADEGA (R$ %d) — cada visita rende +R$11 o cepo de madeira nobre na bancada da adega fatiava a cebola do tira-gosto na hora e o cheiro do corte abria o apetite da mesa e cada visita rendia prata" % CepoDeCorteDaAdega.PRECO_CEPO
	botao_cepo_de_corte_da_adega.disabled = CepoDeCorteDaAdega.comprada or Grana.grana < CepoDeCorteDaAdega.PRECO_CEPO
	botao_cepo_de_corte_da_adega.pressed.connect(func() -> void:
		CepoDeCorteDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_cepo_de_corte_da_adega)
	var botao_porta_ferramenta_do_quintal := Button.new()
	botao_porta_ferramenta_do_quintal.text = "PORTA-FERRAMENTA DO QUINTAL (R$ %d) — cada visita rende +R$11 o porta-ferramenta de pregos na parede do quintal tinha cada ferramenta no seu lugar e a visita que pedia emprestado devolvia no lugar certo e virava de confiança e cada visita rendia prata" % PortaFerramentaDoQuintal.PRECO_FERRAMENTA
	botao_porta_ferramenta_do_quintal.disabled = PortaFerramentaDoQuintal.comprada or Grana.grana < PortaFerramentaDoQuintal.PRECO_FERRAMENTA
	botao_porta_ferramenta_do_quintal.pressed.connect(func() -> void:
		PortaFerramentaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_ferramenta_do_quintal)
	var botao_coador_de_pano_do_ponto := Button.new()
	botao_coador_de_pano_do_ponto.text = "COADOR DE PANO DO PONTO (R$ %d) — cada visita rende +R$11 o coador de pano pendurado no gancho do ponto coava o café na hora e a visita que tomava o primeiro gole pedia a receita pra fazer em casa e cada visita rendia prata" % CoadorDePanoDoPonto.PRECO_COADOR
	botao_coador_de_pano_do_ponto.disabled = CoadorDePanoDoPonto.comprada or Grana.grana < CoadorDePanoDoPonto.PRECO_COADOR
	botao_coador_de_pano_do_ponto.pressed.connect(func() -> void:
		CoadorDePanoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_coador_de_pano_do_ponto)
	var botao_porta_guardanapo_do_bar := Button.new()
	botao_porta_guardanapo_do_bar.text = "PORTA-GUARDANAPO DO BAR (R$ %d) — cada visita rende +R$11 o porta-guardanapo de lata no balcão do bar segurava o guardanapo contra o vento da porta e a visita anotava o recado da rodada nele e cada visita rendia prata" % PortaGuardanapoDoBar.PRECO_GUARDANAPO
	botao_porta_guardanapo_do_bar.disabled = PortaGuardanapoDoBar.comprada or Grana.grana < PortaGuardanapoDoBar.PRECO_GUARDANAPO
	botao_porta_guardanapo_do_bar.pressed.connect(func() -> void:
		PortaGuardanapoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_guardanapo_do_bar)
	var botao_ponto_de_onibus_da_esquina := Button.new()
	botao_ponto_de_onibus_da_esquina.text = "PONTO DE ONIBUS DA ESQUINA (R$ %d) — cada visita rende +R$11 o ponto de ônibus com banco de cimento na esquina era o ponto de encontro da vila e a visita que esperava o busão ficava sabendo de tudo que rolava e cada visita rendia prata" % PontoDeOnibusDaEsquina.PRECO_ONIBUS
	botao_ponto_de_onibus_da_esquina.disabled = PontoDeOnibusDaEsquina.comprada or Grana.grana < PontoDeOnibusDaEsquina.PRECO_ONIBUS
	botao_ponto_de_onibus_da_esquina.pressed.connect(func() -> void:
		PontoDeOnibusDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_ponto_de_onibus_da_esquina)
	var botao_radio_velho_da_adega := Button.new()
	botao_radio_velho_da_adega.text = "RÁDIO VELHO DA ADEGA (R$ %d) — cada visita rende +R$11 o rádio de pilha no balcão da adega tocava a moda de viola da tarde e o fregues que cantarolava junto saia da adega mais leve e cada visita rendia prata" % RadioVelhoDaAdega.PRECO_RADIO
	botao_radio_velho_da_adega.disabled = RadioVelhoDaAdega.comprada or Grana.grana < RadioVelhoDaAdega.PRECO_RADIO
	botao_radio_velho_da_adega.pressed.connect(func() -> void:
		RadioVelhoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_radio_velho_da_adega)
	var botao_tanque_de_lavar_do_quintal := Button.new()
	botao_tanque_de_lavar_do_quintal.text = "TANQUE DE LAVAR DO QUINTAL (R$ %d) — cada visita rende +R$11 o tanque de cimento no canto do quintal lavava a roupa da semana com sabão de barra e a visita que chegava com a camisa suja saia emprestando uma limpa e cada visita rendia prata" % TanqueDeLavarDoQuintal.PRECO_TANQUE
	botao_tanque_de_lavar_do_quintal.disabled = TanqueDeLavarDoQuintal.comprada or Grana.grana < TanqueDeLavarDoQuintal.PRECO_TANQUE
	botao_tanque_de_lavar_do_quintal.pressed.connect(func() -> void:
		TanqueDeLavarDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_tanque_de_lavar_do_quintal)
	var botao_caderno_de_encomenda_do_ponto := Button.new()
	botao_caderno_de_encomenda_do_ponto.text = "CADERNO DE ENCOMENDA DO PONTO (R$ %d) — cada visita rende +R$11 o caderno de encomenda gasto no balcão do ponto guardava o pedido de bolo da festa e a visita que encomendava já virava cliente da próxima e cada visita rendia prata" % CadernoDeEncomendaDoPonto.PRECO_CADERNO
	botao_caderno_de_encomenda_do_ponto.disabled = CadernoDeEncomendaDoPonto.comprada or Grana.grana < CadernoDeEncomendaDoPonto.PRECO_CADERNO
	botao_caderno_de_encomenda_do_ponto.pressed.connect(func() -> void:
		CadernoDeEncomendaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_caderno_de_encomenda_do_ponto)
	var botao_porta_canudos_do_bar := Button.new()
	botao_porta_canudos_do_bar.text = "PORTA-CANUDOS DO BAR (R$ %d) — cada visita rende +R$11 o porta-canudos de latinha no balcão do bar tinha canudo pra toda gelada e a visita que pedia dois levava pro colega da mesa do fundo e cada visita rendia prata" % PortaCanudosDoBar.PRECO_CANUDOS
	botao_porta_canudos_do_bar.disabled = PortaCanudosDoBar.comprada or Grana.grana < PortaCanudosDoBar.PRECO_CANUDOS
	botao_porta_canudos_do_bar.pressed.connect(func() -> void:
		PortaCanudosDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_canudos_do_bar)
	var botao_orelhao_da_esquina := Button.new()
	botao_orelhao_da_esquina.text = "ORELHÃO DA ESQUINA (R$ %d) — cada visita rende +R$11 o orelhão azul na esquina era a linha direta da vila e a visita que ligava prã mãe contava que tava tudo bem e voltava sorrindo e cada visita rendia prata" % OrelhaoDaEsquina.PRECO_ORELHAO
	botao_orelhao_da_esquina.disabled = OrelhaoDaEsquina.comprada or Grana.grana < OrelhaoDaEsquina.PRECO_ORELHAO
	botao_orelhao_da_esquina.pressed.connect(func() -> void:
		OrelhaoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_orelhao_da_esquina)
	var botao_barril_de_vinagre_da_adega := Button.new()
	botao_barril_de_vinagre_da_adega.text = "BARRIL DE VINAGRE DA ADEGA (R$ %d) — cada visita rende +R$11 o barril de vinagre no fundo da adega temperava a salada do tira-gosto e o fregues que provava levava um vidrinho pra casa e cada visita rendia prata" % BarrilDeVinagreDaAdega.PRECO_BARRIL
	botao_barril_de_vinagre_da_adega.disabled = BarrilDeVinagreDaAdega.comprada or Grana.grana < BarrilDeVinagreDaAdega.PRECO_BARRIL
	botao_barril_de_vinagre_da_adega.pressed.connect(func() -> void:
		BarrilDeVinagreDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_barril_de_vinagre_da_adega)
	var botao_galinha_caipira_do_quintal := Button.new()
	botao_galinha_caipira_do_quintal.text = "GALINHA CAPIRA DO QUINTAL (R$ %d) — cada visita rende +R$11 a galinha caipira ciscando no quintal era o despertador da casa e a visita que acordava com o cacarejo já tomava café com ovo caipira fresquinho e cada visita rendia prata" % GalinhaCaipiraDoQuintal.PRECO_GALINHA
	botao_galinha_caipira_do_quintal.disabled = GalinhaCaipiraDoQuintal.comprada or Grana.grana < GalinhaCaipiraDoQuintal.PRECO_GALINHA
	botao_galinha_caipira_do_quintal.pressed.connect(func() -> void:
		GalinhaCaipiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_galinha_caipira_do_quintal)
	var botao_garrafa_termica_do_ponto := Button.new()
	botao_garrafa_termica_do_ponto.text = "GARRAFA TÉRMICA DO PONTO (R$ %d) — cada visita rende +R$11 a garrafa térmica listrada no balcão do ponto mantinha o café quente a tarde toda e a visita que chegava atrasada ainda bebia o café quentinho e cada visita rendia prata" % GarrafaTermicaDoPonto.PRECO_TERMICA
	botao_garrafa_termica_do_ponto.disabled = GarrafaTermicaDoPonto.comprada or Grana.grana < GarrafaTermicaDoPonto.PRECO_TERMICA
	botao_garrafa_termica_do_ponto.pressed.connect(func() -> void:
		GarrafaTermicaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_garrafa_termica_do_ponto)
	var botao_sinuca_de_lata_do_bar := Button.new()
	botao_sinuca_de_lata_do_bar.text = "SINUCA DE LATA DO BAR (R$ %d) — cada visita rende +R$11 a sinuca de lata no canto do bar era o passatempo da espera e a visita que fazia a cobra subir ganhava a vez na mesa de sinuca de verdade e cada visita rendia prata" % SinucaDeLataDoBar.PRECO_SINUCA
	botao_sinuca_de_lata_do_bar.disabled = SinucaDeLataDoBar.comprada or Grana.grana < SinucaDeLataDoBar.PRECO_SINUCA
	botao_sinuca_de_lata_do_bar.pressed.connect(func() -> void:
		SinucaDeLataDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_sinuca_de_lata_do_bar)
	var botao_banca_de_jornal_da_esquina := Button.new()
	botao_banca_de_jornal_da_esquina.text = "BANCA DE JORNAL DA ESQUINA (R$ %d) — cada visita rende +R$11 a banca de jornal na quina da esquina vendia o dia e a fofoca da vila e a visita que comprava o jornal ficava mais meia hora conversando e cada visita rendia prata" % BancaDeJornalDaEsquina.PRECO_BANCA
	botao_banca_de_jornal_da_esquina.disabled = BancaDeJornalDaEsquina.comprada or Grana.grana < BancaDeJornalDaEsquina.PRECO_BANCA
	botao_banca_de_jornal_da_esquina.pressed.connect(func() -> void:
		BancaDeJornalDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_banca_de_jornal_da_esquina)
	var botao_pingente_de_alho_da_adega := Button.new()
	botao_pingente_de_alho_da_adega.text = "PINGENTE DE ALHO DA ADEGA (R$ %d) — cada visita rende +R$11 o pingente de alho trançado no batente da adega era a proteção da casa e o fregues que comprava uma cabeça levava a sorte de brinde e cada visita rendia prata" % PingenteDeAlhoDaAdega.PRECO_ALHO
	botao_pingente_de_alho_da_adega.disabled = PingenteDeAlhoDaAdega.comprada or Grana.grana < PingenteDeAlhoDaAdega.PRECO_ALHO
	botao_pingente_de_alho_da_adega.pressed.connect(func() -> void:
		PingenteDeAlhoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_pingente_de_alho_da_adega)
	var botao_chiqueiro_do_quintal := Button.new()
	botao_chiqueiro_do_quintal.text = "CHIQUEIRO DO QUINTAL (R$ %d) — cada visita rende +R$11 o chiqueiro de madeira no fundo do quintal criava o porquinho da festa junina e a visita que ajudava a dar trato ganhava a linguiça da primeira e cada visita rendia prata" % ChiqueiroDoQuintal.PRECO_CHIQUEIRO
	botao_chiqueiro_do_quintal.disabled = ChiqueiroDoQuintal.comprada or Grana.grana < ChiqueiroDoQuintal.PRECO_CHIQUEIRO
	botao_chiqueiro_do_quintal.pressed.connect(func() -> void:
		ChiqueiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_chiqueiro_do_quintal)
	var botao_pote_de_canela_do_ponto := Button.new()
	botao_pote_de_canela_do_ponto.text = "POTE DE CANELA DO PONTO (R$ %d) — cada visita rende +R$11 o pote de canela junto ao açúcar do ponto polvilhava o cappuccino da casa e a visita que sentia o cheiro já sabia que o bolo tava no forno e cada visita rendia prata" % PoteDeCanelaDoPonto.PRECO_CANELA
	botao_pote_de_canela_do_ponto.disabled = PoteDeCanelaDoPonto.comprada or Grana.grana < PoteDeCanelaDoPonto.PRECO_CANELA
	botao_pote_de_canela_do_ponto.pressed.connect(func() -> void:
		PoteDeCanelaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_pote_de_canela_do_ponto)
	var botao_lousa_de_giz_do_bar := Button.new()
	botao_lousa_de_giz_do_bar.text = "LOUSA DE GIZ DO BAR (R$ %d) — cada visita rende +R$11 a lousa de giz na parede do bar anotava a conta da roda e a visita que riscava o próprio nome na lousa virava parte do grupo e cada visita rendia prata" % LousaDeGizDoBar.PRECO_LOUSA
	botao_lousa_de_giz_do_bar.disabled = LousaDeGizDoBar.comprada or Grana.grana < LousaDeGizDoBar.PRECO_LOUSA
	botao_lousa_de_giz_do_bar.pressed.connect(func() -> void:
		LousaDeGizDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_lousa_de_giz_do_bar)
	var botao_bomba_de_gasolina_da_esquina := Button.new()
	botao_bomba_de_gasolina_da_esquina.text = "BOMBA DE GASOLINA DA ESQUINA (R$ %d) — cada visita rende +R$11 a bomba de gasolina antiga na esquina abastecia a moto da vila e a visita que chegava de moto saia com o tanque cheio e a conversa em dia e cada visita rendia prata" % BombaDeGasolinaDaEsquina.PRECO_BOMBA
	botao_bomba_de_gasolina_da_esquina.disabled = BombaDeGasolinaDaEsquina.comprada or Grana.grana < BombaDeGasolinaDaEsquina.PRECO_BOMBA
	botao_bomba_de_gasolina_da_esquina.pressed.connect(func() -> void:
		BombaDeGasolinaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_bomba_de_gasolina_da_esquina)
	var botao_rede_de_descanso_da_adega := Button.new()
	botao_rede_de_descanso_da_adega.text = "REDE DE DESCANSO DA ADEGA (R$ %d) — cada visita rende +R$11 a rede pendurada no alpendre da adega era a sesta da tarde de domingo e o fregues que cochilava nela acordava com a rodada servida e cada visita rendia prata" % RedeDeDescansoDaAdega.PRECO_REDE
	botao_rede_de_descanso_da_adega.disabled = RedeDeDescansoDaAdega.comprada or Grana.grana < RedeDeDescansoDaAdega.PRECO_REDE
	botao_rede_de_descanso_da_adega.pressed.connect(func() -> void:
		RedeDeDescansoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_rede_de_descanso_da_adega)
	var botao_poco_de_pedra_do_quintal := Button.new()
	botao_poco_de_pedra_do_quintal.text = "POÇO DE PEDRA DO QUINTAL (R$ %d) — cada visita rende +R$11 o poço de pedra no meio do quintal guardava a água limpa da nascente e a visita que puxava o balde com a corda levava o café da manhã com a água da casa e cada visita rendia prata" % PocoDePedraDoQuintal.PRECO_POCO
	botao_poco_de_pedra_do_quintal.disabled = PocoDePedraDoQuintal.comprada or Grana.grana < PocoDePedraDoQuintal.PRECO_POCO
	botao_poco_de_pedra_do_quintal.pressed.connect(func() -> void:
		PocoDePedraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_poco_de_pedra_do_quintal)
	var botao_ferro_de_barrar_do_ponto := Button.new()
	botao_ferro_de_barrar_do_ponto.text = "FERRO DE BARRAR DO PONTO (R$ %d) — cada visita rende +R$11 a prancha de barrar na cozinha do ponto alisava a massa do bolo da tarde e a visita que provava a massa crua pedia o pedaço assado antes e cada visita rendia prata" % FerroDeBarrarDoPonto.PRECO_PONTO
	botao_ferro_de_barrar_do_ponto.disabled = FerroDeBarrarDoPonto.comprada or Grana.grana < FerroDeBarrarDoPonto.PRECO_PONTO
	botao_ferro_de_barrar_do_ponto.pressed.connect(func() -> void:
		FerroDeBarrarDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_ferro_de_barrar_do_ponto)
	var botao_cofre_de_tampinha_do_bar := Button.new()
	botao_cofre_de_tampinha_do_bar.text = "COFRE DE TAMPINHA DO BAR (R$ %d) — cada visita rende +R$11 o cofre de lata embaixo do balcão do bar guardava as tampinhas da semana e a visita que quebrava o cofre no sábado pagava a rodada com a troca e cada visita rendia prata" % CofreDeTampinhaDoBar.PRECO_COFRE
	botao_cofre_de_tampinha_do_bar.disabled = CofreDeTampinhaDoBar.comprada or Grana.grana < CofreDeTampinhaDoBar.PRECO_COFRE
	botao_cofre_de_tampinha_do_bar.pressed.connect(func() -> void:
		CofreDeTampinhaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cofre_de_tampinha_do_bar)
	var botao_relogio_de_sol_da_esquina := Button.new()
	botao_relogio_de_sol_da_esquina.text = "RELÓGIO DE SOL DA ESQUINA (R$ %d) — cada visita rende +R$11 o relógio de sol na mureta da esquina marcava a hora da rodada pela sombra e a visita que chegava na hora marcada jantava com a sombra ainda no nove e cada visita rendia prata" % RelogioDeSolDaEsquina.PRECO_RELOGIO
	botao_relogio_de_sol_da_esquina.disabled = RelogioDeSolDaEsquina.comprada or Grana.grana < RelogioDeSolDaEsquina.PRECO_RELOGIO
	botao_relogio_de_sol_da_esquina.pressed.connect(func() -> void:
		RelogioDeSolDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_relogio_de_sol_da_esquina)
	var botao_almofada_de_costura_da_adega := Button.new()
	botao_almofada_de_costura_da_adega.text = "ALMOFADA DE COSTURA DA ADEGA (R$ %d) — cada visita rende +R$11 a almofada de agulhas no balcão da adega remendava a camisa do fregues apressado e quem saia remendado com carinho voltava agradecendo com uma gelada e cada visita rendia prata" % AlmofadaDeCosturaDaAdega.PRECO_ALMOFADA
	botao_almofada_de_costura_da_adega.disabled = AlmofadaDeCosturaDaAdega.comprada or Grana.grana < AlmofadaDeCosturaDaAdega.PRECO_ALMOFADA
	botao_almofada_de_costura_da_adega.pressed.connect(func() -> void:
		AlmofadaDeCosturaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_almofada_de_costura_da_adega)
	var botao_espantalho_da_horta_do_quintal := Button.new()
	botao_espantalho_da_horta_do_quintal.text = "ESPANTALHO DA HORTA DO QUINTAL (R$ %d) — cada visita rende +R$11 o espantalho de camisa velha no meio da horta do quintal assustava o passarinho e a visita que conversava com ele virava piada da casa na hora do café e cada visita rendia prata" % EspantalhoDaHortaDoQuintal.PRECO_ESPANTALHOHORTA
	botao_espantalho_da_horta_do_quintal.disabled = EspantalhoDaHortaDoQuintal.comprada or Grana.grana < EspantalhoDaHortaDoQuintal.PRECO_ESPANTALHOHORTA
	botao_espantalho_da_horta_do_quintal.pressed.connect(func() -> void:
		EspantalhoDaHortaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_espantalho_da_horta_do_quintal)
	var botao_escorredor_de_louca_do_ponto := Button.new()
	botao_escorredor_de_louca_do_ponto.text = "ESCORREDOR DE LOUÇA DO PONTO (R$ %d) — cada visita rende +R$11 o escorredor de lata ao lado da pia do ponto secava a xícara do café coado e a visita que tomava na xícara de louça antiga se sentia na casa da avó e cada visita rendia prata" % EscorredorDeLoucaDoPonto.PRECO_ESCORREDOR
	botao_escorredor_de_louca_do_ponto.disabled = EscorredorDeLoucaDoPonto.comprada or Grana.grana < EscorredorDeLoucaDoPonto.PRECO_ESCORREDOR
	botao_escorredor_de_louca_do_ponto.pressed.connect(func() -> void:
		EscorredorDeLoucaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_escorredor_de_louca_do_ponto)
	var botao_cinzeiro_de_coco_do_bar := Button.new()
	botao_cinzeiro_de_coco_do_bar.text = "CINZEIRO DE COCO DO BAR (R$ %d) — cada visita rende +R$11 o cinzeiro de casca de coco no balcão do bar colhia as cinzas da conversa longa e a visita que puxava a cadeira pra roda ficava até a última cinza e cada visita rendia prata" % CinzeiroDeCocoDoBar.PRECO_CINZEIRO
	botao_cinzeiro_de_coco_do_bar.disabled = CinzeiroDeCocoDoBar.comprada or Grana.grana < CinzeiroDeCocoDoBar.PRECO_CINZEIRO
	botao_cinzeiro_de_coco_do_bar.pressed.connect(func() -> void:
		CinzeiroDeCocoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cinzeiro_de_coco_do_bar)
	var botao_carrinho_de_pipa_da_esquina := Button.new()
	botao_carrinho_de_pipa_da_esquina.text = "CARRINHO DE PIPA DA ESQUINA (R$ %d) — cada visita rende +R$11 o carrinho de pipa na porta da esquina vendia linha e cerol da tarde e a visita que comprava a pipa voltava voando com a meninada no lote e cada visita rendia prata" % CarrinhoDePipaDaEsquina.PRECO_CARRINHO
	botao_carrinho_de_pipa_da_esquina.disabled = CarrinhoDePipaDaEsquina.comprada or Grana.grana < CarrinhoDePipaDaEsquina.PRECO_CARRINHO
	botao_carrinho_de_pipa_da_esquina.pressed.connect(func() -> void:
		CarrinhoDePipaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_carrinho_de_pipa_da_esquina)
	var botao_pesebre_da_adega := Button.new()
	botao_pesebre_da_adega.text = "PESEBRE DA ADEGA (R$ %d) — cada visita rende +R$11 o pesebre de barro no balcão da adega ficava armado o ano todo com os bonequinhos da vila e o fregues que trocava um boneco virava parte do presépio e cada visita rendia prata" % PesebreDaAdega.PRECO_PESEBRE
	botao_pesebre_da_adega.disabled = PesebreDaAdega.comprada or Grana.grana < PesebreDaAdega.PRECO_PESEBRE
	botao_pesebre_da_adega.pressed.connect(func() -> void:
		PesebreDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_pesebre_da_adega)
	var botao_cerca_de_arame_do_quintal := Button.new()
	botao_cerca_de_arame_do_quintal.text = "CERCA DE ARAME DO QUINTAL (R$ %d) — cada visita rende +R$11 a cerca de arame farpado em volta do quintal segurava o bode da casa e a visita que olhava o bode de longe ria antes mesmo de bater na porta e cada visita rendia prata" % CercaDeArameDoQuintal.PRECO_ARAME
	botao_cerca_de_arame_do_quintal.disabled = CercaDeArameDoQuintal.comprada or Grana.grana < CercaDeArameDoQuintal.PRECO_ARAME
	botao_cerca_de_arame_do_quintal.pressed.connect(func() -> void:
		CercaDeArameDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cerca_de_arame_do_quintal)
	var botao_cuscuzeira_do_ponto := Button.new()
	botao_cuscuzeira_do_ponto.text = "CUSCUZEIRA DO PONTO (R$ %d) — cada visita rende +R$11 a cuscuzeira de alumínio no fogão do ponto soltava o vapor do cuscuz da manhã e a visita que chegava com o vapor no rosto já sentava na mesa e cada visita rendia prata" % CuscuzeiraDoPonto.PRECO_CUSCUZEIRA
	botao_cuscuzeira_do_ponto.disabled = CuscuzeiraDoPonto.comprada or Grana.grana < CuscuzeiraDoPonto.PRECO_CUSCUZEIRA
	botao_cuscuzeira_do_ponto.pressed.connect(func() -> void:
		CuscuzeiraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_cuscuzeira_do_ponto)
	var botao_porta_limonada_do_bar := Button.new()
	botao_porta_limonada_do_bar.text = "PORTA-LIMONADA DO BAR (R$ %d) — cada visita rende +R$11 o porta-limonada de vidro no balcão do bar guardava o refresco do domingo e a visita que servia a própria limonada virava da família da casa e cada visita rendia prata" % PortaLimonadaDoBar.PRECO_LIMONADA
	botao_porta_limonada_do_bar.disabled = PortaLimonadaDoBar.comprada or Grana.grana < PortaLimonadaDoBar.PRECO_LIMONADA
	botao_porta_limonada_do_bar.pressed.connect(func() -> void:
		PortaLimonadaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_limonada_do_bar)
	var botao_parquinho_da_esquina := Button.new()
	botao_parquinho_da_esquina.text = "PARQUINHO DA ESQUINA (R$ %d) — cada visita rende +R$11 o parquinho de balanço na calçada da esquina era a alegria da meninada e a visita que empurrava o balanço ganhava o coração da vila inteira e cada visita rendia prata" % ParquinhoDaEsquina.PRECO_PARQUINHO
	botao_parquinho_da_esquina.disabled = ParquinhoDaEsquina.comprada or Grana.grana < ParquinhoDaEsquina.PRECO_PARQUINHO
	botao_parquinho_da_esquina.pressed.connect(func() -> void:
		ParquinhoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_parquinho_da_esquina)
	var botao_caixa_de_biscoito_da_adega := Button.new()
	botao_caixa_de_biscoito_da_adega.text = "CAIXA DE BISCOITO DA ADEGA (R$ %d) — cada visita rende +R$11 a caixa de biscoito amarela no balcão da adega guardava o sequilho da tarde e o fregues que provava um levava a dúzia pra casa de presente e cada visita rendia prata" % CaixaDeBiscoitoDaAdega.PRECO_BISCOITO
	botao_caixa_de_biscoito_da_adega.disabled = CaixaDeBiscoitoDaAdega.comprada or Grana.grana < CaixaDeBiscoitoDaAdega.PRECO_BISCOITO
	botao_caixa_de_biscoito_da_adega.pressed.connect(func() -> void:
		CaixaDeBiscoitoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_de_biscoito_da_adega)
	var botao_caramanchao_do_quintal := Button.new()
	botao_caramanchao_do_quintal.text = "CARAMANCHÃO DO QUINTAL (R$ %d) — cada visita rende +R$11 o caramanchão de ripa coberto de trepadeira no quintal era a sombra do almoço de domingo e a visita que sentava embaixo dele não queria mais ir embora e cada visita rendia prata" % CaramanchaoDoQuintal.PRECO_CARAMANHAO
	botao_caramanchao_do_quintal.disabled = CaramanchaoDoQuintal.comprada or Grana.grana < CaramanchaoDoQuintal.PRECO_CARAMANHAO
	botao_caramanchao_do_quintal.pressed.connect(func() -> void:
		CaramanchaoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_caramanchao_do_quintal)
	var botao_bule_de_chaleira_do_ponto := Button.new()
	botao_bule_de_chaleira_do_ponto.text = "BULE DE CHÁ DO PONTO (R$ %d) — cada visita rende +R$11 o bule de chaleira preta no canto do ponto servia o chá de erva doce da tarde e a visita que tomava o chá contava a vida inteira na mesa e cada visita rendia prata" % BuleDeChaleiraDoPonto.PRECO_BULE
	botao_bule_de_chaleira_do_ponto.disabled = BuleDeChaleiraDoPonto.comprada or Grana.grana < BuleDeChaleiraDoPonto.PRECO_BULE
	botao_bule_de_chaleira_do_ponto.pressed.connect(func() -> void:
		BuleDeChaleiraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_bule_de_chaleira_do_ponto)
	var botao_espelho_da_rodada_do_bar := Button.new()
	botao_espelho_da_rodada_do_bar.text = "ESPELHO DA RODADA DO BAR (R$ %d) — cada visita rende +R$11 o espelho atrasado atrás do balcão do bar devolvia a cara da rodada inteira e a visita que se olhava nele somava mais um na conta da alegria e cada visita rendia prata" % EspelhoDaRodadaDoBar.PRECO_ESPELHORODADA
	botao_espelho_da_rodada_do_bar.disabled = EspelhoDaRodadaDoBar.comprada or Grana.grana < EspelhoDaRodadaDoBar.PRECO_ESPELHORODADA
	botao_espelho_da_rodada_do_bar.pressed.connect(func() -> void:
		EspelhoDaRodadaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_espelho_da_rodada_do_bar)
	var botao_fonte_da_esquina := Button.new()
	botao_fonte_da_esquina.text = "FONTE DA ESQUINA (R$ %d) — cada visita rende +R$11 a fonte de cimento na praça da esquina jorrava a água gelada da tarde e a visita que enchia a garrafa nela levava a frescura pra casa e cada visita rendia prata" % FonteDaEsquina.PRECO_FONTE
	botao_fonte_da_esquina.disabled = FonteDaEsquina.comprada or Grana.grana < FonteDaEsquina.PRECO_FONTE
	botao_fonte_da_esquina.pressed.connect(func() -> void:
		FonteDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_fonte_da_esquina)
	var botao_balanca_de_feira_da_adega := Button.new()
	botao_balanca_de_feira_da_adega.text = "BALANÇA DE FEIRA DA ADEGA (R$ %d) — cada visita rende +R$11 a balança de dois pratos no balcão da adega pesava o queijo da serra com justiça e o fregues que conferia o peso saia confiando pra sempre e cada visita rendia prata" % BalancaDeFeiraDaAdega.PRECO_BALANCA
	botao_balanca_de_feira_da_adega.disabled = BalancaDeFeiraDaAdega.comprada or Grana.grana < BalancaDeFeiraDaAdega.PRECO_BALANCA
	botao_balanca_de_feira_da_adega.pressed.connect(func() -> void:
		BalancaDeFeiraDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_balanca_de_feira_da_adega)
	var botao_calca_da_vara_do_quintal := Button.new()
	botao_calca_da_vara_do_quintal.text = "CALÇA DA VARA DO QUINTAL (R$ %d) — cada visita rende +R$11 a calça de pano da vara pendurada no gancho do quintal esperava a pescaria do domingo e a visita que pedia emprestado voltava com o peixe do almoço e cada visita rendia prata" % CalcaDaVaraDoQuintal.PRECO_CALCAVARA
	botao_calca_da_vara_do_quintal.disabled = CalcaDaVaraDoQuintal.comprada or Grana.grana < CalcaDaVaraDoQuintal.PRECO_CALCAVARA
	botao_calca_da_vara_do_quintal.pressed.connect(func() -> void:
		CalcaDaVaraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_calca_da_vara_do_quintal)
	var botao_forma_de_bolo_do_ponto := Button.new()
	botao_forma_de_bolo_do_ponto.text = "FORMA DE BOLO DO PONTO (R$ %d) — cada visita rende +R$11 a forma de bolo furada na prateleira do ponto era a mãe de todo bolo da casa e a visita que provava o pedaço da forma já pedia a receita antes de engolir e cada visita rendia prata" % FormaDeBoloDoPonto.PRECO_FORMA
	botao_forma_de_bolo_do_ponto.disabled = FormaDeBoloDoPonto.comprada or Grana.grana < FormaDeBoloDoPonto.PRECO_FORMA
	botao_forma_de_bolo_do_ponto.pressed.connect(func() -> void:
		FormaDeBoloDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_forma_de_bolo_do_ponto)
	var botao_gaveta_de_naipes_do_bar := Button.new()
	botao_gaveta_de_naipes_do_bar.text = "GAVETA DE NAIPES DO BAR (R$ %d) — cada visita rende +R$11 a gaveta de naipes no canto do bar guardava o baralho de todas as rodadas e a visita que embaralhava o baralho na mão chamava a mesa pro truco e cada visita rendia prata" % GavetaDeNaipesDoBar.PRECO_NAIPES
	botao_gaveta_de_naipes_do_bar.disabled = GavetaDeNaipesDoBar.comprada or Grana.grana < GavetaDeNaipesDoBar.PRECO_NAIPES
	botao_gaveta_de_naipes_do_bar.pressed.connect(func() -> void:
		GavetaDeNaipesDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_gaveta_de_naipes_do_bar)
	var botao_quadro_de_aviso_da_esquina := Button.new()
	botao_quadro_de_aviso_da_esquina.text = "QUADRO DE AVISO DA ESQUINA (R$ %d) — cada visita rende +R$11 o quadro de aviso na parede da esquina pregava o recado da vila inteira e a visita que lia o quadro ficava sabendo da festa antes do rádio contar e cada visita rendia prata" % QuadroDeAvisoDaEsquina.PRECO_QUADRO
	botao_quadro_de_aviso_da_esquina.disabled = QuadroDeAvisoDaEsquina.comprada or Grana.grana < QuadroDeAvisoDaEsquina.PRECO_QUADRO
	botao_quadro_de_aviso_da_esquina.pressed.connect(func() -> void:
		QuadroDeAvisoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_quadro_de_aviso_da_esquina)
	var botao_rolo_de_massa_da_adega := Button.new()
	botao_rolo_de_massa_da_adega.text = "ROLO DE MASSA DA ADEGA (R$ %d) — cada visita rende +R$11 o rolo de madeira gasto na bancada da adega abria a massa da pastel do dia e o fregues que ouvia o rolo no rolo já pedia dois quentes e cada visita rendia prata" % RoloDeMassaDaAdega.PRECO_ROLO
	botao_rolo_de_massa_da_adega.disabled = RoloDeMassaDaAdega.comprada or Grana.grana < RoloDeMassaDaAdega.PRECO_ROLO
	botao_rolo_de_massa_da_adega.pressed.connect(func() -> void:
		RoloDeMassaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_rolo_de_massa_da_adega)
	var botao_jardineira_do_quintal := Button.new()
	botao_jardineira_do_quintal.text = "JARDINEIRA DO QUINTAL (R$ %d) — cada visita rende +R$11 a jardineira de barro na janela do quintal criava a flor da sogra com orgulho e a visita que elogiava a flor levava um galhinho pra mudar de vida e cada visita rendia prata" % JardineiraDoQuintal.PRECO_JARDINEIRA
	botao_jardineira_do_quintal.disabled = JardineiraDoQuintal.comprada or Grana.grana < JardineiraDoQuintal.PRECO_JARDINEIRA
	botao_jardineira_do_quintal.pressed.connect(func() -> void:
		JardineiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_jardineira_do_quintal)
	var botao_caxixi_do_ponto := Button.new()
	botao_caxixi_do_ponto.text = "CAXIXI DO PONTO (R$ %d) — cada visita rende +R$11 o caxixi pendurado no prego do ponto marcava o ritmo da cozinha e a visita que pedia uma música saia cantando com a panela no ritmo e cada visita rendia prata" % CaxixiDoPonto.PRECO_CAXIXI
	botao_caxixi_do_ponto.disabled = CaxixiDoPonto.comprada or Grana.grana < CaxixiDoPonto.PRECO_CAXIXI
	botao_caxixi_do_ponto.pressed.connect(func() -> void:
		CaxixiDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_caxixi_do_ponto)
	var botao_aparelho_de_vapor_do_bar := Button.new()
	botao_aparelho_de_vapor_do_bar.text = "APARELHO DE VAPOR DO BAR (R$ %d) — cada visita rende +R$11 o aparelho de vapor na cozinha do bar morno mantinha o pastel da noite crocante e a visita que esperava a rodada com o vapor no nariz não segurava a fome e cada visita rendia prata" % AparelhoDeVaporDoBar.PRECO_VAPOR
	botao_aparelho_de_vapor_do_bar.disabled = AparelhoDeVaporDoBar.comprada or Grana.grana < AparelhoDeVaporDoBar.PRECO_VAPOR
	botao_aparelho_de_vapor_do_bar.pressed.connect(func() -> void:
		AparelhoDeVaporDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_aparelho_de_vapor_do_bar)
	var botao_banco_de_onibus_da_esquina := Button.new()
	botao_banco_de_onibus_da_esquina.text = "BANCO DE ÔNIBUS DA ESQUINA (R$ %d) — cada visita rende +R$11 o banco de madeira do ponto de ônibus da esquina descansava a perna da vila e a visita que sentava no banco ficava mais umas horas conversando e perdia o busão de boa e cada visita rendia prata" % BancoDeOnibusDaEsquina.PRECO_BANCOONIBUS
	botao_banco_de_onibus_da_esquina.disabled = BancoDeOnibusDaEsquina.comprada or Grana.grana < BancoDeOnibusDaEsquina.PRECO_BANCOONIBUS
	botao_banco_de_onibus_da_esquina.pressed.connect(func() -> void:
		BancoDeOnibusDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_banco_de_onibus_da_esquina)
	var botao_cobertura_de_vidro_da_adega := Button.new()
	botao_cobertura_de_vidro_da_adega.text = "COBERTURA DE VIDRO DA ADEGA (R$ %d) — cada visita rende +R$11 a cobertura de vidro do balcão da adega mostrava o tira-gosto do dia sem poeira e o fregues que apontava o dedo no vidro já tinha decidido o almoço e cada visita rendia prata" % CoberturaDeVidroDaAdega.PRECO_VIDRO
	botao_cobertura_de_vidro_da_adega.disabled = CoberturaDeVidroDaAdega.comprada or Grana.grana < CoberturaDeVidroDaAdega.PRECO_VIDRO
	botao_cobertura_de_vidro_da_adega.pressed.connect(func() -> void:
		CoberturaDeVidroDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_cobertura_de_vidro_da_adega)
	var botao_fogareiro_do_quintal := Button.new()
	botao_fogareiro_do_quintal.text = "FOGAREIRO DO QUINTAL (R$ %d) — cada visita rende +R$11 o fogareiro de barro no canto do quintal acendia o fogo do almoço de domingo e a visita que chegava cedo cedo ficava com o café na mão esquentando as mãos e cada visita rendia prata" % FogareiroDoQuintal.PRECO_FOGAREIRO
	botao_fogareiro_do_quintal.disabled = FogareiroDoQuintal.comprada or Grana.grana < FogareiroDoQuintal.PRECO_FOGAREIRO
	botao_fogareiro_do_quintal.pressed.connect(func() -> void:
		FogareiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_fogareiro_do_quintal)
	var botao_peneira_de_cafe_do_ponto := Button.new()
	botao_peneira_de_cafe_do_ponto.text = "PENEIRA DE CAFÉ DO PONTO (R$ %d) — cada visita rende +R$11 a peneira de pano na borda da caneca do ponto peneirava o pó do café da casa e a visita que tomava o café peneirado nunca mais aceitou café de máquina e cada visita rendia prata" % PeneiraDeCafeDoPonto.PRECO_PENEIRA
	botao_peneira_de_cafe_do_ponto.disabled = PeneiraDeCafeDoPonto.comprada or Grana.grana < PeneiraDeCafeDoPonto.PRECO_PENEIRA
	botao_peneira_de_cafe_do_ponto.pressed.connect(func() -> void:
		PeneiraDeCafeDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_peneira_de_cafe_do_ponto)
	var botao_mesinha_de_domino_do_bar := Button.new()
	botao_mesinha_de_domino_do_bar.text = "MESINHA DE DOMINÓ DO BAR (R$ %d) — cada visita rende +R$11 a mesinha de dominó na varanda do bar era o arrasto da tarde e a visita que batia o dominó na mesa chamava atenção da rua inteira pra partida e cada visita rendia prata" % MesinhaDeDominóDoBar.PRECO_DOMINO
	botao_mesinha_de_domino_do_bar.disabled = MesinhaDeDominóDoBar.comprada or Grana.grana < MesinhaDeDominóDoBar.PRECO_DOMINO
	botao_mesinha_de_domino_do_bar.pressed.connect(func() -> void:
		MesinhaDeDominóDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_mesinha_de_domino_do_bar)
	var botao_canteiro_de_ervas_da_esquina := Button.new()
	botao_canteiro_de_ervas_da_esquina.text = "CANTEIRO DE ERVAS DA ESQUINA (R$ %d) — cada visita rende +R$11 o canteiro de ervas na mureta da esquina emprestava o hortelã pro chá da vizinhança e a visita que arrancava um ramo levava o cheiro da vila no bolso e cada visita rendia prata" % CanteiroDeErvasDaEsquina.PRECO_CANTEIRO
	botao_canteiro_de_ervas_da_esquina.disabled = CanteiroDeErvasDaEsquina.comprada or Grana.grana < CanteiroDeErvasDaEsquina.PRECO_CANTEIRO
	botao_canteiro_de_ervas_da_esquina.pressed.connect(func() -> void:
		CanteiroDeErvasDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_canteiro_de_ervas_da_esquina)
	var botao_prateleira_de_conservas_da_adega := Button.new()
	botao_prateleira_de_conservas_da_adega.text = "PRATELEIRA DE CONSERVAS DA ADEGA (R$ %d) — cada visita rende +R$11 a prateleira de conservas no fundo da adega alinhava os potes de pimenta da safra e o fregues que provava a pimenta levava um pote e uma história e cada visita rendia prata" % PrateleiraDeConservasDaAdega.PRECO_CONSERVAS
	botao_prateleira_de_conservas_da_adega.disabled = PrateleiraDeConservasDaAdega.comprada or Grana.grana < PrateleiraDeConservasDaAdega.PRECO_CONSERVAS
	botao_prateleira_de_conservas_da_adega.pressed.connect(func() -> void:
		PrateleiraDeConservasDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_prateleira_de_conservas_da_adega)
	var botao_banco_de_cipo_do_quintal := Button.new()
	botao_banco_de_cipo_do_quintal.text = "BANCO DE CIPÓ DO QUINTAL (R$ %d) — cada visita rende +R$11 o banco de cipó trançado na sombra do quintal era o trono do avô e a visita que sentava nele ouvia a história da fundação da vila do começo e cada visita rendia prata" % BancoDeCipóDoQuintal.PRECO_BANCOCIPO
	botao_banco_de_cipo_do_quintal.disabled = BancoDeCipóDoQuintal.comprada or Grana.grana < BancoDeCipóDoQuintal.PRECO_BANCOCIPO
	botao_banco_de_cipo_do_quintal.pressed.connect(func() -> void:
		BancoDeCipóDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_banco_de_cipo_do_quintal)
	var botao_manteigueira_do_ponto := Button.new()
	botao_manteigueira_do_ponto.text = "MANTEIGUEIRA DO PONTO (R$ %d) — cada visita rende +R$11 a manteigueira de louça na geladeira do ponto guardava a manteiga da fazenda e a visita que passava na bisnaga do pão quente fechava o café com chave de ouro e cada visita rendia prata" % ManteigueiraDoPonto.PRECO_MANTEIGUEIRA
	botao_manteigueira_do_ponto.disabled = ManteigueiraDoPonto.comprada or Grana.grana < ManteigueiraDoPonto.PRECO_MANTEIGUEIRA
	botao_manteigueira_do_ponto.pressed.connect(func() -> void:
		ManteigueiraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_manteigueira_do_ponto)
	var botao_apito_da_rodada_do_bar := Button.new()
	botao_apito_da_rodada_do_bar.text = "APITO DA RODADA DO BAR (R$ %d) — cada visita rende +R$11 o apito pendurado no pescoço do dono do bar anunciava a rodada grátis da noite e a visita que ouvia o apito corria pro balcão antes do colega e cada visita rendia prata" % ApitoDaRodadaDoBar.PRECO_APITO
	botao_apito_da_rodada_do_bar.disabled = ApitoDaRodadaDoBar.comprada or Grana.grana < ApitoDaRodadaDoBar.PRECO_APITO
	botao_apito_da_rodada_do_bar.pressed.connect(func() -> void:
		ApitoDaRodadaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_apito_da_rodada_do_bar)
	var botao_mural_de_desenho_da_esquina := Button.new()
	botao_mural_de_desenho_da_esquina.text = "MURAL DE DESENHO DA ESQUINA (R$ %d) — cada visita rende +R$11 o mural de desenho na parede da esquina reunia o giz da meninada e a visita que desenhava um sol no mural virava recordação da vila e cada visita rendia prata" % MuralDeDesenhoDaEsquina.PRECO_MURAL
	botao_mural_de_desenho_da_esquina.disabled = MuralDeDesenhoDaEsquina.comprada or Grana.grana < MuralDeDesenhoDaEsquina.PRECO_MURAL
	botao_mural_de_desenho_da_esquina.pressed.connect(func() -> void:
		MuralDeDesenhoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_mural_de_desenho_da_esquina)
	var botao_queijeira_da_adega := Button.new()
	botao_queijeira_da_adega.text = "QUEIJEIRA DA ADEGA (R$ %d) — cada visita rende +R$11 a queijeira de telha no balcão da adega mantinha o queijo coalho na temperatura certa e o fregues que espetava o palito de queijo já pedia a gelada e cada visita rendia prata" % QueijeiraDaAdega.PRECO_QUEIJEIRA
	botao_queijeira_da_adega.disabled = QueijeiraDaAdega.comprada or Grana.grana < QueijeiraDaAdega.PRECO_QUEIJEIRA
	botao_queijeira_da_adega.pressed.connect(func() -> void:
		QueijeiraDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_queijeira_da_adega)
	var botao_gaiola_do_sabia_do_quintal := Button.new()
	botao_gaiola_do_sabia_do_quintal.text = "GAIOLA DO SABIÁ DO QUINTAL (R$ %d) — cada visita rende +R$11 a gaiola de taquara no alpendre do quintal guardava o sabiá que cantava a manhã e a visita que acordava com o canto já levantava com o dia emprestado e cada visita rendia prata" % GaiolaDoSabiaDoQuintal.PRECO_GAIOLA
	botao_gaiola_do_sabia_do_quintal.disabled = GaiolaDoSabiaDoQuintal.comprada or Grana.grana < GaiolaDoSabiaDoQuintal.PRECO_GAIOLA
	botao_gaiola_do_sabia_do_quintal.pressed.connect(func() -> void:
		GaiolaDoSabiaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_gaiola_do_sabia_do_quintal)
	var botao_cadeira_de_balanco_do_ponto := Button.new()
	botao_cadeira_de_balanco_do_ponto.text = "CADEIRA DE BALANÇO DO PONTO (R$ %d) — cada visita rende +R$11 a cadeira de balanço na varanda do ponto embalava a sesta do dono e a visita que sentava na cadeira de balanço ficava a tarde toda sem ver o tempo passar e cada visita rendia prata" % CadeiraDeBalancoDoPonto.PRECO_BALANCO
	botao_cadeira_de_balanco_do_ponto.disabled = CadeiraDeBalancoDoPonto.comprada or Grana.grana < CadeiraDeBalancoDoPonto.PRECO_BALANCO
	botao_cadeira_de_balanco_do_ponto.pressed.connect(func() -> void:
		CadeiraDeBalancoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_cadeira_de_balanco_do_ponto)
	var botao_sifao_de_cerveja_do_bar := Button.new()
	botao_sifao_de_cerveja_do_bar.text = "SIFÃO DE CERVEJA DO BAR (R$ %d) — cada visita rende +R$11 o sifão de cerveja atrás do balcão do bar enche a caneca da roda sem espuma demais e a visita que puxava o sifão ganhava respeito da fila e cada visita rendia prata" % SifaoDeCervejaDoBar.PRECO_SIFAO
	botao_sifao_de_cerveja_do_bar.disabled = SifaoDeCervejaDoBar.comprada or Grana.grana < SifaoDeCervejaDoBar.PRECO_SIFAO
	botao_sifao_de_cerveja_do_bar.pressed.connect(func() -> void:
		SifaoDeCervejaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_sifao_de_cerveja_do_bar)
	var botao_calcada_de_mosaico_da_esquina := Button.new()
	botao_calcada_de_mosaico_da_esquina.text = "CALÇADA DE MOSAICO DA ESQUINA (R$ %d) — cada visita rende +R$11 a calçada de mosaico em onda na frente da esquina era a assinatura da quadra e a visita que tirava foto nos pedrinhos levava a vila pro álbum da família e cada visita rendia prata" % CalçadaDeMosaicoDaEsquina.PRECO_MOSAICO
	botao_calcada_de_mosaico_da_esquina.disabled = CalçadaDeMosaicoDaEsquina.comprada or Grana.grana < CalçadaDeMosaicoDaEsquina.PRECO_MOSAICO
	botao_calcada_de_mosaico_da_esquina.pressed.connect(func() -> void:
		CalçadaDeMosaicoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_calcada_de_mosaico_da_esquina)
	var botao_torneira_de_barril_da_adega := Button.new()
	botao_torneira_de_barril_da_adega.text = "TORNEIRA DE BARRIL DA ADEGA (R$ %d) — cada visita rende +R$11 a torneira de barril no balcão da adega servia o vinho da casa na canequinha e o fregues que puxava a torneira ouvia o avô contar da primeira safra e cada visita rendia prata" % TorneiraDeBarrilDaAdega.PRECO_TORNEIRA
	botao_torneira_de_barril_da_adega.disabled = TorneiraDeBarrilDaAdega.comprada or Grana.grana < TorneiraDeBarrilDaAdega.PRECO_TORNEIRA
	botao_torneira_de_barril_da_adega.pressed.connect(func() -> void:
		TorneiraDeBarrilDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_torneira_de_barril_da_adega)
	var botao_moinho_de_vento_solar_do_quintal := Button.new()
	botao_moinho_de_vento_solar_do_quintal.text = "MOINHO DE VENTO DO QUINTAL (R$ %d) — cada visita rende +R$11 o moinho de vento de garrafa no meio da horta do quintal espantava o pombo e regava a alface com a mangueira e a visita que via ele girar achava a vila o lugar mais esperto do mundo e cada visita rendia prata" % MoinhoDeVentoSolarDoQuintal.PRECO_MOINHO
	botao_moinho_de_vento_solar_do_quintal.disabled = MoinhoDeVentoSolarDoQuintal.comprada or Grana.grana < MoinhoDeVentoSolarDoQuintal.PRECO_MOINHO
	botao_moinho_de_vento_solar_do_quintal.pressed.connect(func() -> void:
		MoinhoDeVentoSolarDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_moinho_de_vento_solar_do_quintal)
	var botao_bandeja_de_quitutes_do_ponto := Button.new()
	botao_bandeja_de_quitutes_do_ponto.text = "BANDEJA DE QUITUTES DO PONTO (R$ %d) — cada visita rende +R$11 a bandeja de quitutes no balcão do ponto girava com o bolo de rolo da tarde e a visita que provava cada quitute jurava que era herança de avó e cada visita rendia prata" % BandejaDeQuitutesDoPonto.PRECO_QUITUTES
	botao_bandeja_de_quitutes_do_ponto.disabled = BandejaDeQuitutesDoPonto.comprada or Grana.grana < BandejaDeQuitutesDoPonto.PRECO_QUITUTES
	botao_bandeja_de_quitutes_do_ponto.pressed.connect(func() -> void:
		BandejaDeQuitutesDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_bandeja_de_quitutes_do_ponto)
	var botao_escadinha_de_bar_do_bar := Button.new()
	botao_escadinha_de_bar_do_bar.text = "ESCADINHA DE BAR DO BAR (R$ %d) — cada visita rende +R$11 a escadinha de dois degraus na porta do bar era o assento do observador da rua e a visita que sentava na escadinha contava os carros e a fofoca da tarde e cada visita rendia prata" % EscadinhaDeBarDoBar.PRECO_ESCADINHA
	botao_escadinha_de_bar_do_bar.disabled = EscadinhaDeBarDoBar.comprada or Grana.grana < EscadinhaDeBarDoBar.PRECO_ESCADINHA
	botao_escadinha_de_bar_do_bar.pressed.connect(func() -> void:
		EscadinhaDeBarDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_escadinha_de_bar_do_bar)
	var botao_poste_de_aviso_da_esquina := Button.new()
	botao_poste_de_aviso_da_esquina.text = "POSTE DE AVISO DA ESQUINA (R$ %d) — cada visita rende +R$11 o poste de aviso na esquina carregava o cartaz da festa do dia e a visita que parava pra ler o cartaz já saia combinando com quem passava e cada visita rendia prata" % PosteDeAvisoDaEsquina.PRECO_POSTEAVISO
	botao_poste_de_aviso_da_esquina.disabled = PosteDeAvisoDaEsquina.comprada or Grana.grana < PosteDeAvisoDaEsquina.PRECO_POSTEAVISO
	botao_poste_de_aviso_da_esquina.pressed.connect(func() -> void:
		PosteDeAvisoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_poste_de_aviso_da_esquina)
	var botao_diarinha_de_contas_da_adega := Button.new()
	botao_diarinha_de_contas_da_adega.text = "DIARINHA DE CONTAS DA ADEGA (R$ %d) — cada visita rende +R$11 a diarinha de contas no balcão da adega fechava o dia no caderno de capa dura e o fregues fiado que aparecia pra pagar virava nome riscado com orgulho e cada visita rendia prata" % DiarinhaDeContasDaAdega.PRECO_DIARINHA
	botao_diarinha_de_contas_da_adega.disabled = DiarinhaDeContasDaAdega.comprada or Grana.grana < DiarinhaDeContasDaAdega.PRECO_DIARINHA
	botao_diarinha_de_contas_da_adega.pressed.connect(func() -> void:
		DiarinhaDeContasDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_diarinha_de_contas_da_adega)
	var botao_chuveirinho_da_horta_do_quintal := Button.new()
	botao_chuveirinho_da_horta_do_quintal.text = "CHUVEIRINHO DA HORTA DO QUINTAL (R$ %d) — cada visita rende +R$11 o chuveirinho de lata furada regava a horta do quintal com chuva de mão e a visita que ajudava a regar colhia o tempero do almoço na hora e cada visita rendia prata" % ChuveirinhoDaHortaDoQuintal.PRECO_CHUVEIRINHO
	botao_chuveirinho_da_horta_do_quintal.disabled = ChuveirinhoDaHortaDoQuintal.comprada or Grana.grana < ChuveirinhoDaHortaDoQuintal.PRECO_CHUVEIRINHO
	botao_chuveirinho_da_horta_do_quintal.pressed.connect(func() -> void:
		ChuveirinhoDaHortaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_chuveirinho_da_horta_do_quintal)
	var botao_corta_papel_do_ponto := Button.new()
	botao_corta_papel_do_ponto.text = "CORTA-PAPEL DO PONTO (R$ %d) — cada visita rende +R$11 o corta-papel de madeira na gaveta do ponto preparava o embrulho do bolo da tarde e a visita que saia com o embrulho amarrado com barbante levava a vila inteira dentro do papel e cada visita rendia prata" % CortaPapelDoPonto.PRECO_CORTAPAPEL
	botao_corta_papel_do_ponto.disabled = CortaPapelDoPonto.comprada or Grana.grana < CortaPapelDoPonto.PRECO_CORTAPAPEL
	botao_corta_papel_do_ponto.pressed.connect(func() -> void:
		CortaPapelDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_corta_papel_do_ponto)
	var botao_tampa_de_barril_do_bar := Button.new()
	botao_tampa_de_barril_do_bar.text = "TAMPA DE BARRIL DO BAR (R$ %d) — cada visita rende +R$11 a tampa de barril pendurada na parede do bar servia de bandeja da rodada e a visita que carregava a tampa cheia não derrubava uma gota e cada visita rendia prata" % TampaDeBarrilDoBar.PRECO_TAMPABARRIL
	botao_tampa_de_barril_do_bar.disabled = TampaDeBarrilDoBar.comprada or Grana.grana < TampaDeBarrilDoBar.PRECO_TAMPABARRIL
	botao_tampa_de_barril_do_bar.pressed.connect(func() -> void:
		TampaDeBarrilDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_tampa_de_barril_do_bar)
	var botao_porta_bicicleta_da_esquina := Button.new()
	botao_porta_bicicleta_da_esquina.text = "PORTA-BICICLETA DA ESQUINA (R$ %d) — cada visita rende +R$11 o porta-bicicleta de ferro na calçada da esquina segurava a magrela da vila e a visita que chegava de bicicleta entrava direto na conversa sem se preocupar e cada visita rendia prata" % PortaBicicletaDaEsquina.PRECO_PORTABICI
	botao_porta_bicicleta_da_esquina.disabled = PortaBicicletaDaEsquina.comprada or Grana.grana < PortaBicicletaDaEsquina.PRECO_PORTABICI
	botao_porta_bicicleta_da_esquina.pressed.connect(func() -> void:
		PortaBicicletaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_bicicleta_da_esquina)
	var botao_cortina_de_retalhos_da_adega := Button.new()
	botao_cortina_de_retalhos_da_adega.text = "CORTINA DE RETALHOS DA ADEGA (R$ %d) — cada visita rende +R$11 a cortina de retalhos na porta da cozinha da adega contava a história de cada pano doado e o fregues que atravessava a cortina entrava na memória da casa e cada visita rendia prata" % CortinaDeRetalhosDaAdega.PRECO_CORTINA
	botao_cortina_de_retalhos_da_adega.disabled = CortinaDeRetalhosDaAdega.comprada or Grana.grana < CortinaDeRetalhosDaAdega.PRECO_CORTINA
	botao_cortina_de_retalhos_da_adega.pressed.connect(func() -> void:
		CortinaDeRetalhosDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_cortina_de_retalhos_da_adega)
	var botao_suporte_de_mangueira_do_quintal := Button.new()
	botao_suporte_de_mangueira_do_quintal.text = "SUPORTE DE MANGUEIRA DO QUINTAL (R$ %d) — cada visita rende +R$11 o suporte de pneu velho enrolava a mangueira do quintal sem nó e a visita que ajudava a regar nunca mais enrolou mangueira errada na vida e cada visita rendia prata" % SuporteDeMangueiraDoQuintal.PRECO_MANGUEIRA
	botao_suporte_de_mangueira_do_quintal.disabled = SuporteDeMangueiraDoQuintal.comprada or Grana.grana < SuporteDeMangueiraDoQuintal.PRECO_MANGUEIRA
	botao_suporte_de_mangueira_do_quintal.pressed.connect(func() -> void:
		SuporteDeMangueiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_suporte_de_mangueira_do_quintal)
	var botao_cachepo_de_croche_do_ponto := Button.new()
	botao_cachepo_de_croche_do_ponto.text = "CACHÊPÔ DE CROCHÊ DO PONTO (R$ %d) — cada visita rende +R$11 o cachepô de crochê pendurado na janela do ponto segurava a samambaia da sogra e a visita que elogiava o crochê ouvia a história de cada ponto da linha e cada visita rendia prata" % CachepoDeCrocheDoPonto.PRECO_CACHEPO
	botao_cachepo_de_croche_do_ponto.disabled = CachepoDeCrocheDoPonto.comprada or Grana.grana < CachepoDeCrocheDoPonto.PRECO_CACHEPO
	botao_cachepo_de_croche_do_ponto.pressed.connect(func() -> void:
		CachepoDeCrocheDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_cachepo_de_croche_do_ponto)
	var botao_quadro_de_classificacao_do_bar := Button.new()
	botao_quadro_de_classificacao_do_bar.text = "QUADRO DE CLASSIFICAÇÃO DO BAR (R$ %d) — cada visita rende +R$11 o quadro de classificação na parede do bar anotava o campeão do dominó do mês e a visita que subia no quadro ganhava a foto pendurada emoldurada e cada visita rendia prata" % QuadroDeClassificaçãoDoBar.PRECO_CLASSIFICACAO
	botao_quadro_de_classificacao_do_bar.disabled = QuadroDeClassificaçãoDoBar.comprada or Grana.grana < QuadroDeClassificaçãoDoBar.PRECO_CLASSIFICACAO
	botao_quadro_de_classificacao_do_bar.pressed.connect(func() -> void:
		QuadroDeClassificaçãoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_quadro_de_classificacao_do_bar)
	var botao_lixeira_comunitaria_da_esquina := Button.new()
	botao_lixeira_comunitaria_da_esquina.text = "LIXEIRA COMUNITÁRIA DA ESQUINA (R$ %d) — cada visita rende +R$11 a lixeira comunitária pintada de verde na esquina ensinava a vila a não jogar no chão e a visita que jogava o papel certo recebia o agradecimento da calçada e cada visita rendia prata" % LixeiraComunitariaDaEsquina.PRECO_LIXEIRA
	botao_lixeira_comunitaria_da_esquina.disabled = LixeiraComunitariaDaEsquina.comprada or Grana.grana < LixeiraComunitariaDaEsquina.PRECO_LIXEIRA
	botao_lixeira_comunitaria_da_esquina.pressed.connect(func() -> void:
		LixeiraComunitariaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_lixeira_comunitaria_da_esquina)
	var botao_tabua_de_queijos_da_adega := Button.new()
	botao_tabua_de_queijos_da_adega.text = "TÁBUA DE QUEIJOS DA ADEGA (R$ %d) — cada visita rende +R$11 a tábua de queijos no balcão da adega apresentava a serra da canastra em fatias e o fregues que montava a tábua pro cliente virava mestre do tira-gosto e cada visita rendia prata" % TábuaDeQueijosDaAdega.PRECO_TABUA
	botao_tabua_de_queijos_da_adega.disabled = TábuaDeQueijosDaAdega.comprada or Grana.grana < TábuaDeQueijosDaAdega.PRECO_TABUA
	botao_tabua_de_queijos_da_adega.pressed.connect(func() -> void:
		TábuaDeQueijosDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_tabua_de_queijos_da_adega)
	var botao_canteiro_de_flores_do_quintal := Button.new()
	botao_canteiro_de_flores_do_quintal.text = "CANTEIRO DE FLORES DO QUINTAL (R$ %d) — cada visita rende +R$11 o canteiro de flores na entrada do quintal coloria a chegada da visita e quem chegava na flor da manhã entrava com a alma lavada e cada visita rendia prata" % CanteiroDeFloresDoQuintal.PRECO_CANTEIROFLOR
	botao_canteiro_de_flores_do_quintal.disabled = CanteiroDeFloresDoQuintal.comprada or Grana.grana < CanteiroDeFloresDoQuintal.PRECO_CANTEIROFLOR
	botao_canteiro_de_flores_do_quintal.pressed.connect(func() -> void:
		CanteiroDeFloresDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_canteiro_de_flores_do_quintal)
	var botao_borrifador_de_planta_do_ponto := Button.new()
	botao_borrifador_de_planta_do_ponto.text = "BORRIFADOR DE PLANTA DO PONTO (R$ %d) — cada visita rende +R$11 o borrifador de plástico no balcão do ponto refrescava a folha da planta da entrada e a visita que borrifava a planta já entrava na conversa com o dedo molhado e cada visita rendia prata" % BorrifadorDePlantaDoPonto.PRECO_BORRIFADOR
	botao_borrifador_de_planta_do_ponto.disabled = BorrifadorDePlantaDoPonto.comprada or Grana.grana < BorrifadorDePlantaDoPonto.PRECO_BORRIFADOR
	botao_borrifador_de_planta_do_ponto.pressed.connect(func() -> void:
		BorrifadorDePlantaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_borrifador_de_planta_do_ponto)
	var botao_gelo_de_lata_do_bar := Button.new()
	botao_gelo_de_lata_do_bar.text = "GELO DE LATA DO BAR (R$ %d) — cada visita rende +R$11 a lata de gelo embaixo do balcão do bar gelava a gelada da tarde e a visita que pescava o gelo com a mão ganhava a fama de dono da caneca mais fria e cada visita rendia prata" % GeloDeLataDoBar.PRECO_GELO
	botao_gelo_de_lata_do_bar.disabled = GeloDeLataDoBar.comprada or Grana.grana < GeloDeLataDoBar.PRECO_GELO
	botao_gelo_de_lata_do_bar.pressed.connect(func() -> void:
		GeloDeLataDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_gelo_de_lata_do_bar)
	var botao_bicicletario_da_esquina := Button.new()
	botao_bicicletario_da_esquina.text = "BICICLETÁRIO DA ESQUINA (R$ %d) — cada visita rende +R$11 o bicicletário de cano na esquina guardava a magrela da roda e a visita que trancava a bike ficava até a última história sem pressa do caminho e cada visita rendia prata" % BicicletarioDaEsquina.PRECO_BICICLETARIO
	botao_bicicletario_da_esquina.disabled = BicicletarioDaEsquina.comprada or Grana.grana < BicicletarioDaEsquina.PRECO_BICICLETARIO
	botao_bicicletario_da_esquina.pressed.connect(func() -> void:
		BicicletarioDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_bicicletario_da_esquina)
	var botao_rapadura_do_balcao_da_adega := Button.new()
	botao_rapadura_do_balcao_da_adega.text = "RAPADURA DO BALCÃO DA ADEGA (R$ %d) — cada visita rende +R$11 a rapadura de latinha no balcão da adega adoçava o café do fregues da roça e o fregues que mordia a rapadura lembrava da infância no engenho e cada visita rendia prata" % RapaduraDoBalcãoDaAdega.PRECO_RAPADURA
	botao_rapadura_do_balcao_da_adega.disabled = RapaduraDoBalcãoDaAdega.comprada or Grana.grana < RapaduraDoBalcãoDaAdega.PRECO_RAPADURA
	botao_rapadura_do_balcao_da_adega.pressed.connect(func() -> void:
		RapaduraDoBalcãoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_rapadura_do_balcao_da_adega)
	var botao_varal_de_ervas_do_quintal := Button.new()
	botao_varal_de_ervas_do_quintal.text = "VARAL DE ERVAS DO QUINTAL (R$ %d) — cada visita rende +R$11 o varal de ervas no sol do quintal secava o boldo e o hortelã do chá e a visita que colhia as ervas secas levava o chá da noite de presente e cada visita rendia prata" % VaralDeErvasDoQuintal.PRECO_VARALERVAS
	botao_varal_de_ervas_do_quintal.disabled = VaralDeErvasDoQuintal.comprada or Grana.grana < VaralDeErvasDoQuintal.PRECO_VARALERVAS
	botao_varal_de_ervas_do_quintal.pressed.connect(func() -> void:
		VaralDeErvasDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_varal_de_ervas_do_quintal)
	var botao_porta_guardanapo_de_pano_do_ponto := Button.new()
	botao_porta_guardanapo_de_pano_do_ponto.text = "PORTA-GUARDANAPO DE PANO DO PONTO (R$ %d) — cada visita rende +R$11 o porta-guardanapo de pano de retina no balcão do ponto embrulhava o pão na hora e a visita que levava o pão embrulhado saia com o cheiro de forno no abraço e cada visita rendia prata" % PortaGuardanapoDePanoDoPonto.PRECO_GUARDAPANO
	botao_porta_guardanapo_de_pano_do_ponto.disabled = PortaGuardanapoDePanoDoPonto.comprada or Grana.grana < PortaGuardanapoDePanoDoPonto.PRECO_GUARDAPANO
	botao_porta_guardanapo_de_pano_do_ponto.pressed.connect(func() -> void:
		PortaGuardanapoDePanoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_guardanapo_de_pano_do_ponto)
	var botao_caixa_de_musica_do_bar := Button.new()
	botao_caixa_de_musica_do_bar.text = "CAIXA DE MÚSICA DO BAR (R$ %d) — cada visita rende +R$11 a caixa de música antiga no canto do bar tocava o lambari da moda antiga e a visita que pedia a música dançava com a cadeira na cozinha e cada visita rendia prata" % CaixaDeMusicaDoBar.PRECO_MUSICA
	botao_caixa_de_musica_do_bar.disabled = CaixaDeMusicaDoBar.comprada or Grana.grana < CaixaDeMusicaDoBar.PRECO_MUSICA
	botao_caixa_de_musica_do_bar.pressed.connect(func() -> void:
		CaixaDeMusicaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_de_musica_do_bar)
	var botao_boca_de_lobo_da_esquina := Button.new()
	botao_boca_de_lobo_da_esquina.text = "BOCA DE LOBO DA ESQUINA (R$ %d) — cada visita rende +R$11 a boca de lobo na esquina engolia a chuva da tarde e a visita que saltava por cima dela na brincadeira ficava sem molhar o pé e com a fama de ligeiro e cada visita rendia prata" % BocaDeLoboDaEsquina.PRECO_BOCALOBO
	botao_boca_de_lobo_da_esquina.disabled = BocaDeLoboDaEsquina.comprada or Grana.grana < BocaDeLoboDaEsquina.PRECO_BOCALOBO
	botao_boca_de_lobo_da_esquina.pressed.connect(func() -> void:
		BocaDeLoboDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_boca_de_lobo_da_esquina)
	var botao_caixinha_de_pimenta_da_adega := Button.new()
	botao_caixinha_de_pimenta_da_adega.text = "CAIXINHA DE PIMENTA DA ADEGA (R$ %d) — cada visita rende +R$11 a caixinha de pimenta de mel no balcão da adega era o desafio do fregues novo e quem provava sem beber água ganhava a rodada por conta da casa e cada visita rendia prata" % CaixinhaDePimentaDaAdega.PRECO_CAIXINHA
	botao_caixinha_de_pimenta_da_adega.disabled = CaixinhaDePimentaDaAdega.comprada or Grana.grana < CaixinhaDePimentaDaAdega.PRECO_CAIXINHA
	botao_caixinha_de_pimenta_da_adega.pressed.connect(func() -> void:
		CaixinhaDePimentaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_caixinha_de_pimenta_da_adega)
	var botao_chaleira_de_fumaca_do_quintal := Button.new()
	botao_chaleira_de_fumaca_do_quintal.text = "CHALEIRA DE FUMAÇA DO QUINTAL (R$ %d) — cada visita rende +R$11 a chaleira de fumaça no fogão a lenha do quintal cantava a hora do café e a visita que ouvia o assobio da chaleira já puxava a cadeira pra mesa e cada visita rendia prata" % ChaleiraDeFumacaDoQuintal.PRECO_CHALEIRA
	botao_chaleira_de_fumaca_do_quintal.disabled = ChaleiraDeFumacaDoQuintal.comprada or Grana.grana < ChaleiraDeFumacaDoQuintal.PRECO_CHALEIRA
	botao_chaleira_de_fumaca_do_quintal.pressed.connect(func() -> void:
		ChaleiraDeFumacaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_chaleira_de_fumaca_do_quintal)
	var botao_ferrinho_de_unha_do_ponto := Button.new()
	botao_ferrinho_de_unha_do_ponto.text = "FERRINHO DE UNHA DO PONTO (R$ %d) — cada visita rende +R$11 o ferrinho de unha na caixinha do balcão do ponto arranjava o dedo do fregues apressado e a visita que saia com a unha arrumada sentia que a casa cuidava dele e cada visita rendia prata" % FerrinhoDeUnhaDoPonto.PRECO_FERRINHO
	botao_ferrinho_de_unha_do_ponto.disabled = FerrinhoDeUnhaDoPonto.comprada or Grana.grana < FerrinhoDeUnhaDoPonto.PRECO_FERRINHO
	botao_ferrinho_de_unha_do_ponto.pressed.connect(func() -> void:
		FerrinhoDeUnhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_ferrinho_de_unha_do_ponto)
	var botao_caneco_de_aluminio_do_bar := Button.new()
	botao_caneco_de_aluminio_do_bar.text = "CANECO DE ALUMÍNIO DO BAR (R$ %d) — cada visita rende +R$11 o caneco de alumínio congelado no freezer do bar estalava de frio e a visita que ouvia o estalo do caneco já pedia a gelada antes de sentar e cada visita rendia prata" % CanecoDeAluminioDoBar.PRECO_CANECO
	botao_caneco_de_aluminio_do_bar.disabled = CanecoDeAluminioDoBar.comprada or Grana.grana < CanecoDeAluminioDoBar.PRECO_CANECO
	botao_caneco_de_aluminio_do_bar.pressed.connect(func() -> void:
		CanecoDeAluminioDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_caneco_de_aluminio_do_bar)
	var botao_lombada_da_esquina := Button.new()
	botao_lombada_da_esquina.text = "LOMBADA DA ESQUINA (R$ %d) — cada visita rende +R$11 a lombada pintada de amarelo na esquina segurava a velocidade da rua e a visita que freava na lombada acenava pra roda da calçada sem deixar a conversa e cada visita rendia prata" % LombadaDaEsquina.PRECO_LOMBADA
	botao_lombada_da_esquina.disabled = LombadaDaEsquina.comprada or Grana.grana < LombadaDaEsquina.PRECO_LOMBADA
	botao_lombada_da_esquina.pressed.connect(func() -> void:
		LombadaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_lombada_da_esquina)
	var botao_garrafa_de_pinga_da_adega := Button.new()
	botao_garrafa_de_pinga_da_adega.text = "GARRAFA DE CACHAÇA DA ADEGA (R$ %d) — cada visita rende +R$11 a garrafa de cachaça artesanal no balcão da adega era a medalha da casa e o fregues que brindava o dedinho curtia a prova do sítio do compadre e cada visita rendia prata" % GarrafaDePingaDaAdega.PRECO_PINGA
	botao_garrafa_de_pinga_da_adega.disabled = GarrafaDePingaDaAdega.comprada or Grana.grana < GarrafaDePingaDaAdega.PRECO_PINGA
	botao_garrafa_de_pinga_da_adega.pressed.connect(func() -> void:
		GarrafaDePingaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_garrafa_de_pinga_da_adega)
	var botao_cordao_de_varal_do_quintal := Button.new()
	botao_cordao_de_varal_do_quintal.text = "CORDÃO DE VARAL DO QUINTAL (R$ %d) — cada visita rende +R$11 o cordão de varal esticado entre o morro do quintal virava bandeira da festa junina e a visita que chegava debaixo das bandeirinhas já entrava na quadrilha e cada visita rendia prata" % CordãoDeVaralDoQuintal.PRECO_CORDAO
	botao_cordao_de_varal_do_quintal.disabled = CordãoDeVaralDoQuintal.comprada or Grana.grana < CordãoDeVaralDoQuintal.PRECO_CORDAO
	botao_cordao_de_varal_do_quintal.pressed.connect(func() -> void:
		CordãoDeVaralDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cordao_de_varal_do_quintal)
	var botao_torneirinha_da_pia_do_ponto := Button.new()
	botao_torneirinha_da_pia_do_ponto.text = "TORNEIRINHA DA PIA DO PONTO (R$ %d) — cada visita rende +R$11 a torneirinha da pia do ponto pingava a água da bica e a visita que lavava as mãos na torneirinha saia com o cheiro de sabão de coco da casa e cada visita rendia prata" % TorneirinhaDaPiaDoPonto.PRECO_TORNEIRINHA
	botao_torneirinha_da_pia_do_ponto.disabled = TorneirinhaDaPiaDoPonto.comprada or Grana.grana < TorneirinhaDaPiaDoPonto.PRECO_TORNEIRINHA
	botao_torneirinha_da_pia_do_ponto.pressed.connect(func() -> void:
		TorneirinhaDaPiaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_torneirinha_da_pia_do_ponto)
	var botao_mural_de_recados_do_bar := Button.new()
	botao_mural_de_recados_do_bar.text = "MURAL DE RECADOS DO BAR (R$ %d) — cada visita rende +R$11 o mural de recados na porta do bar pendurava o bilhete da rodada de sábado e a visita que deixava o recado voltava no dia marcado sem falta e cada visita rendia prata" % MuralDeRecadosDoBar.PRECO_MURALRECADO
	botao_mural_de_recados_do_bar.disabled = MuralDeRecadosDoBar.comprada or Grana.grana < MuralDeRecadosDoBar.PRECO_MURALRECADO
	botao_mural_de_recados_do_bar.pressed.connect(func() -> void:
		MuralDeRecadosDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_mural_de_recados_do_bar)
	var botao_placa_da_rua_da_esquina := Button.new()
	botao_placa_da_rua_da_esquina.text = "PLACA DA RUA DA ESQUINA (R$ %d) — cada visita rende +R$11 a placa da rua na esquina batizada com nome de santo era o endereço do coração da vila e a visita que fotografava a placa levava o CEP da saudade e cada visita rendia prata" % PlacaDaRuaDaEsquina.PRECO_PLACA
	botao_placa_da_rua_da_esquina.disabled = PlacaDaRuaDaEsquina.comprada or Grana.grana < PlacaDaRuaDaEsquina.PRECO_PLACA
	botao_placa_da_rua_da_esquina.pressed.connect(func() -> void:
		PlacaDaRuaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_placa_da_rua_da_esquina)
	var botao_cestinha_de_pao_da_adega := Button.new()
	botao_cestinha_de_pao_da_adega.text = "CESTINHA DE PÃO DA ADEGA (R$ %d) — cada visita rende +R$11 a cestinha de pão quente no balcão da adega abria o almoço da roda e o fregues que pegava o pão da ponta já pedia o pão do meio pra si e cada visita rendia prata" % CestinhaDePãoDaAdega.PRECO_CESTINHA
	botao_cestinha_de_pao_da_adega.disabled = CestinhaDePãoDaAdega.comprada or Grana.grana < CestinhaDePãoDaAdega.PRECO_CESTINHA
	botao_cestinha_de_pao_da_adega.pressed.connect(func() -> void:
		CestinhaDePãoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_cestinha_de_pao_da_adega)
	var botao_fogao_a_lenha_do_quintal := Button.new()
	botao_fogao_a_lenha_do_quintal.text = "FOGÃO A LENHA DO QUINTAL (R$ %d) — cada visita rende +R$11 o fogão a lenha no canto do quintal assava o pão da manhã de domingo e a visita que sentava no banquinho do lado do fogo nunca mais queria o inverno da cidade e cada visita rendia prata" % FogãoALenhaDoQuintal.PRECO_FOGAOLENHA
	botao_fogao_a_lenha_do_quintal.disabled = FogãoALenhaDoQuintal.comprada or Grana.grana < FogãoALenhaDoQuintal.PRECO_FOGAOLENHA
	botao_fogao_a_lenha_do_quintal.pressed.connect(func() -> void:
		FogãoALenhaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_fogao_a_lenha_do_quintal)
	var botao_abre_garrafa_de_balcao_do_ponto := Button.new()
	botao_abre_garrafa_de_balcao_do_ponto.text = "ABRE-GARRAFA DE BALCÃO DO PONTO (R$ %d) — cada visita rende +R$11 o abre-garrafa parafusado na quina do balcão do ponto abria o refresco da tarde num único gesto e a visita que ouvia o click da tampa já puxava a cadeira e cada visita rendia prata" % AbreGarrafaDeBalcãoDoPonto.PRECO_ABREGARRAFA
	botao_abre_garrafa_de_balcao_do_ponto.disabled = AbreGarrafaDeBalcãoDoPonto.comprada or Grana.grana < AbreGarrafaDeBalcãoDoPonto.PRECO_ABREGARRAFA
	botao_abre_garrafa_de_balcao_do_ponto.pressed.connect(func() -> void:
		AbreGarrafaDeBalcãoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_abre_garrafa_de_balcao_do_ponto)
	var botao_geladeira_de_porta_aberta_do_bar := Button.new()
	botao_geladeira_de_porta_aberta_do_bar.text = "GELADEIRA DE PORTA ABERTA DO BAR (R$ %d) — cada visita rende +R$11 a geladeira de porta aberta com cortina de plástico no bar mostrava o estoque da noite e a visita que abria a geladeira sentia o frio escorrer pelo braço e escolhia a gelada na hora e cada visita rendia prata" % GeladeiraDePortaAbertaDoBar.PRECO_GELADEIRABAR
	botao_geladeira_de_porta_aberta_do_bar.disabled = GeladeiraDePortaAbertaDoBar.comprada or Grana.grana < GeladeiraDePortaAbertaDoBar.PRECO_GELADEIRABAR
	botao_geladeira_de_porta_aberta_do_bar.pressed.connect(func() -> void:
		GeladeiraDePortaAbertaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_geladeira_de_porta_aberta_do_bar)
	var botao_meio_fio_pintado_da_esquina := Button.new()
	botao_meio_fio_pintado_da_esquina.text = "MEIO-FIO PINTADO DA ESQUINA (R$ %d) — cada visita rende +R$11 o meio-fio pintado de listras na esquina reservava a vaga do entregador da vila e a visita que parava no meio-fio certo recebia o recado da fila sem perder a vez e cada visita rendia prata" % MeioFioPintadoDaEsquina.PRECO_MEIOFIO
	botao_meio_fio_pintado_da_esquina.disabled = MeioFioPintadoDaEsquina.comprada or Grana.grana < MeioFioPintadoDaEsquina.PRECO_MEIOFIO
	botao_meio_fio_pintado_da_esquina.pressed.connect(func() -> void:
		MeioFioPintadoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_meio_fio_pintado_da_esquina)
	var botao_tapete_de_palha_da_adega := Button.new()
	botao_tapete_de_palha_da_adega.text = "TAPETE DE PALHA DA ADEGA (R$ %d) — cada visita rende +R$11 o tapete de palha na entrada da adega recebia a poeira da rua e a visita que limpava a bota no tapete entrava como quem entra na casa de parente e cada visita rendia prata" % TapeteDePalhaDaAdega.PRECO_TAPETE
	botao_tapete_de_palha_da_adega.disabled = TapeteDePalhaDaAdega.comprada or Grana.grana < TapeteDePalhaDaAdega.PRECO_TAPETE
	botao_tapete_de_palha_da_adega.pressed.connect(func() -> void:
		TapeteDePalhaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_tapete_de_palha_da_adega)
	var botao_roda_de_pneu_do_quintal := Button.new()
	botao_roda_de_pneu_do_quintal.text = "RODA DE PNEU DO QUINTAL (R$ %d) — cada visita rende +R$11 a meia roda de pneu enterrada no quintal virava o vaso do tempero da casa e a visita que colhia a cebolinha no pneu elogiava a esperteza do avô e cada visita rendia prata" % RodaDePneuDoQuintal.PRECO_RODAPNEU
	botao_roda_de_pneu_do_quintal.disabled = RodaDePneuDoQuintal.comprada or Grana.grana < RodaDePneuDoQuintal.PRECO_RODAPNEU
	botao_roda_de_pneu_do_quintal.pressed.connect(func() -> void:
		RodaDePneuDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_roda_de_pneu_do_quintal)
	var botao_moldura_da_balcao_do_ponto := Button.new()
	botao_moldura_da_balcao_do_ponto.text = "MOLDURA DO BALCÃO DO PONTO (R$ %d) — cada visita rende +R$11 a moldura de foto na parede do ponto guardava a retrato da fundação da casa e a visita que olhava a moldura ouvia a história do primeiro café servido e cada visita rendia prata" % MolduraDoBalcaoDoPonto.PRECO_MOLDURA
	botao_moldura_da_balcao_do_ponto.disabled = MolduraDoBalcaoDoPonto.comprada or Grana.grana < MolduraDoBalcaoDoPonto.PRECO_MOLDURA
	botao_moldura_da_balcao_do_ponto.pressed.connect(func() -> void:
		MolduraDoBalcaoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_moldura_da_balcao_do_ponto)
	var botao_porta_treco_da_cozinha_do_bar := Button.new()
	botao_porta_treco_da_cozinha_do_bar.text = "PORTA-TRECO DA COZINHA DO BAR (R$ %d) — cada visita rende +R$11 o porta-treco atrás da cozinha do bar guardava o abridor, o ralador e o palito da rodada e a visita que pedia qualquer treco ouvia o dono achar no escuro de olho fechado e cada visita rendia prata" % PortaTrecoDaCozinhaDoBar.PRECO_PORTATRECO
	botao_porta_treco_da_cozinha_do_bar.disabled = PortaTrecoDaCozinhaDoBar.comprada or Grana.grana < PortaTrecoDaCozinhaDoBar.PRECO_PORTATRECO
	botao_porta_treco_da_cozinha_do_bar.pressed.connect(func() -> void:
		PortaTrecoDaCozinhaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_treco_da_cozinha_do_bar)
	var botao_jardineira_da_mureta_da_esquina := Button.new()
	botao_jardineira_da_mureta_da_esquina.text = "JARDINEIRA DA MURETA DA ESQUINA (R$ %d) — cada visita rende +R$11 a jardineira na mureta da esquina florescia o vermelho da tarde e a visita que sentava ao lado das flores recebia o perfume de graça junto com a conversa e cada visita rendia prata" % JardineiraDaMuretaDaEsquina.PRECO_JARDINEIRAESQ
	botao_jardineira_da_mureta_da_esquina.disabled = JardineiraDaMuretaDaEsquina.comprada or Grana.grana < JardineiraDaMuretaDaEsquina.PRECO_JARDINEIRAESQ
	botao_jardineira_da_mureta_da_esquina.pressed.connect(func() -> void:
		JardineiraDaMuretaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_jardineira_da_mureta_da_esquina)
	var botao_cuscuz_da_panela_da_adega := Button.new()
	botao_cuscuz_da_panela_da_adega.text = "CUSCUZ DA PANELA DA ADEGA (R$ %d) — cada visita rende +R$11 o cuscuz da panela de barro na adega era o café da manhã do fregues da feira e quem provava o cuscuz no barro jurava que o milho sabia mais doce e cada visita rendia prata" % CuscuzDaPanelaDaAdega.PRECO_CUSCUZPANELA
	botao_cuscuz_da_panela_da_adega.disabled = CuscuzDaPanelaDaAdega.comprada or Grana.grana < CuscuzDaPanelaDaAdega.PRECO_CUSCUZPANELA
	botao_cuscuz_da_panela_da_adega.pressed.connect(func() -> void:
		CuscuzDaPanelaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_cuscuz_da_panela_da_adega)
	var botao_varal_de_pano_de_prato_do_quintal := Button.new()
	botao_varal_de_pano_de_prato_do_quintal.text = "VARAL DE PANO DE PRATO DO QUINTAL (R$ %d) — cada visita rende +R$11 o varal de pano de prato atrás da cozinha do quintal balançava o xadrez vermelho ao vento e a visita que jantava na mesa via o pano secando e se sentia em casa de vó e cada visita rendia prata" % VaralDePanoDePratoDoQuintal.PRECO_VARALPRATO
	botao_varal_de_pano_de_prato_do_quintal.disabled = VaralDePanoDePratoDoQuintal.comprada or Grana.grana < VaralDePanoDePratoDoQuintal.PRECO_VARALPRATO
	botao_varal_de_pano_de_prato_do_quintal.pressed.connect(func() -> void:
		VaralDePanoDePratoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_varal_de_pano_de_prato_do_quintal)
	var botao_filtro_de_cafe_do_balcao_do_ponto := Button.new()
	botao_filtro_de_cafe_do_balcao_do_ponto.text = "Filtro de café do balcão (R$ %d) — cada visita rende +R$11 o filtro de pano pendurado na borda do balcão do ponto passava o café do dia inteiro e a visita que cheirava o pano molhado já puxava a cadeira e cada visita rendia prata" % FiltroDeCaféDoBalcãoDoPonto.PRECO_filtrocafe
	botao_filtro_de_cafe_do_balcao_do_ponto.disabled = FiltroDeCaféDoBalcãoDoPonto.comprada or Grana.grana < FiltroDeCaféDoBalcãoDoPonto.PRECO_filtrocafe
	botao_filtro_de_cafe_do_balcao_do_ponto.pressed.connect(func() -> void:
		FiltroDeCaféDoBalcãoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_filtro_de_cafe_do_balcao_do_ponto)
	var botao_tabuleta_de_neon_do_bar := Button.new()
	botao_tabuleta_de_neon_do_bar.text = "Tabuleta de neon do bar (R$ %d) — cada visita rende +R$11 a tabuleta de neon vermelho na parede do bar piscava o nome da casa e a visita que vinha de longe guiava pelo brilho e chegava na rodada e cada visita rendia prata" % TabuletaDeNeonDoBar.PRECO_tabuletaneon
	botao_tabuleta_de_neon_do_bar.disabled = TabuletaDeNeonDoBar.comprada or Grana.grana < TabuletaDeNeonDoBar.PRECO_tabuletaneon
	botao_tabuleta_de_neon_do_bar.pressed.connect(func() -> void:
		TabuletaDeNeonDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_tabuleta_de_neon_do_bar)
	var botao_lampiao_da_esquina := Button.new()
	botao_lampiao_da_esquina.text = "Lampião da esquina (R$ %d) — cada visita rende +R$11 o lampião de vidro na esquina acendia antes do anoitecer e a visita que voltava tarde via a luz daqui da outra ponta da rua e apressava o passo e cada visita rendia prata" % LampiãoDaEsquina.PRECO_lampiao
	botao_lampiao_da_esquina.disabled = LampiãoDaEsquina.comprada or Grana.grana < LampiãoDaEsquina.PRECO_lampiao
	botao_lampiao_da_esquina.pressed.connect(func() -> void:
		LampiãoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_lampiao_da_esquina)
	var botao_pilha_de_lenha_da_adega := Button.new()
	botao_pilha_de_lenha_da_adega.text = "Pilha de lenha da adega (R$ %d) — cada visita rende +R$11 a pilha de lenha encostada na parede da adega alimentava o forno do pão e a visita que sentia o cheiro da fumaça já sabia que tinha bolo quente e cada visita rendia prata" % PilhaDeLenhaDaAdega.PRECO_pilhalenha
	botao_pilha_de_lenha_da_adega.disabled = PilhaDeLenhaDaAdega.comprada or Grana.grana < PilhaDeLenhaDaAdega.PRECO_pilhalenha
	botao_pilha_de_lenha_da_adega.pressed.connect(func() -> void:
		PilhaDeLenhaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_pilha_de_lenha_da_adega)
	var botao_casa_de_passarinho_do_quintal := Button.new()
	botao_casa_de_passarinho_do_quintal.text = "Casa de passarinho do quintal (R$ %d) — cada visita rende +R$11 a casa de passarinho no galho do quintal era de quem quisesse morar e a visita que via o sabiá entrando e saindo ficava olhando esquecendo da hora e cada visita rendia prata" % CasaDePassarinhoDoQuintal.PRECO_casapassaro
	botao_casa_de_passarinho_do_quintal.disabled = CasaDePassarinhoDoQuintal.comprada or Grana.grana < CasaDePassarinhoDoQuintal.PRECO_casapassaro
	botao_casa_de_passarinho_do_quintal.pressed.connect(func() -> void:
		CasaDePassarinhoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_casa_de_passarinho_do_quintal)
	var botao_caixa_registradora_do_ponto := Button.new()
	botao_caixa_registradora_do_ponto.text = "Caixa registradora do ponto (R$ %d) — cada visita rende +R$11 a caixa registradora antiga do ponto cantava a gaveta com um ding e a visita que ouvia o ding lembrava da padaria da infância e cada visita rendia prata" % CaixaRegistradoraDoPonto.PRECO_caixareg
	botao_caixa_registradora_do_ponto.disabled = CaixaRegistradoraDoPonto.comprada or Grana.grana < CaixaRegistradoraDoPonto.PRECO_caixareg
	botao_caixa_registradora_do_ponto.pressed.connect(func() -> void:
		CaixaRegistradoraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_registradora_do_ponto)
	var botao_sino_da_porta_do_bar := Button.new()
	botao_sino_da_porta_do_bar.text = "Sino da porta do bar (R$ %d) — cada visita rende +R$11 o sino de bronze na porta do bar anunciava cada entrada e a visita que entrava ouvia o ding-dong e a mesa do fundo já gritava senta aqui e cada visita rendia prata" % SinoDaPortaDoBar.PRECO_sinoporta
	botao_sino_da_porta_do_bar.disabled = SinoDaPortaDoBar.comprada or Grana.grana < SinoDaPortaDoBar.PRECO_sinoporta
	botao_sino_da_porta_do_bar.pressed.connect(func() -> void:
		SinoDaPortaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_sino_da_porta_do_bar)
	var botao_placa_de_rua_da_esquina := Button.new()
	botao_placa_de_rua_da_esquina.text = "Placa de rua da esquina (R$ %d) — cada visita rende +R$11 a placa de rua na esquina virava ponto de encontro da vila e a visita que dizia te espero na placa chegava sempre na hora do sol e cada visita rendia prata" % PlacaDeRuaDaEsquina.PRECO_placarua
	botao_placa_de_rua_da_esquina.disabled = PlacaDeRuaDaEsquina.comprada or Grana.grana < PlacaDeRuaDaEsquina.PRECO_placarua
	botao_placa_de_rua_da_esquina.pressed.connect(func() -> void:
		PlacaDeRuaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_placa_de_rua_da_esquina)
	var botao_suqueira_da_adega := Button.new()
	botao_suqueira_da_adega.text = "Suqueira da adega (R$ %d) — cada visita rende +R$11 a suqueira de vidro na mesa da adega guardava o suco do dia e a visita que servia o copo viu a polpa assentar e pedia outra rodada de pão e cada visita rendia prata" % SuqueiraDaAdega.PRECO_suqueira
	botao_suqueira_da_adega.disabled = SuqueiraDaAdega.comprada or Grana.grana < SuqueiraDaAdega.PRECO_suqueira
	botao_suqueira_da_adega.pressed.connect(func() -> void:
		SuqueiraDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_suqueira_da_adega)
	var botao_tanque_de_roupa_do_quintal := Button.new()
	botao_tanque_de_roupa_do_quintal.text = "Tanque de roupa do quintal (R$ %d) — cada visita rende +R$11 o tanque de cimento no quintal era a lavanderia da casa e a visita que ouvia o atrito da tabua sabia que a semana tava em dia e cada visita rendia prata" % TanqueDeRoupaDoQuintal.PRECO_tanqueroupa
	botao_tanque_de_roupa_do_quintal.disabled = TanqueDeRoupaDoQuintal.comprada or Grana.grana < TanqueDeRoupaDoQuintal.PRECO_tanqueroupa
	botao_tanque_de_roupa_do_quintal.pressed.connect(func() -> void:
		TanqueDeRoupaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_tanque_de_roupa_do_quintal)
	var botao_porta_guardanapo_do_ponto := Button.new()
	botao_porta_guardanapo_do_ponto.text = "Porta-guardanapo do ponto (R$ %d) — cada visita rende +R$11 o porta-guardanapo de lata no balcão do ponto nunca ficava vazio e a visita que pegava o guardanapo dobrava em barquinho e deixava na mesa e cada visita rendia prata" % PortaGuardanapoDoPonto.PRECO_guardanapo
	botao_porta_guardanapo_do_ponto.disabled = PortaGuardanapoDoPonto.comprada or Grana.grana < PortaGuardanapoDoPonto.PRECO_guardanapo
	botao_porta_guardanapo_do_ponto.pressed.connect(func() -> void:
		PortaGuardanapoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_guardanapo_do_ponto)
	var botao_cooler_da_cerveja_do_bar := Button.new()
	botao_cooler_da_cerveja_do_bar.text = "Cooler de cerveja do bar (R$ %d) — cada visita rende +R$11 o cooler branco atrás do balcão do bar guardava a gelada de trás e a visita que pedia a de trás sabia que era a mais gelada do dia e cada visita rendia prata" % CoolerDaCervejaDoBar.PRECO_cooler
	botao_cooler_da_cerveja_do_bar.disabled = CoolerDaCervejaDoBar.comprada or Grana.grana < CoolerDaCervejaDoBar.PRECO_cooler
	botao_cooler_da_cerveja_do_bar.pressed.connect(func() -> void:
		CoolerDaCervejaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cooler_da_cerveja_do_bar)
	var botao_banco_de_praca_da_esquina := Button.new()
	botao_banco_de_praca_da_esquina.text = "Banco de praça da esquina (R$ %d) — cada visita rende +R$11 o banco de praça na esquina era o parlamento da vila e a visita que sentava no banco resolvia o mundo antes do sol se pôr e cada visita rendia prata" % BancoDePraçaDaEsquina.PRECO_bancopraca
	botao_banco_de_praca_da_esquina.disabled = BancoDePraçaDaEsquina.comprada or Grana.grana < BancoDePraçaDaEsquina.PRECO_bancopraca
	botao_banco_de_praca_da_esquina.pressed.connect(func() -> void:
		BancoDePraçaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_banco_de_praca_da_esquina)
	var botao_jambeiro_da_adega := Button.new()
	botao_jambeiro_da_adega.text = "Jambeiro da adega (R$ %d) — cada visita rende +R$11 o jambeiro na porta da adega dava a fruta vermelha doce e a visita que colhia o jambo comia na hora e levava um saquinho pra estrada e cada visita rendia prata" % JambeiroDaAdega.PRECO_jambeiro
	botao_jambeiro_da_adega.disabled = JambeiroDaAdega.comprada or Grana.grana < JambeiroDaAdega.PRECO_jambeiro
	botao_jambeiro_da_adega.pressed.connect(func() -> void:
		JambeiroDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_jambeiro_da_adega)
	var botao_poleiro_do_quintal := Button.new()
	botao_poleiro_do_quintal.text = "Poleiro do quintal (R$ %d) — cada visita rende +R$11 o poleiro no canto do galinheiro do quintal era a cama das galinhas e a visita que via as galinhas subindo na fila do poleiro ficava olhando esquecendo da hora e cada visita rendia prata" % PoleiroDoQuintal.PRECO_poleiro
	botao_poleiro_do_quintal.disabled = PoleiroDoQuintal.comprada or Grana.grana < PoleiroDoQuintal.PRECO_poleiro
	botao_poleiro_do_quintal.pressed.connect(func() -> void:
		PoleiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_poleiro_do_quintal)
	var botao_vitrine_de_bolo_do_ponto := Button.new()
	botao_vitrine_de_bolo_do_ponto.text = "Vitrine de bolo do ponto (R$ %d) — cada visita rende +R$11 a vitrine de bolo na entrada do ponto mostrava a fatia do dia e a visita que olhava a vitrine já apontava com o dedo antes de pedir e cada visita rendia prata" % VitrineDeBoloDoPonto.PRECO_vitrinebolo
	botao_vitrine_de_bolo_do_ponto.disabled = VitrineDeBoloDoPonto.comprada or Grana.grana < VitrineDeBoloDoPonto.PRECO_vitrinebolo
	botao_vitrine_de_bolo_do_ponto.pressed.connect(func() -> void:
		VitrineDeBoloDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_vitrine_de_bolo_do_ponto)
	var botao_mesa_de_sinuca_do_bar := Button.new()
	botao_mesa_de_sinuca_do_bar.text = "Mesa de sinuca do bar (R$ %d) — cada visita rende +R$11 a mesa de sinuca no salão do bar sediava o campeonato da vila e a visita que encaçapava a oito pagava a rodada inteira da mesa e cada visita rendia prata" % MesaDeSinucaDoBar.PRECO_sinuca
	botao_mesa_de_sinuca_do_bar.disabled = MesaDeSinucaDoBar.comprada or Grana.grana < MesaDeSinucaDoBar.PRECO_sinuca
	botao_mesa_de_sinuca_do_bar.pressed.connect(func() -> void:
		MesaDeSinucaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_mesa_de_sinuca_do_bar)
	var botao_flor_da_calcada_da_esquina := Button.new()
	botao_flor_da_calcada_da_esquina.text = "Flor da calçada da esquina (R$ %d) — cada visita rende +R$11 a flor que nasceu na fresta da calçada da esquina virou patrimônio da vila e a visita que passava regava a flor com a sobra do cantil e cada visita rendia prata" % FlorDaCalçadaDaEsquina.PRECO_florcalada
	botao_flor_da_calcada_da_esquina.disabled = FlorDaCalçadaDaEsquina.comprada or Grana.grana < FlorDaCalçadaDaEsquina.PRECO_florcalada
	botao_flor_da_calcada_da_esquina.pressed.connect(func() -> void:
		FlorDaCalçadaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_flor_da_calcada_da_esquina)
	var botao_doce_de_leite_da_adega := Button.new()
	botao_doce_de_leite_da_adega.text = "Doce de leite da adega (R$ %d) — cada visita rende +R$11 o doce de leite na tigela da adega era feito no fogão a lenha e a visita que provava o doce fechava o olho e pedia a receita de novo e cada visita rendia prata" % DoceDeLeiteDaAdega.PRECO_doceleite
	botao_doce_de_leite_da_adega.disabled = DoceDeLeiteDaAdega.comprada or Grana.grana < DoceDeLeiteDaAdega.PRECO_doceleite
	botao_doce_de_leite_da_adega.pressed.connect(func() -> void:
		DoceDeLeiteDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_doce_de_leite_da_adega)
	var botao_canteiro_de_flor_do_quintal := Button.new()
	botao_canteiro_de_flor_do_quintal.text = "Canteiro de flor do quintal (R$ %d) — cada visita rende +R$11 o canteiro de flor na beira do quintal florava o ano todo e a visita que sentava no canteiro levava uma flor espetada no cabelo pra casa e cada visita rendia prata" % CanteiroDeFlorDoQuintal.PRECO_canteiroflor
	botao_canteiro_de_flor_do_quintal.disabled = CanteiroDeFlorDoQuintal.comprada or Grana.grana < CanteiroDeFlorDoQuintal.PRECO_canteiroflor
	botao_canteiro_de_flor_do_quintal.pressed.connect(func() -> void:
		CanteiroDeFlorDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_canteiro_de_flor_do_quintal)
	var botao_livrinho_de_receita_do_ponto := Button.new()
	botao_livrinho_de_receita_do_ponto.text = "Livrinho de receita do ponto (R$ %d) — cada visita rende +R$11 o livrinho de receita encardido no balcão do ponto guardava o segredo do bolo e a visita que folheava o livrinho saía com uma receita anotada no guardanapo e cada visita rendia prata" % LivrinhoDeReceitaDoPonto.PRECO_livrereceita
	botao_livrinho_de_receita_do_ponto.disabled = LivrinhoDeReceitaDoPonto.comprada or Grana.grana < LivrinhoDeReceitaDoPonto.PRECO_livrereceita
	botao_livrinho_de_receita_do_ponto.pressed.connect(func() -> void:
		LivrinhoDeReceitaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_livrinho_de_receita_do_ponto)
	var botao_radio_do_balcao_do_bar := Button.new()
	botao_radio_do_balcao_do_bar.text = "Rádio do balcão do bar (R$ %d) — cada visita rende +R$11 o rádio de pilha no balcão do bar tocava a moda de viola e a visita que ouvia o sanfona puxava o dedo no ritmo da garrafa e cada visita rendia prata" % RádioDoBalcãoDoBar.PRECO_radio
	botao_radio_do_balcao_do_bar.disabled = RádioDoBalcãoDoBar.comprada or Grana.grana < RádioDoBalcãoDoBar.PRECO_radio
	botao_radio_do_balcao_do_bar.pressed.connect(func() -> void:
		RádioDoBalcãoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_radio_do_balcao_do_bar)
	var botao_candeeiro_da_esquina := Button.new()
	botao_candeeiro_da_esquina.text = "Candeeiro da esquina (R$ %d) — cada visita rende +R$11 o candeeiro de querosene na esquina da vila era o poste do povo e a visita que passava de noite acendia o candeeiro e ficava mais um papo e cada visita rendia prata" % CandeeiroDaEsquina.PRECO_candeeiro
	botao_candeeiro_da_esquina.disabled = CandeeiroDaEsquina.comprada or Grana.grana < CandeeiroDaEsquina.PRECO_candeeiro
	botao_candeeiro_da_esquina.pressed.connect(func() -> void:
		CandeeiroDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_candeeiro_da_esquina)
	var botao_tambor_de_cachaca_da_adega := Button.new()
	botao_tambor_de_cachaca_da_adega.text = "Tambor de cachaça da adega (R$ %d) — cada visita rende +R$11 o tambor de cachaça no canto da adega guardava a branquinha da feira e a visita que provava a cachaça do tambor pedia o quentão da casa junto e cada visita rendia prata" % TamborDeCachaçaDaAdega.PRECO_tamborcacha
	botao_tambor_de_cachaca_da_adega.disabled = TamborDeCachaçaDaAdega.comprada or Grana.grana < TamborDeCachaçaDaAdega.PRECO_tamborcacha
	botao_tambor_de_cachaca_da_adega.pressed.connect(func() -> void:
		TamborDeCachaçaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_tambor_de_cachaca_da_adega)
	var botao_horta_do_quintal := Button.new()
	botao_horta_do_quintal.text = "Horta do quintal (R$ %d) — cada visita rende +R$11 a horta no canteiro do quintal dava o tempero da semana e a visita que almoçava comia o cheiro-verde colhido na hora com a faca da cozinha e cada visita rendia prata" % HortaDoQuintal.PRECO_horta
	botao_horta_do_quintal.disabled = HortaDoQuintal.comprada or Grana.grana < HortaDoQuintal.PRECO_horta
	botao_horta_do_quintal.pressed.connect(func() -> void:
		HortaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_horta_do_quintal)
	var botao_prateleira_de_pote_do_ponto := Button.new()
	botao_prateleira_de_pote_do_ponto.text = "Prateleira de pote do ponto (R$ %d) — cada visita rende +R$11 a prateleira de pote de vidro na parede do ponto mostrava o doce da semana e a visita que apontava o pote levava o doce enrolado em papel manteiga e cada visita rendia prata" % PrateleiraDePoteDoPonto.PRECO_pratelepote
	botao_prateleira_de_pote_do_ponto.disabled = PrateleiraDePoteDoPonto.comprada or Grana.grana < PrateleiraDePoteDoPonto.PRECO_pratelepote
	botao_prateleira_de_pote_do_ponto.pressed.connect(func() -> void:
		PrateleiraDePoteDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_prateleira_de_pote_do_ponto)
	var botao_toalha_da_mesa_do_bar := Button.new()
	botao_toalha_da_mesa_do_bar.text = "Toalha da mesa do bar (R$ %d) — cada visita rende +R$11 a toalha xadrez da mesa do bar era lavada todo sábado e a visita que sentava na mesa enxuta pedia a gelada e a conversa ia até o meio-dia e cada visita rendia prata" % ToalhaDaMesaDoBar.PRECO_toalhamesa
	botao_toalha_da_mesa_do_bar.disabled = ToalhaDaMesaDoBar.comprada or Grana.grana < ToalhaDaMesaDoBar.PRECO_toalhamesa
	botao_toalha_da_mesa_do_bar.pressed.connect(func() -> void:
		ToalhaDaMesaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_toalha_da_mesa_do_bar)
	var botao_quiosque_da_esquina := Button.new()
	botao_quiosque_da_esquina.text = "Quiosque da esquina (R$ %d) — cada visita rende +R$11 o quiosque de palha na esquina vendia o coco da tarde e a visita que parava no quiosque tomava a água de coco com o canudo do trapiche e cada visita rendia prata" % QuiosqueDaEsquina.PRECO_quiosque
	botao_quiosque_da_esquina.disabled = QuiosqueDaEsquina.comprada or Grana.grana < QuiosqueDaEsquina.PRECO_quiosque
	botao_quiosque_da_esquina.pressed.connect(func() -> void:
		QuiosqueDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_quiosque_da_esquina)
	var botao_cuscuzeiro_da_adega := Button.new()
	botao_cuscuzeiro_da_adega.text = "Cuscuzeiro da adega (R$ %d) — cada visita rende +R$11 o cuscuzeiro de alumínio na adega apitava às seis da manhã e a visita que ouvia o apito entrava na hora exata do cuscuz quente e cada visita rendia prata" % CuscuzeiroDaAdega.PRECO_cuscuzeiro
	botao_cuscuzeiro_da_adega.disabled = CuscuzeiroDaAdega.comprada or Grana.grana < CuscuzeiroDaAdega.PRECO_cuscuzeiro
	botao_cuscuzeiro_da_adega.pressed.connect(func() -> void:
		CuscuzeiroDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_cuscuzeiro_da_adega)
	var botao_chuchueira_do_quintal := Button.new()
	botao_chuchueira_do_quintal.text = "Chuchueira do quintal (R$ %d) — cada visita rende +R$11 a chuchueira no varal do quintal dava o chuchu da semana e a visita que olhava a trepadeira cheia de chuchu pedia a sopa da dona da casa e cada visita rendia prata" % ChuchueiraDoQuintal.PRECO_chuchueira
	botao_chuchueira_do_quintal.disabled = ChuchueiraDoQuintal.comprada or Grana.grana < ChuchueiraDoQuintal.PRECO_chuchueira
	botao_chuchueira_do_quintal.pressed.connect(func() -> void:
		ChuchueiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_chuchueira_do_quintal)
	var botao_caixa_de_biscoito_do_ponto := Button.new()
	botao_caixa_de_biscoito_do_ponto.text = "Caixa de biscoito do ponto (R$ %d) — cada visita rende +R$11 a caixa de biscoito amassada no balcão do ponto guardava o sequilho da tarde e a visita que abria a caixa comia dois biscoitos e pedia o café sem açúcar e cada visita rendia prata" % CaixaDeBiscoitoDoPonto.PRECO_caixabiscoito
	botao_caixa_de_biscoito_do_ponto.disabled = CaixaDeBiscoitoDoPonto.comprada or Grana.grana < CaixaDeBiscoitoDoPonto.PRECO_caixabiscoito
	botao_caixa_de_biscoito_do_ponto.pressed.connect(func() -> void:
		CaixaDeBiscoitoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_de_biscoito_do_ponto)
	var botao_cinzeiro_da_mesa_do_bar := Button.new()
	botao_cinzeiro_da_mesa_do_bar.text = "Cinzeiro da mesa do bar (R$ %d) — cada visita rende +R$11 o cinzeiro de vidro da mesa do bar marcava a rodada dos antigos e a visita que sentava no acento de sempre batia a brisa no cinzeiro antes de falar e cada visita rendia prata" % CinzeiroDaMesaDoBar.PRECO_cinzeiro
	botao_cinzeiro_da_mesa_do_bar.disabled = CinzeiroDaMesaDoBar.comprada or Grana.grana < CinzeiroDaMesaDoBar.PRECO_cinzeiro
	botao_cinzeiro_da_mesa_do_bar.pressed.connect(func() -> void:
		CinzeiroDaMesaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cinzeiro_da_mesa_do_bar)
	var botao_poste_de_madeira_da_esquina := Button.new()
	botao_poste_de_madeira_da_esquina.text = "Poste de madeira da esquina (R$ %d) — cada visita rende +R$11 o poste de madeira na esquina segurava a lâmpada da rua e a visita que voltava da feira encostava o saco no poste e ficava prosando até escurecer e cada visita rendia prata" % PosteDeMadeiraDaEsquina.PRECO_postemadeira
	botao_poste_de_madeira_da_esquina.disabled = PosteDeMadeiraDaEsquina.comprada or Grana.grana < PosteDeMadeiraDaEsquina.PRECO_postemadeira
	botao_poste_de_madeira_da_esquina.pressed.connect(func() -> void:
		PosteDeMadeiraDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_poste_de_madeira_da_esquina)
	var botao_gamela_da_adega := Button.new()
	botao_gamela_da_adega.text = "Gamela da adega (R$ %d) — cada visita rende +R$11 a gamela de madeira na entrada da adega recebia a farinha do dia e a visita que metia a mão na gamela provava a farofa doce e pedia o tira-gosto e cada visita rendia prata" % GamelaDaAdega.PRECO_gamela
	botao_gamela_da_adega.disabled = GamelaDaAdega.comprada or Grana.grana < GamelaDaAdega.PRECO_gamela
	botao_gamela_da_adega.pressed.connect(func() -> void:
		GamelaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_gamela_da_adega)
	var botao_fogueira_do_quintal := Button.new()
	botao_fogueira_do_quintal.text = "Fogueira do quintal (R$ %d) — cada visita rende +R$11 a fogueira de sábado no quintal juntava a molecada e a visita que esquentava a mão na fogueira ouvia a história do cabra da onça outra vez e cada visita rendia prata" % FogueiraDoQuintal.PRECO_fogueira
	botao_fogueira_do_quintal.disabled = FogueiraDoQuintal.comprada or Grana.grana < FogueiraDoQuintal.PRECO_fogueira
	botao_fogueira_do_quintal.pressed.connect(func() -> void:
		FogueiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_fogueira_do_quintal)
	var botao_moedor_de_cafe_do_ponto := Button.new()
	botao_moedor_de_cafe_do_ponto.text = "Moedor de café do ponto (R$ %d) — cada visita rende +R$11 o moedor de café manivela na parede do ponto moía o grão da semana e a visita que girava a manivela saía com o pó quente e o cheiro preso na roupa e cada visita rendia prata" % MoedorDeCaféDoPonto.PRECO_moedorcafe
	botao_moedor_de_cafe_do_ponto.disabled = MoedorDeCaféDoPonto.comprada or Grana.grana < MoedorDeCaféDoPonto.PRECO_moedorcafe
	botao_moedor_de_cafe_do_ponto.pressed.connect(func() -> void:
		MoedorDeCaféDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_moedor_de_cafe_do_ponto)
	var botao_cofre_do_bar := Button.new()
	botao_cofre_do_bar.text = "Cofre do bar (R$ %d) — cada visita rende +R$11 o cofre de lata embaixo do balcão do bar guardava o troco da semana e a visita que ouvia o cofre rangendo sabia que a conta do freguês tava paga e cada visita rendia prata" % CofreDoBar.PRECO_cofre
	botao_cofre_do_bar.disabled = CofreDoBar.comprada or Grana.grana < CofreDoBar.PRECO_cofre
	botao_cofre_do_bar.pressed.connect(func() -> void:
		CofreDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cofre_do_bar)
	var botao_banca_da_feira_da_esquina := Button.new()
	botao_banca_da_feira_da_esquina.text = "Banca da feira da esquina (R$ %d) — cada visita rende +R$11 a banca da feira na esquina montava todo domingo e a visita que comprava o abacaxi da banca já levava o papo do feirante de brinde e cada visita rendia prata" % BancaDaFeiraDaEsquina.PRECO_bancafeira
	botao_banca_da_feira_da_esquina.disabled = BancaDaFeiraDaEsquina.comprada or Grana.grana < BancaDaFeiraDaEsquina.PRECO_bancafeira
	botao_banca_da_feira_da_esquina.pressed.connect(func() -> void:
		BancaDaFeiraDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_banca_da_feira_da_esquina)
	var botao_forno_de_pao_da_adega := Button.new()
	botao_forno_de_pao_da_adega.text = "Forno de pão da adega (R$ %d) — cada visita rende +R$11 o forno de barro da adega assava o pão da manhã e a visita que chegava com o forno aberto recebia a ponta do pão quente de presente e cada visita rendia prata" % FornoDePãoDaAdega.PRECO_fornopao
	botao_forno_de_pao_da_adega.disabled = FornoDePãoDaAdega.comprada or Grana.grana < FornoDePãoDaAdega.PRECO_fornopao
	botao_forno_de_pao_da_adega.pressed.connect(func() -> void:
		FornoDePãoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_forno_de_pao_da_adega)
	var botao_capoeira_do_quintal := Button.new()
	botao_capoeira_do_quintal.text = "Capoeira do quintal (R$ %d) — cada visita rende +R$11 a capoeira de ripa no quintal protegia a plantinha nova e a visita que curiava a capoeira ouvia o dono explicar o jeito certo de plantar e cada visita rendia prata" % CapoeiraDoQuintal.PRECO_capoeira
	botao_capoeira_do_quintal.disabled = CapoeiraDoQuintal.comprada or Grana.grana < CapoeiraDoQuintal.PRECO_capoeira
	botao_capoeira_do_quintal.pressed.connect(func() -> void:
		CapoeiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_capoeira_do_quintal)
	var botao_filtro_de_agua_do_ponto := Button.new()
	botao_filtro_de_agua_do_ponto.text = "Filtro de água do ponto (R$ %d) — cada visita rende +R$11 o filtro de barro na quina do balcão do ponto deixava a água gelada da vila e a visita que bebia a água do filtro pedia outra dose de bolo junto e cada visita rendia prata" % FiltroDeÁguaDoPonto.PRECO_filtroagua
	botao_filtro_de_agua_do_ponto.disabled = FiltroDeÁguaDoPonto.comprada or Grana.grana < FiltroDeÁguaDoPonto.PRECO_filtroagua
	botao_filtro_de_agua_do_ponto.pressed.connect(func() -> void:
		FiltroDeÁguaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_filtro_de_agua_do_ponto)
	var botao_porta_guarda_chuva_do_bar := Button.new()
	botao_porta_guarda_chuva_do_bar.text = "Porta-guarda-chuva do bar (R$ %d) — cada visita rende +R$11 o porta-guarda-chuva de lata na porta do bar juntava os guarda-chuva da chuva e a visita que esquecia o guarda-chuva voltava na outra tarde buscar e tomava outra gelada e cada visita rendia prata" % PortaGuardaChuvaDoBar.PRECO_portagchuva
	botao_porta_guarda_chuva_do_bar.disabled = PortaGuardaChuvaDoBar.comprada or Grana.grana < PortaGuardaChuvaDoBar.PRECO_portagchuva
	botao_porta_guarda_chuva_do_bar.pressed.connect(func() -> void:
		PortaGuardaChuvaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_guarda_chuva_do_bar)
	var botao_banquinho_da_calcada_da_esquina := Button.new()
	botao_banquinho_da_calcada_da_esquina.text = "Banquinho da calçada da esquina (R$ %d) — cada visita rende +R$11 o banquinho de couro na calçada da esquina era o assento do mascate e a visita que sentava no banquinho comprava o cabelo do alicate e a notícia do dia e cada visita rendia prata" % BanquinhoDaCalçadaDaEsquina.PRECO_banquinho
	botao_banquinho_da_calcada_da_esquina.disabled = BanquinhoDaCalçadaDaEsquina.comprada or Grana.grana < BanquinhoDaCalçadaDaEsquina.PRECO_banquinho
	botao_banquinho_da_calcada_da_esquina.pressed.connect(func() -> void:
		BanquinhoDaCalçadaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_banquinho_da_calcada_da_esquina)
	var botao_gamela_de_pedra_da_adega := Button.new()
	botao_gamela_de_pedra_da_adega.text = "Gamela de pedra da adega (R$ %d) — cada visita rende +R$11 a gamela de pedra no fundo da adega mantinha a água fria do poço e a visita que mergulhava a garrafa na gamela servia a gelada do próprio poço e cada visita rendia prata" % GamelaDePedraDaAdega.PRECO_gamelapedra
	botao_gamela_de_pedra_da_adega.disabled = GamelaDePedraDaAdega.comprada or Grana.grana < GamelaDePedraDaAdega.PRECO_gamelapedra
	botao_gamela_de_pedra_da_adega.pressed.connect(func() -> void:
		GamelaDePedraDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_gamela_de_pedra_da_adega)
	var botao_terreiro_do_quintal := Button.new()
	botao_terreiro_do_quintal.text = "Terreiro do quintal (R$ %d) — cada visita rende +R$11 o terreiro batido no quintal secava o arroz da roça e a visita que andava no terreiro pisava o chão liso e lembrava da colheita do avô e cada visita rendia prata" % TerreiroDoQuintal.PRECO_terreiro
	botao_terreiro_do_quintal.disabled = TerreiroDoQuintal.comprada or Grana.grana < TerreiroDoQuintal.PRECO_terreiro
	botao_terreiro_do_quintal.pressed.connect(func() -> void:
		TerreiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_terreiro_do_quintal)
	var botao_caixa_de_feijao_do_ponto := Button.new()
	botao_caixa_de_feijao_do_ponto.text = "Caixa de feijão do ponto (R$ %d) — cada visita rende +R$11 a caixa de feijão no fundo do ponto media a feijão do dia da feira e a visita que comprava o quilo da caixa levava o feijão em saquinho de papel amarrado com cipó e cada visita rendia prata" % CaixaDeFeijãoDoPonto.PRECO_caixafeijao
	botao_caixa_de_feijao_do_ponto.disabled = CaixaDeFeijãoDoPonto.comprada or Grana.grana < CaixaDeFeijãoDoPonto.PRECO_caixafeijao
	botao_caixa_de_feijao_do_ponto.pressed.connect(func() -> void:
		CaixaDeFeijãoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_de_feijao_do_ponto)
	var botao_cabideiro_do_bar := Button.new()
	botao_cabideiro_do_bar.text = "Cabideiro do bar (R$ %d) — cada visita rende +R$11 o cabideiro de madeira atrás da porta do bar guardava o chapéu do freguês e a visita que pendurava o chapéu no cabideiro já sabia que ia demorar na conversa e cada visita rendia prata" % CabideiroDoBar.PRECO_cabideiro
	botao_cabideiro_do_bar.disabled = CabideiroDoBar.comprada or Grana.grana < CabideiroDoBar.PRECO_cabideiro
	botao_cabideiro_do_bar.pressed.connect(func() -> void:
		CabideiroDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cabideiro_do_bar)
	var botao_canteiro_de_cacto_da_esquina := Button.new()
	botao_canteiro_de_cacto_da_esquina.text = "Canteiro de cacto da esquina (R$ %d) — cada visita rende +R$11 o canteiro de cacto na esquina sobrevivia à seca e a visita que olhava o canto florido do cacto dizia que até espinho dá flor na vila e cada visita rendia prata" % CanteiroDeCactoDaEsquina.PRECO_canteirocacto
	botao_canteiro_de_cacto_da_esquina.disabled = CanteiroDeCactoDaEsquina.comprada or Grana.grana < CanteiroDeCactoDaEsquina.PRECO_canteirocacto
	botao_canteiro_de_cacto_da_esquina.pressed.connect(func() -> void:
		CanteiroDeCactoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_canteiro_de_cacto_da_esquina)
	var botao_tapete_de_retalho_da_adega := Button.new()
	botao_tapete_de_retalho_da_adega.text = "Tapete de retalho da adega (R$ %d) — cada visita rende +R$11 o tapete de retalho costurado pela dona da adega coloria o chão de barro e a visita que entrava no tapete de retalho já ouvia a história de cada pano e cada visita rendia prata" % TapeteDeRetalhoDaAdega.PRECO_tapeteretalho
	botao_tapete_de_retalho_da_adega.disabled = TapeteDeRetalhoDaAdega.comprada or Grana.grana < TapeteDeRetalhoDaAdega.PRECO_tapeteretalho
	botao_tapete_de_retalho_da_adega.pressed.connect(func() -> void:
		TapeteDeRetalhoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_tapete_de_retalho_da_adega)
	var botao_pomar_do_quintal := Button.new()
	botao_pomar_do_quintal.text = "Pomar do quintal (R$ %d) — cada visita rende +R$11 o pomar no fundo do quintal dava manga, jambo e caju e a visita que passeava no pomar saía com o camisa cheiro de fruta e sacola cheia e cada visita rendia prata" % PomarDoQuintal.PRECO_pomar
	botao_pomar_do_quintal.disabled = PomarDoQuintal.comprada or Grana.grana < PomarDoQuintal.PRECO_pomar
	botao_pomar_do_quintal.pressed.connect(func() -> void:
		PomarDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pomar_do_quintal)
	var botao_campainha_do_ponto := Button.new()
	botao_campainha_do_ponto.text = "Campainha do ponto (R$ %d) — cada visita rende +R$11 a campainha de sino na porta do ponto avisava a chegada e a visita que puxava a campainha entrava com o sino tocando e o dono já preparava o café e cada visita rendia prata" % CampainhaDoPonto.PRECO_campainha
	botao_campainha_do_ponto.disabled = CampainhaDoPonto.comprada or Grana.grana < CampainhaDoPonto.PRECO_campainha
	botao_campainha_do_ponto.pressed.connect(func() -> void:
		CampainhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_campainha_do_ponto)
	var botao_cave_do_bar := Button.new()
	botao_cave_do_bar.text = "Cave do bar (R$ %d) — cada visita rende +R$11 a cave embaixo do bar guardava a garrafa rara da casa e a visita que descia a escada da cave voltava com a história da garrafa que ninguém abriu e cada visita rendia prata" % CaveDoBar.PRECO_cave
	botao_cave_do_bar.disabled = CaveDoBar.comprada or Grana.grana < CaveDoBar.PRECO_cave
	botao_cave_do_bar.pressed.connect(func() -> void:
		CaveDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cave_do_bar)
	var botao_canteiro_de_erva_da_esquina := Button.new()
	botao_canteiro_de_erva_da_esquina.text = "Canteiro de erva da esquina (R$ %d) — cada visita rende +R$11 o canteiro de erva-doce na esquina perfumava o vento e a visita que passava apanhava um galhinho de erva e mascava o cheiro até casa e cada visita rendia prata" % CanteiroDeErvaDaEsquina.PRECO_canteiroerva
	botao_canteiro_de_erva_da_esquina.disabled = CanteiroDeErvaDaEsquina.comprada or Grana.grana < CanteiroDeErvaDaEsquina.PRECO_canteiroerva
	botao_canteiro_de_erva_da_esquina.pressed.connect(func() -> void:
		CanteiroDeErvaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_canteiro_de_erva_da_esquina)
	var botao_balaio_da_adega := Button.new()
	botao_balaio_da_adega.text = "Balaio da adega (R$ %d) — cada visita rende +R$11 o balaio de cipó na entrada da adega recolhia as compras da feira e a visita que chegava com o balaio cheio ficava conversando sobre o preço do tudo e cada visita rendia prata" % BalaioDaAdega.PRECO_balaio
	botao_balaio_da_adega.disabled = BalaioDaAdega.comprada or Grana.grana < BalaioDaAdega.PRECO_balaio
	botao_balaio_da_adega.pressed.connect(func() -> void:
		BalaioDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_balaio_da_adega)
	var botao_chiqueirinho_do_quintal := Button.new()
	botao_chiqueirinho_do_quintal.text = "Chiqueirinho do quintal (R$ %d) — cada visita rende +R$11 o chiqueirinho no canto do quintal era a casa do porquinho da criação e a visita que dava o resto do prato no chiqueirinho ouvia o porco esfregando no cercado e cada visita rendia prata" % ChiqueirinhoDoQuintal.PRECO_chiqueirinho
	botao_chiqueirinho_do_quintal.disabled = ChiqueirinhoDoQuintal.comprada or Grana.grana < ChiqueirinhoDoQuintal.PRECO_chiqueirinho
	botao_chiqueirinho_do_quintal.pressed.connect(func() -> void:
		ChiqueirinhoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_chiqueirinho_do_quintal)
	var botao_balcao_de_madeira_do_ponto := Button.new()
	botao_balcao_de_madeira_do_ponto.text = "Balcão de madeira do ponto (R$ %d) — cada visita rende +R$11 o balcão de madeira lisa do ponto levava décadas de cotovelo e a visita que apoiava o cotovelo no balcão sentia a madeira gasta de tanto freguês e cada visita rendia prata" % BalcãoDeMadeiraDoPonto.PRECO_balcaomadeira
	botao_balcao_de_madeira_do_ponto.disabled = BalcãoDeMadeiraDoPonto.comprada or Grana.grana < BalcãoDeMadeiraDoPonto.PRECO_balcaomadeira
	botao_balcao_de_madeira_do_ponto.pressed.connect(func() -> void:
		BalcãoDeMadeiraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_balcao_de_madeira_do_ponto)
	var botao_bandeja_do_bar := Button.new()
	botao_bandeja_do_bar.text = "Bandeja do bar (R$ %d) — cada visita rende +R$11 a bandeja de flanela no braço do garçom do bar equilibrava a rodada inteira e a visita que via a bandeja chegar já arrumava o espaço na mesa e cada visita rendia prata" % BandejaDoBar.PRECO_bandeja
	botao_bandeja_do_bar.disabled = BandejaDoBar.comprada or Grana.grana < BandejaDoBar.PRECO_bandeja
	botao_bandeja_do_bar.pressed.connect(func() -> void:
		BandejaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_bandeja_do_bar)
	var botao_poste_da_rua_da_esquina := Button.new()
	botao_poste_da_rua_da_esquina.text = "Poste da rua da esquina (R$ %d) — cada visita rende +R$11 o poste da rua na esquina acendia a lâmpada de vapor e a visita que ficava debaixo do poste virava figura da noite da vila e cada visita rendia prata" % PosteDaRuaDaEsquina.PRECO_posterua
	botao_poste_da_rua_da_esquina.disabled = PosteDaRuaDaEsquina.comprada or Grana.grana < PosteDaRuaDaEsquina.PRECO_posterua
	botao_poste_da_rua_da_esquina.pressed.connect(func() -> void:
		PosteDaRuaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_poste_da_rua_da_esquina)
	var botao_algibeira_da_adega := Button.new()
	botao_algibeira_da_adega.text = "Algibeira da adega (R$ %d) — cada visita rende +R$11 a algibeira pregada na parede da adega guardava o troco do freguês fiel e a visita que espiava a algibeira via as moedas da semana amontoadas e cada visita rendia prata" % AlgibeiraDaAdega.PRECO_algibeira
	botao_algibeira_da_adega.disabled = AlgibeiraDaAdega.comprada or Grana.grana < AlgibeiraDaAdega.PRECO_algibeira
	botao_algibeira_da_adega.pressed.connect(func() -> void:
		AlgibeiraDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_algibeira_da_adega)
	var botao_curral_do_quintal := Button.new()
	botao_curral_do_quintal.text = "Curral do quintal (R$ %d) — cada visita rende +R$11 o curral de estaca no fundo do quintal guardava a cabrita da casa e a visita que dava folha pro curral ouvia a cabrita berrando de contentamento e cada visita rendia prata" % CurralDoQuintal.PRECO_curral
	botao_curral_do_quintal.disabled = CurralDoQuintal.comprada or Grana.grana < CurralDoQuintal.PRECO_curral
	botao_curral_do_quintal.pressed.connect(func() -> void:
		CurralDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_curral_do_quintal)
	var botao_caderneta_do_fregues_do_ponto := Button.new()
	botao_caderneta_do_fregues_do_ponto.text = "Caderneta do freguês do ponto (R$ %d) — cada visita rende +R$11 a caderneta de capa dura do ponto anotava o fiado do mês e a visita que pedia pra anotar na caderneta já voltava no fim do mês pagar com juro de café e cada visita rendia prata" % CadernetaDoFreguêsDoPonto.PRECO_caderneta
	botao_caderneta_do_fregues_do_ponto.disabled = CadernetaDoFreguêsDoPonto.comprada or Grana.grana < CadernetaDoFreguêsDoPonto.PRECO_caderneta
	botao_caderneta_do_fregues_do_ponto.pressed.connect(func() -> void:
		CadernetaDoFreguêsDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_caderneta_do_fregues_do_ponto)
	var botao_tachao_do_bar := Button.new()
	botao_tachao_do_bar.text = "Tacho do bar (R$ %d) — cada visita rende +R$11 o tacho de cobre no fogão do bar fritava o torresmo da rodada e a visita que ouvia o torresmo chiando no tacho pedia a gelada logo pra acompanhar e cada visita rendia prata" % TachoDoBar.PRECO_tacho
	botao_tachao_do_bar.disabled = TachoDoBar.comprada or Grana.grana < TachoDoBar.PRECO_tacho
	botao_tachao_do_bar.pressed.connect(func() -> void:
		TachoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_tachao_do_bar)
	var botao_canteiro_de_hortela_da_esquina := Button.new()
	botao_canteiro_de_hortela_da_esquina.text = "Canteiro de hortelã da esquina (R$ %d) — cada visita rende +R$11 o canteiro de hortelã na esquina espalhava o cheiro pela calçada e a visita que apanhava o raminho de hortelã levava o tempero do chá da noite e cada visita rendia prata" % CanteiroDeHortelãDaEsquina.PRECO_canteirohortela
	botao_canteiro_de_hortela_da_esquina.disabled = CanteiroDeHortelãDaEsquina.comprada or Grana.grana < CanteiroDeHortelãDaEsquina.PRECO_canteirohortela
	botao_canteiro_de_hortela_da_esquina.pressed.connect(func() -> void:
		CanteiroDeHortelãDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_canteiro_de_hortela_da_esquina)
	var botao_gamela_de_barro_da_adega := Button.new()
	botao_gamela_de_barro_da_adega.text = "Gamela de barro da adega (R$ %d) — cada visita rende +R$11 a gamela de barro na mesa da adega servia a pirão do dia e a visita que raspava a gamela com a colher de pau jurava que barro dá gosto na comida e cada visita rendia prata" % GamelaDeBarroDaAdega.PRECO_gamelabarro
	botao_gamela_de_barro_da_adega.disabled = GamelaDeBarroDaAdega.comprada or Grana.grana < GamelaDeBarroDaAdega.PRECO_gamelabarro
	botao_gamela_de_barro_da_adega.pressed.connect(func() -> void:
		GamelaDeBarroDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_gamela_de_barro_da_adega)
	var botao_pe_de_laranja_do_quintal := Button.new()
	botao_pe_de_laranja_do_quintal.text = "Pé de laranja do quintal (R$ %d) — cada visita rende +R$11 o pé de laranja no meio do quintal dava a laranja do suco da manhã e a visita que colhia a laranja no pé levava o saco cheio pra casa da mãe e cada visita rendia prata" % PéDeLaranjaDoQuintal.PRECO_pedelaranja
	botao_pe_de_laranja_do_quintal.disabled = PéDeLaranjaDoQuintal.comprada or Grana.grana < PéDeLaranjaDoQuintal.PRECO_pedelaranja
	botao_pe_de_laranja_do_quintal.pressed.connect(func() -> void:
		PéDeLaranjaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pe_de_laranja_do_quintal)
	var botao_garrafeira_do_ponto := Button.new()
	botao_garrafeira_do_ponto.text = "Garrafeira do ponto (R$ %d) — cada visita rende +R$11 a garrafeira atrás do balcão do ponto guardava o litro do freguês de sempre e a visita que enchia o litro na garrafeira pagava o refresco do mês e cada visita rendia prata" % GarrafeiraDoPonto.PRECO_garrafeira
	botao_garrafeira_do_ponto.disabled = GarrafeiraDoPonto.comprada or Grana.grana < GarrafeiraDoPonto.PRECO_garrafeira
	botao_garrafeira_do_ponto.pressed.connect(func() -> void:
		GarrafeiraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_garrafeira_do_ponto)
	var botao_tabua_de_frios_do_bar := Button.new()
	botao_tabua_de_frios_do_bar.text = "Tábua de frios do bar (R$ %d) — cada visita rende +R$11 a tábua de frios no balcão do bar apresentava o queijo e a salame da semana e a visita que provava a tábua pedia o vinho da casa pra fechar e cada visita rendia prata" % TábuaDeFriosDoBar.PRECO_tabuafrios
	botao_tabua_de_frios_do_bar.disabled = TábuaDeFriosDoBar.comprada or Grana.grana < TábuaDeFriosDoBar.PRECO_tabuafrios
	botao_tabua_de_frios_do_bar.pressed.connect(func() -> void:
		TábuaDeFriosDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_tabua_de_frios_do_bar)
	var botao_mureta_da_calcada_da_esquina := Button.new()
	botao_mureta_da_calcada_da_esquina.text = "Mureta da calçada da esquina (R$ %d) — cada visita rende +R$11 a mureta pintada de azul na calçada da esquina era o banco de espera do ônibus e a visita que sentava na mureta ficava contando os carro que passava e cada visita rendia prata" % MuretaDaCalçadaDaEsquina.PRECO_muretacalcada
	botao_mureta_da_calcada_da_esquina.disabled = MuretaDaCalçadaDaEsquina.comprada or Grana.grana < MuretaDaCalçadaDaEsquina.PRECO_muretacalcada
	botao_mureta_da_calcada_da_esquina.pressed.connect(func() -> void:
		MuretaDaCalçadaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_mureta_da_calcada_da_esquina)
	var botao_borboletario_da_adega := Button.new()
	botao_borboletario_da_adega.text = "Borboletário da adega (R$ %d) — cada visita rende +R$11 o borboletário de vidro na janela da adega guardava as asas que o vento trazia e a visita que olhava o borboletário ficava em silêncio admirando a coleção e cada visita rendia prata" % BorboletárioDaAdega.PRECO_borboletario
	botao_borboletario_da_adega.disabled = BorboletárioDaAdega.comprada or Grana.grana < BorboletárioDaAdega.PRECO_borboletario
	botao_borboletario_da_adega.pressed.connect(func() -> void:
		BorboletárioDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_borboletario_da_adega)
	var botao_churrasqueira_do_quintal := Button.new()
	botao_churrasqueira_do_quintal.text = "Churrasqueira do quintal (R$ %d) — cada visita rende +R$11 a churrasqueira de tijolo no quintal sediava o churrasco de domingo e a visita que chegava com o carvão virava sócio do espeto e da conversa e cada visita rendia prata" % ChurrasqueiraDoQuintal.PRECO_churrasqueira
	botao_churrasqueira_do_quintal.disabled = ChurrasqueiraDoQuintal.comprada or Grana.grana < ChurrasqueiraDoQuintal.PRECO_churrasqueira
	botao_churrasqueira_do_quintal.pressed.connect(func() -> void:
		ChurrasqueiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_churrasqueira_do_quintal)
	var botao_ninho_de_passaro_do_ponto := Button.new()
	botao_ninho_de_passaro_do_ponto.text = "Ninho de pássaro do ponto (R$ %d) — cada visita rende +R$11 o ninho no beiral do ponto virou endereço do bem-te-vi e a visita que ouvia o bem-te-vi cantando no ninho dizia que era sinal de dia bom e cada visita rendia prata" % NinhoDePássaroDoPonto.PRECO_ninho
	botao_ninho_de_passaro_do_ponto.disabled = NinhoDePássaroDoPonto.comprada or Grana.grana < NinhoDePássaroDoPonto.PRECO_ninho
	botao_ninho_de_passaro_do_ponto.pressed.connect(func() -> void:
		NinhoDePássaroDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_ninho_de_passaro_do_ponto)
	var botao_esterilizador_do_bar := Button.new()
	botao_esterilizador_do_bar.text = "Esterilizador do bar (R$ %d) — cada visita rende +R$11 o esterilizador de copo no balcão do bar lavava o copo na hora e a visita que via o copo fervendo no esterilizador pedia a gelada com confiança dobrada e cada visita rendia prata" % EsterilizadorDoBar.PRECO_esterilizador
	botao_esterilizador_do_bar.disabled = EsterilizadorDoBar.comprada or Grana.grana < EsterilizadorDoBar.PRECO_esterilizador
	botao_esterilizador_do_bar.pressed.connect(func() -> void:
		EsterilizadorDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_esterilizador_do_bar)
	var botao_floreria_da_janela_da_esquina := Button.new()
	botao_floreria_da_janela_da_esquina.text = "Floreira da janela da esquina (R$ %d) — cada visita rende +R$11 a floreira na janela da esquina coloria a casa da dona e a visita que passava debaixo da floreira recebia o cheiro da begônia de brinde e cada visita rendia prata" % FloreiraDaJanelaDaEsquina.PRECO_floreria
	botao_floreria_da_janela_da_esquina.disabled = FloreiraDaJanelaDaEsquina.comprada or Grana.grana < FloreiraDaJanelaDaEsquina.PRECO_floreria
	botao_floreria_da_janela_da_esquina.pressed.connect(func() -> void:
		FloreiraDaJanelaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_floreria_da_janela_da_esquina)
	var botao_tacho_de_doce_da_adega := Button.new()
	botao_tacho_de_doce_da_adega.text = "Tacho de doce da adega (R$ %d) — cada visita rende +R$11 o tacho de doce no fogão da adega mexia o brigadeiro de colher de pau e a visita que provava o doce do tacho pedia a receita antes de ir e cada visita rendia prata" % TachoDeDoceDaAdega.PRECO_tachodoce
	botao_tacho_de_doce_da_adega.disabled = TachoDeDoceDaAdega.comprada or Grana.grana < TachoDeDoceDaAdega.PRECO_tachodoce
	botao_tacho_de_doce_da_adega.pressed.connect(func() -> void:
		TachoDeDoceDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_tacho_de_doce_da_adega)
	var botao_canteiro_de_girassol_do_quintal := Button.new()
	botao_canteiro_de_girassol_do_quintal.text = "Canteiro de girassol do quintal (R$ %d) — cada visita rende +R$11 o canteiro de girassol no quintal virava pro lado do sol e a visita que olhava o girassol na hora do almoço saía com a foto do girassol no celular e cada visita rendia prata" % CanteiroDeGirassolDoQuintal.PRECO_canteirogiras
	botao_canteiro_de_girassol_do_quintal.disabled = CanteiroDeGirassolDoQuintal.comprada or Grana.grana < CanteiroDeGirassolDoQuintal.PRECO_canteirogiras
	botao_canteiro_de_girassol_do_quintal.pressed.connect(func() -> void:
		CanteiroDeGirassolDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_canteiro_de_girassol_do_quintal)
	var botao_caixa_de_fosforo_do_ponto := Button.new()
	botao_caixa_de_fosforo_do_ponto.text = "Caixa de fósforo do ponto (R$ %d) — cada visita rende +R$11 a caixa de fósforo gigante no balcão do ponto vendia o palito da semana e a visita que comprava a caixa acendia o fogão do almoço com o fósforo do ponto e cada visita rendia prata" % CaixaDeFósforoDoPonto.PRECO_caixafosforo
	botao_caixa_de_fosforo_do_ponto.disabled = CaixaDeFósforoDoPonto.comprada or Grana.grana < CaixaDeFósforoDoPonto.PRECO_caixafosforo
	botao_caixa_de_fosforo_do_ponto.pressed.connect(func() -> void:
		CaixaDeFósforoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_de_fosforo_do_ponto)
	var botao_apito_do_bar := Button.new()
	botao_apito_do_bar.text = "Apito do bar (R$ %d) — cada visita rende +R$11 o apito pendurado no balcão do bar apitava a chegada da rodada e a visita que ouvia o apito levantava a mão pedindo a sua junto e cada visita rendia prata" % ApitoDoBar.PRECO_apito
	botao_apito_do_bar.disabled = ApitoDoBar.comprada or Grana.grana < ApitoDoBar.PRECO_apito
	botao_apito_do_bar.pressed.connect(func() -> void:
		ApitoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_apito_do_bar)
	var botao_lixeira_da_calcada_da_esquina := Button.new()
	botao_lixeira_da_calcada_da_esquina.text = "Lixeira da calçada da esquina (R$ %d) — cada visita rende +R$11 a lixeira pintada de amarelo na calçada da esquina era a lixeira mais educada da vila e a visita que jogava o papel na lixeira ouvia o obrigado da placa e cada visita rendia prata" % LixeiraDaCalçadaDaEsquina.PRECO_lixeira
	botao_lixeira_da_calcada_da_esquina.disabled = LixeiraDaCalçadaDaEsquina.comprada or Grana.grana < LixeiraDaCalçadaDaEsquina.PRECO_lixeira
	botao_lixeira_da_calcada_da_esquina.pressed.connect(func() -> void:
		LixeiraDaCalçadaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_lixeira_da_calcada_da_esquina)
	var botao_janela_de_madeira_da_adega := Button.new()
	botao_janela_de_madeira_da_adega.text = "Janela de madeira da adega (R$ %d) — cada visita rende +R$11 a janela de madeira range na adega desde a fundação e a visita que abre a janela range o marco e ouve o vento da serra entrar junto e cada visita rendia prata" % JanelaDeMadeiraDaAdega.PRECO_janelamadeira
	botao_janela_de_madeira_da_adega.disabled = JanelaDeMadeiraDaAdega.comprada or Grana.grana < JanelaDeMadeiraDaAdega.PRECO_janelamadeira
	botao_janela_de_madeira_da_adega.pressed.connect(func() -> void:
		JanelaDeMadeiraDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_janela_de_madeira_da_adega)
	var botao_canteiro_de_babosa_do_quintal := Button.new()
	botao_canteiro_de_babosa_do_quintal.text = "Canteiro de babosa do quintal (R$ %d) — cada visita rende +R$11 o canteiro de babosa no quintal era o farmácia da casa e a visita que queimava o braço no sol levava o gel da babosa de graça e cada visita rendia prata" % CanteiroDeBabosaDoQuintal.PRECO_canteirobabosa
	botao_canteiro_de_babosa_do_quintal.disabled = CanteiroDeBabosaDoQuintal.comprada or Grana.grana < CanteiroDeBabosaDoQuintal.PRECO_canteirobabosa
	botao_canteiro_de_babosa_do_quintal.pressed.connect(func() -> void:
		CanteiroDeBabosaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_canteiro_de_babosa_do_quintal)
	var botao_porta_vassoura_do_ponto := Button.new()
	botao_porta_vassoura_do_ponto.text = "Porta-vassoura do ponto (R$ %d) — cada visita rende +R$11 o porta-vassoura atrás da porta do ponto guardava a vassoura do fim de tarde e a visita que via a vassoura de pé sabia que a casa tava sempre varrida e cada visita rendia prata" % PortaVassouraDoPonto.PRECO_portavassoura
	botao_porta_vassoura_do_ponto.disabled = PortaVassouraDoPonto.comprada or Grana.grana < PortaVassouraDoPonto.PRECO_portavassoura
	botao_porta_vassoura_do_ponto.pressed.connect(func() -> void:
		PortaVassouraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_vassoura_do_ponto)
	var botao_registro_do_bar := Button.new()
	botao_registro_do_bar.text = "Registro do bar (R$ %d) — cada visita rende +R$11 o registro de bronze no chão do bar virava o valvula da história e a visita que girava o registro ouvia o cano da casa responder num baque seco e cada visita rendia prata" % RegistroDoBar.PRECO_registro
	botao_registro_do_bar.disabled = RegistroDoBar.comprada or Grana.grana < RegistroDoBar.PRECO_registro
	botao_registro_do_bar.pressed.connect(func() -> void:
		RegistroDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_registro_do_bar)
	var botao_cacimba_da_esquina := Button.new()
	botao_cacimba_da_esquina.text = "Cacimba da esquina (R$ %d) — cada visita rende +R$11 a cacimba da esquina abastecia a vila inteira de água boa e a visita que puxava a corda da cacimba subia o balde cheio e oferecia pra quem passava e cada visita rendia prata" % CacimbaDaEsquina.PRECO_cacimba
	botao_cacimba_da_esquina.disabled = CacimbaDaEsquina.comprada or Grana.grana < CacimbaDaEsquina.PRECO_cacimba
	botao_cacimba_da_esquina.pressed.connect(func() -> void:
		CacimbaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_cacimba_da_esquina)
	var botao_pilao_da_adega := Button.new()
	botao_pilao_da_adega.text = "Pilão da adega (R$ %d) — cada visita rende +R$11 o pilão de madeira no canto da adega socava o alho do tempero e a visita que ouvia o soco do pilão já sabia que o almoço tava começando e cada visita rendia prata" % PilãoDaAdega.PRECO_pilao
	botao_pilao_da_adega.disabled = PilãoDaAdega.comprada or Grana.grana < PilãoDaAdega.PRECO_pilao
	botao_pilao_da_adega.pressed.connect(func() -> void:
		PilãoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_pilao_da_adega)
	var botao_galinheiro_novo_do_quintal := Button.new()
	botao_galinheiro_novo_do_quintal.text = "Galinheiro novo do quintal (R$ %d) — cada visita rende +R$11 o galinheiro novo de tela no quintal guardava as pintainha da temporada e a visita que via a pintainha piando entrava na criação pagando a parte e cada visita rendia prata" % GalinheiroNovoDoQuintal.PRECO_galinheironovo
	botao_galinheiro_novo_do_quintal.disabled = GalinheiroNovoDoQuintal.comprada or Grana.grana < GalinheiroNovoDoQuintal.PRECO_galinheironovo
	botao_galinheiro_novo_do_quintal.pressed.connect(func() -> void:
		GalinheiroNovoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_galinheiro_novo_do_quintal)
	var botao_pesa_de_balanca_do_ponto := Button.new()
	botao_pesa_de_balanca_do_ponto.text = "Pesa de balança do ponto (R$ %d) — cada visita rende +R$11 o peso de ferro da balança do ponto media a confiança do troco e a visita que via o peso na balança já sabia que o quilo do ponto não enganava ninguém e cada visita rendia prata" % PesaDeBalançaDoPonto.PRECO_pesabalanca
	botao_pesa_de_balanca_do_ponto.disabled = PesaDeBalançaDoPonto.comprada or Grana.grana < PesaDeBalançaDoPonto.PRECO_pesabalanca
	botao_pesa_de_balanca_do_ponto.pressed.connect(func() -> void:
		PesaDeBalançaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_pesa_de_balanca_do_ponto)
	var botao_coador_do_bar := Button.new()
	botao_coador_do_bar.text = "Coador do bar (R$ %d) — cada visita rende +R$11 o coador de pano pendurado no balcão do bar passava o café da madrugada e a visita que chegava de madrugada tomava o café do coador com o dono e cada visita rendia prata" % CoadorDoBar.PRECO_coador
	botao_coador_do_bar.disabled = CoadorDoBar.comprada or Grana.grana < CoadorDoBar.PRECO_coador
	botao_coador_do_bar.pressed.connect(func() -> void:
		CoadorDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_coador_do_bar)
	var botao_marcador_de_vaga_da_esquina := Button.new()
	botao_marcador_de_vaga_da_esquina.text = "Marcador de vaga da esquina (R$ %d) — cada visita rende +R$11 o marcador de pneu pintado na esquina reservava a vaga do caminhão da feira e a visita que respeitava o marcador recebia a banana do feirante de brinde e cada visita rendia prata" % MarcadorDeVagaDaEsquina.PRECO_marcadorvaga
	botao_marcador_de_vaga_da_esquina.disabled = MarcadorDeVagaDaEsquina.comprada or Grana.grana < MarcadorDeVagaDaEsquina.PRECO_marcadorvaga
	botao_marcador_de_vaga_da_esquina.pressed.connect(func() -> void:
		MarcadorDeVagaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_marcador_de_vaga_da_esquina)
	var botao_fumeiro_da_adega := Button.new()
	botao_fumeiro_da_adega.text = "Fumeiro da adega (R$ %d) — cada visita rende +R$11 o fumeiro de ripa no fundo da adega pendurava a carne salgada da semana e a visita que olhava o fumeiro pedia a fatia fina com o queijo da casa e cada visita rendia prata" % FumeiroDaAdega.PRECO_fumeiro
	botao_fumeiro_da_adega.disabled = FumeiroDaAdega.comprada or Grana.grana < FumeiroDaAdega.PRECO_fumeiro
	botao_fumeiro_da_adega.pressed.connect(func() -> void:
		FumeiroDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_fumeiro_da_adega)
	var botao_canteiro_de_orquidea_do_quintal := Button.new()
	botao_canteiro_de_orquidea_do_quintal.text = "Canteiro de orquídea do quintal (R$ %d) — cada visita rende +R$11 o canteiro de orquídea no sombra do quintal florescia de ano em ano e a visita que via a orquídea abrindo marcava pra voltar na floração e cada visita rendia prata" % CanteiroDeOrquídeaDoQuintal.PRECO_canteiroorqui
	botao_canteiro_de_orquidea_do_quintal.disabled = CanteiroDeOrquídeaDoQuintal.comprada or Grana.grana < CanteiroDeOrquídeaDoQuintal.PRECO_canteiroorqui
	botao_canteiro_de_orquidea_do_quintal.pressed.connect(func() -> void:
		CanteiroDeOrquídeaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_canteiro_de_orquidea_do_quintal)
	var botao_barrica_de_carvalho_da_adega := Button.new()
	botao_barrica_de_carvalho_da_adega.text = "Barrica de carvalho da adega (R$ %d) — cada visita rende +R$11 a barrica de carvalho no fundo da adega guardava a cachaça envelhecida e o fregues que provava o gole da barrica voltava com a garrafa pra encher e cada visita rendia prata" % BarricaDeCarvalhoDaAdega.PRECO_barrica
	botao_barrica_de_carvalho_da_adega.disabled = BarricaDeCarvalhoDaAdega.comprada or Grana.grana < BarricaDeCarvalhoDaAdega.PRECO_barrica
	botao_barrica_de_carvalho_da_adega.pressed.connect(func() -> void:
		BarricaDeCarvalhoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_barrica_de_carvalho_da_adega)
	var botao_calendario_de_parede_do_ponto := Button.new()
	botao_calendario_de_parede_do_ponto.text = "Calendário de parede do ponto (R$ %d) — cada visita rende +R$11 o calendário de parede do ponto virava o tempo da freguesia e a visita que olhava o calendário já marcava a próxima feira e cada visita rendia prata" % CalendárioDeParedeDoPonto.PRECO_calendarioponto
	botao_calendario_de_parede_do_ponto.disabled = CalendárioDeParedeDoPonto.comprada or Grana.grana < CalendárioDeParedeDoPonto.PRECO_calendarioponto
	botao_calendario_de_parede_do_ponto.pressed.connect(func() -> void:
		CalendárioDeParedeDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_calendario_de_parede_do_ponto)
	var botao_rolha_do_bar := Button.new()
	botao_rolha_do_bar.text = "Rolha do bar (R$ %d) — cada visita rende +R$11 a rolha de cortiça no balcão do bar guardava a garrafa aberta da casa e a visita que pedia um dedo de vinho elogiava a rolha que conservava e cada visita rendia prata" % RolhaDoBar.PRECO_rolha
	botao_rolha_do_bar.disabled = RolhaDoBar.comprada or Grana.grana < RolhaDoBar.PRECO_rolha
	botao_rolha_do_bar.pressed.connect(func() -> void:
		RolhaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_rolha_do_bar)
	var botao_caixa_de_gelo_da_esquina := Button.new()
	botao_caixa_de_gelo_da_esquina.text = "Caixa de gelo da esquina (R$ %d) — cada visita rende +R$11 a caixa de gelo da esquina gelava a cerveja do vendedor ambulante e a visita que comprava uma gelada puxava assunto na sombra da caixa e cada visita rendia prata" % CaixaDeGeloDaEsquina.PRECO_caixagelo
	botao_caixa_de_gelo_da_esquina.disabled = CaixaDeGeloDaEsquina.comprada or Grana.grana < CaixaDeGeloDaEsquina.PRECO_caixagelo
	botao_caixa_de_gelo_da_esquina.pressed.connect(func() -> void:
		CaixaDeGeloDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_de_gelo_da_esquina)
	var botao_colmeia_do_quintal := Button.new()
	botao_colmeia_do_quintal.text = "Colmeia do quintal (R$ %d) — cada visita rende +R$11 a colmeia de caixa no canto do quintal doava o mel das flores da vizinhança e a visita que provava o mel pedia o pote pra levar e cada visita rendia prata" % ColmeiaDoQuintal.PRECO_colmeia
	botao_colmeia_do_quintal.disabled = ColmeiaDoQuintal.comprada or Grana.grana < ColmeiaDoQuintal.PRECO_colmeia
	botao_colmeia_do_quintal.pressed.connect(func() -> void:
		ColmeiaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_colmeia_do_quintal)
	var botao_lampiao_do_ponto := Button.new()
	botao_lampiao_do_ponto.text = "Lampião do ponto (R$ %d) — cada visita rende +R$11 o lampião de vidro na porta do ponto clareava a chegada do fim de tarde e a visita que chegava na luz do lampião já entrava pra conversar e cada visita rendia prata" % LampiãoDoPonto.PRECO_lampiaoponto
	botao_lampiao_do_ponto.disabled = LampiãoDoPonto.comprada or Grana.grana < LampiãoDoPonto.PRECO_lampiaoponto
	botao_lampiao_do_ponto.pressed.connect(func() -> void:
		LampiãoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_lampiao_do_ponto)
	var botao_caneca_de_estanho_do_bar := Button.new()
	botao_caneca_de_estanho_do_bar.text = "Caneca de estanho do bar (R$ %d) — cada visita rende +R$11 a caneca de estanho do bar passava de mão em mão na mesa do fundo e a visita que bebia da caneca virava compadre do dono e cada visita rendia prata" % CanecaDeEstanhoDoBar.PRECO_canecaestanho
	botao_caneca_de_estanho_do_bar.disabled = CanecaDeEstanhoDoBar.comprada or Grana.grana < CanecaDeEstanhoDoBar.PRECO_canecaestanho
	botao_caneca_de_estanho_do_bar.pressed.connect(func() -> void:
		CanecaDeEstanhoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_caneca_de_estanho_do_bar)
	var botao_bilhete_da_loteria_da_esquina := Button.new()
	botao_bilhete_da_loteria_da_esquina.text = "Bilhete da loteria da esquina (R$ %d) — cada visita rende +R$11 o bilhete da loteria da esquina prometia o prêmio da semana e a visita que fazia o jogo voltava pra conferir o bilhete e cada visita rendia prata" % BilheteDaLoteriaDaEsquina.PRECO_bilhete
	botao_bilhete_da_loteria_da_esquina.disabled = BilheteDaLoteriaDaEsquina.comprada or Grana.grana < BilheteDaLoteriaDaEsquina.PRECO_bilhete
	botao_bilhete_da_loteria_da_esquina.pressed.connect(func() -> void:
		BilheteDaLoteriaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_bilhete_da_loteria_da_esquina)
	var botao_tareco_da_adega := Button.new()
	botao_tareco_da_adega.text = "Tareco da adega (R$ %d) — cada visita rende +R$11 o tareco de barro no fogão da adega esquentava o café da tarde e o fregues que cheirava o café do tareco sentava pra esperar e cada visita rendia prata" % TarecoDaAdega.PRECO_tareco
	botao_tareco_da_adega.disabled = TarecoDaAdega.comprada or Grana.grana < TarecoDaAdega.PRECO_tareco
	botao_tareco_da_adega.pressed.connect(func() -> void:
		TarecoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_tareco_da_adega)
	var botao_balaio_do_quintal := Button.new()
	botao_balaio_do_quintal.text = "Balaio do quintal (R$ %d) — cada visita rende +R$11 o balaio de palha do quintal guardava a colheita da roça e a visita que via o balaio cheio levava a receita da vovó e cada visita rendia prata" % BalaioDoQuintal.PRECO_balaio
	botao_balaio_do_quintal.disabled = BalaioDoQuintal.comprada or Grana.grana < BalaioDoQuintal.PRECO_balaio
	botao_balaio_do_quintal.pressed.connect(func() -> void:
		BalaioDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_balaio_do_quintal)
	var botao_hidrante_da_esquina := Button.new()
	botao_hidrante_da_esquina.text = "Hidrante da esquina (R$ %d) — cada visita rende +R$11 o hidrante vermelho da esquina velava o incêndio da vizinhança e a visita que brincava no hidrante no calor tomava o borrifo e agradecia e cada visita rendia prata" % HidranteDaEsquina.PRECO_hidrante
	botao_hidrante_da_esquina.disabled = HidranteDaEsquina.comprada or Grana.grana < HidranteDaEsquina.PRECO_hidrante
	botao_hidrante_da_esquina.pressed.connect(func() -> void:
		HidranteDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_hidrante_da_esquina)
	var botao_bandeja_de_balcao_do_ponto := Button.new()
	botao_bandeja_de_balcao_do_ponto.text = "Bandeja de balcão do ponto (R$ %d) — cada visita rende +R$11 a bandeja de balcão do ponto circulava o troco da tarde e a visita que pagava na bandeja elogiava a atenção do caixa e cada visita rendia prata" % BandejaDeBalcãoDoPonto.PRECO_bandejabalcao
	botao_bandeja_de_balcao_do_ponto.disabled = BandejaDeBalcãoDoPonto.comprada or Grana.grana < BandejaDeBalcãoDoPonto.PRECO_bandejabalcao
	botao_bandeja_de_balcao_do_ponto.pressed.connect(func() -> void:
		BandejaDeBalcãoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_bandeja_de_balcao_do_ponto)
	var botao_vitrola_do_bar := Button.new()
	botao_vitrola_do_bar.text = "Vitrola do bar (R$ %d) — cada visita rende +R$11 a vitrola de disco no canto do bar tocava o saudade da noite e a visita que pedia a música ficava até o disco acabar e cada visita rendia prata" % VitrolaDoBar.PRECO_vitrola
	botao_vitrola_do_bar.disabled = VitrolaDoBar.comprada or Grana.grana < VitrolaDoBar.PRECO_vitrola
	botao_vitrola_do_bar.pressed.connect(func() -> void:
		VitrolaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_vitrola_do_bar)
	var botao_taca_de_cristal_da_adega := Button.new()
	botao_taca_de_cristal_da_adega.text = "Taça de cristal da adega (R$ %d) — cada visita rende +R$11 a taça de cristal da adega servia o vinho da visita ilustre e o fregues que bebia na taça contava a história pra toda mesa e cada visita rendia prata" % TaçaDeCristalDaAdega.PRECO_taca
	botao_taca_de_cristal_da_adega.disabled = TaçaDeCristalDaAdega.comprada or Grana.grana < TaçaDeCristalDaAdega.PRECO_taca
	botao_taca_de_cristal_da_adega.pressed.connect(func() -> void:
		TaçaDeCristalDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_taca_de_cristal_da_adega)
	var botao_marmeleiro_do_quintal := Button.new()
	botao_marmeleiro_do_quintal.text = "Marmeleiro do quintal (R$ %d) — cada visita rende +R$11 o marmeleiro do quintal dava a fruta da goiabada cascão e a visita que colhia o marmelo levava o pote da geleia da vó e cada visita rendia prata" % MarmeleiroDoQuintal.PRECO_marmeleiro
	botao_marmeleiro_do_quintal.disabled = MarmeleiroDoQuintal.comprada or Grana.grana < MarmeleiroDoQuintal.PRECO_marmeleiro
	botao_marmeleiro_do_quintal.pressed.connect(func() -> void:
		MarmeleiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_marmeleiro_do_quintal)
	var botao_prateleira_de_vidro_do_ponto := Button.new()
	botao_prateleira_de_vidro_do_ponto.text = "Prateleira de vidro do ponto (R$ %d) — cada visita rende +R$11 a prateleira de vidro do ponto expunha as novidades da semana e a visita que olhava a prateleira pedia pra ver de perto e cada visita rendia prata" % PrateleiraDeVidroDoPonto.PRECO_prateleiravidro
	botao_prateleira_de_vidro_do_ponto.disabled = PrateleiraDeVidroDoPonto.comprada or Grana.grana < PrateleiraDeVidroDoPonto.PRECO_prateleiravidro
	botao_prateleira_de_vidro_do_ponto.pressed.connect(func() -> void:
		PrateleiraDeVidroDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_prateleira_de_vidro_do_ponto)
	var botao_torneira_de_chopp_do_bar := Button.new()
	botao_torneira_de_chopp_do_bar.text = "Torneira de chopp do bar (R$ %d) — cada visita rende +R$11 a torneira de chopp do bar corria o colarinho da rodada e a visita que cantava o brinde esperava a espuma assentar e cada visita rendia prata" % TorneiraDeChoppDoBar.PRECO_torneirachopp
	botao_torneira_de_chopp_do_bar.disabled = TorneiraDeChoppDoBar.comprada or Grana.grana < TorneiraDeChoppDoBar.PRECO_torneirachopp
	botao_torneira_de_chopp_do_bar.pressed.connect(func() -> void:
		TorneiraDeChoppDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_torneira_de_chopp_do_bar)
	var botao_bandeira_de_feira_da_esquina := Button.new()
	botao_bandeira_de_feira_da_esquina.text = "Bandeira de feira da esquina (R$ %d) — cada visita rende +R$11 a bandeira de feira na esquina anunciava o dia da fruta barata e a visita que via a bandeira chegava cedo pra garantir a caixa e cada visita rendia prata" % BandeiraDeFeiraDaEsquina.PRECO_bandeirafeira
	botao_bandeira_de_feira_da_esquina.disabled = BandeiraDeFeiraDaEsquina.comprada or Grana.grana < BandeiraDeFeiraDaEsquina.PRECO_bandeirafeira
	botao_bandeira_de_feira_da_esquina.pressed.connect(func() -> void:
		BandeiraDeFeiraDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_bandeira_de_feira_da_esquina)
	var botao_funil_de_cobre_da_adega := Button.new()
	botao_funil_de_cobre_da_adega.text = "Funil de cobre da adega (R$ %d) — cada visita rende +R$11 o funil de cobre da adega enchia as garrafas do engarrafamento da casa e o fregues que via o funil brilhando confiava no vinho da casa e cada visita rendia prata" % FunilDeCobreDaAdega.PRECO_funilcobre
	botao_funil_de_cobre_da_adega.disabled = FunilDeCobreDaAdega.comprada or Grana.grana < FunilDeCobreDaAdega.PRECO_funilcobre
	botao_funil_de_cobre_da_adega.pressed.connect(func() -> void:
		FunilDeCobreDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_funil_de_cobre_da_adega)
	var botao_horta_de_tempero_do_quintal := Button.new()
	botao_horta_de_tempero_do_quintal.text = "Horta de tempero do quintal (R$ %d) — cada visita rende +R$11 a horta de tempero do quintal cedia o coentro da moqueca e a visita que pedia o tempero saía com o maço amarrado de palha e cada visita rendia prata" % HortaDeTemperoDoQuintal.PRECO_hortatempero
	botao_horta_de_tempero_do_quintal.disabled = HortaDeTemperoDoQuintal.comprada or Grana.grana < HortaDeTemperoDoQuintal.PRECO_hortatempero
	botao_horta_de_tempero_do_quintal.pressed.connect(func() -> void:
		HortaDeTemperoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_horta_de_tempero_do_quintal)
	var botao_abajur_de_balcao_do_ponto := Button.new()
	botao_abajur_de_balcao_do_ponto.text = "Abajur de balcão do ponto (R$ %d) — cada visita rende +R$11 o abajur de balcão do ponto amarelava a luz da hora do fecho e a visita que fechava a compra no abajur demorava mais na conversa e cada visita rendia prata" % AbajurDeBalcãoDoPonto.PRECO_abajurbalcao
	botao_abajur_de_balcao_do_ponto.disabled = AbajurDeBalcãoDoPonto.comprada or Grana.grana < AbajurDeBalcãoDoPonto.PRECO_abajurbalcao
	botao_abajur_de_balcao_do_ponto.pressed.connect(func() -> void:
		AbajurDeBalcãoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_abajur_de_balcao_do_ponto)
	var botao_quadro_de_fotos_do_bar := Button.new()
	botao_quadro_de_fotos_do_bar.text = "Quadro de fotos do bar (R$ %d) — cada visita rende +R$11 o quadro de fotos do bar guardava as turmas de todas as décadas e a visita que se achava no quadro pedia a foto pra levar e cada visita rendia prata" % QuadroDeFotosDoBar.PRECO_quadrofotos
	botao_quadro_de_fotos_do_bar.disabled = QuadroDeFotosDoBar.comprada or Grana.grana < QuadroDeFotosDoBar.PRECO_quadrofotos
	botao_quadro_de_fotos_do_bar.pressed.connect(func() -> void:
		QuadroDeFotosDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_quadro_de_fotos_do_bar)
	var botao_ponto_de_taxi_da_esquina := Button.new()
	botao_ponto_de_taxi_da_esquina.text = "Ponto de táxi da esquina (R$ %d) — cada visita rende +R$11 o ponto de táxi da esquina esperava a corrida da madrugada e a visita que pegava o táxi deixava a dica da conversa da volta e cada visita rendia prata" % PontoDeTáxiDaEsquina.PRECO_pontotaxi
	botao_ponto_de_taxi_da_esquina.disabled = PontoDeTáxiDaEsquina.comprada or Grana.grana < PontoDeTáxiDaEsquina.PRECO_pontotaxi
	botao_ponto_de_taxi_da_esquina.pressed.connect(func() -> void:
		PontoDeTáxiDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_ponto_de_taxi_da_esquina)
	var botao_espelho_do_balcao_da_adega := Button.new()
	botao_espelho_do_balcao_da_adega.text = "Espelho do balcão da adega (R$ %d) — cada visita rende +R$11 o espelho do balcão da adega duplicava as fileiras de garrafa e o fregues que se via no espelho pedia a mesma dose de sempre e cada visita rendia prata" % EspelhoDoBalcãoDaAdega.PRECO_espelhobalcao
	botao_espelho_do_balcao_da_adega.disabled = EspelhoDoBalcãoDaAdega.comprada or Grana.grana < EspelhoDoBalcãoDaAdega.PRECO_espelhobalcao
	botao_espelho_do_balcao_da_adega.pressed.connect(func() -> void:
		EspelhoDoBalcãoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_espelho_do_balcao_da_adega)
	var botao_bebedouro_de_passaro_do_quintal := Button.new()
	botao_bebedouro_de_passaro_do_quintal.text = "Bebedouro de pássaro do quintal (R$ %d) — cada visita rende +R$11 o bebedouro de pássaro do quintal recebia o sabiá da manhã e a visita que ouvia o banho do pássaro começava o dia sorrindo e cada visita rendia prata" % BebedouroDePássaroDoQuintal.PRECO_bebedouropassaro
	botao_bebedouro_de_passaro_do_quintal.disabled = BebedouroDePássaroDoQuintal.comprada or Grana.grana < BebedouroDePássaroDoQuintal.PRECO_bebedouropassaro
	botao_bebedouro_de_passaro_do_quintal.pressed.connect(func() -> void:
		BebedouroDePássaroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_bebedouro_de_passaro_do_quintal)
	var botao_maquina_de_cartao_do_ponto := Button.new()
	botao_maquina_de_cartao_do_ponto.text = "Máquina de cartão do ponto (R$ %d) — cada visita rende +R$11 a máquina de cartão do ponto aproximava o freguês que andava sem trocado e a visita que passava o cartão voltava na próxima semana e cada visita rendia prata" % MáquinaDeCartãoDoPonto.PRECO_maquinacartao
	botao_maquina_de_cartao_do_ponto.disabled = MáquinaDeCartãoDoPonto.comprada or Grana.grana < MáquinaDeCartãoDoPonto.PRECO_maquinacartao
	botao_maquina_de_cartao_do_ponto.pressed.connect(func() -> void:
		MáquinaDeCartãoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_maquina_de_cartao_do_ponto)
	var botao_garrafa_termica_do_bar := Button.new()
	botao_garrafa_termica_do_bar.text = "Garrafa térmica do bar (R$ %d) — cada visita rende +R$11 a garrafa térmica do bar guardava o café da mesa de dominó e a visita que servia o cafezinho dos amigos ficava mais uma rodada e cada visita rendia prata" % GarrafaTérmicaDoBar.PRECO_termica
	botao_garrafa_termica_do_bar.disabled = GarrafaTérmicaDoBar.comprada or Grana.grana < GarrafaTérmicaDoBar.PRECO_termica
	botao_garrafa_termica_do_bar.pressed.connect(func() -> void:
		GarrafaTérmicaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_garrafa_termica_do_bar)
	var botao_banca_de_agua_de_coco_da_esquina := Button.new()
	botao_banca_de_agua_de_coco_da_esquina.text = "Banca de água de coco da esquina (R$ %d) — cada visita rende +R$11 a banca de água de coco da esquina refrescava o sol do meio-dia e a visita que tomava o coco gelado puxava a cadeira pra conversar e cada visita rendia prata" % BancaDeÁguaDeCocoDaEsquina.PRECO_coco
	botao_banca_de_agua_de_coco_da_esquina.disabled = BancaDeÁguaDeCocoDaEsquina.comprada or Grana.grana < BancaDeÁguaDeCocoDaEsquina.PRECO_coco
	botao_banca_de_agua_de_coco_da_esquina.pressed.connect(func() -> void:
		BancaDeÁguaDeCocoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_banca_de_agua_de_coco_da_esquina)
	var botao_garrafao_de_vinho_da_adega := Button.new()
	botao_garrafao_de_vinho_da_adega.text = "Garrafão de vinho da adega (R$ %d) — cada visita rende +R$11 o garrafão de vinho da adega sustentava a mesa de domingo e o fregues que enchia a garrafa no garrafão voltava com a família e cada visita rendia prata" % GarrafãoDeVinhoDaAdega.PRECO_garrafao
	botao_garrafao_de_vinho_da_adega.disabled = GarrafãoDeVinhoDaAdega.comprada or Grana.grana < GarrafãoDeVinhoDaAdega.PRECO_garrafao
	botao_garrafao_de_vinho_da_adega.pressed.connect(func() -> void:
		GarrafãoDeVinhoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_garrafao_de_vinho_da_adega)
	var botao_pe_de_pimenta_do_quintal := Button.new()
	botao_pe_de_pimenta_do_quintal.text = "Pé de pimenta do quintal (R$ %d) — cada visita rende +R$11 o pé de pimenta do quintal temperava a pimenta da garrafinha da casa e a visita que provava a pimenta levava o molho pra casa e cada visita rendia prata" % PéDePimentaDoQuintal.PRECO_pimenta
	botao_pe_de_pimenta_do_quintal.disabled = PéDePimentaDoQuintal.comprada or Grana.grana < PéDePimentaDoQuintal.PRECO_pimenta
	botao_pe_de_pimenta_do_quintal.pressed.connect(func() -> void:
		PéDePimentaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pe_de_pimenta_do_quintal)
	var botao_maquina_de_costura_do_ponto := Button.new()
	botao_maquina_de_costura_do_ponto.text = "Máquina de costura do ponto (R$ %d) — cada visita rende +R$11 a máquina de costura do ponto remendava a barra do freguês apressado e a visita que levava o remendo voltava pra contar do casamento da filha e cada visita rendia prata" % MáquinaDeCosturaDoPonto.PRECO_maquinacostura
	botao_maquina_de_costura_do_ponto.disabled = MáquinaDeCosturaDoPonto.comprada or Grana.grana < MáquinaDeCosturaDoPonto.PRECO_maquinacostura
	botao_maquina_de_costura_do_ponto.pressed.connect(func() -> void:
		MáquinaDeCosturaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_maquina_de_costura_do_ponto)
	var botao_lousa_do_bar := Button.new()
	botao_lousa_do_bar.text = "Lousa do bar (R$ %d) — cada visita rende +R$11 a lousa de giz do bar anunciava o prato do dia e a visita que lia o prato na lousa já sentava pra experimentar e cada visita rendia prata" % LousaDoBar.PRECO_lousa
	botao_lousa_do_bar.disabled = LousaDoBar.comprada or Grana.grana < LousaDoBar.PRECO_lousa
	botao_lousa_do_bar.pressed.connect(func() -> void:
		LousaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_lousa_do_bar)
	var botao_caixa_de_doacao_da_esquina := Button.new()
	botao_caixa_de_doacao_da_esquina.text = "Caixa de doação da esquina (R$ %d) — cada visita rende +R$11 a caixa de doação da esquina juntava o troco do natal da vila e a visita que jogava a moeda entrava no ano com a alma leve e cada visita rendia prata" % CaixaDeDoaçãoDaEsquina.PRECO_doacao
	botao_caixa_de_doacao_da_esquina.disabled = CaixaDeDoaçãoDaEsquina.comprada or Grana.grana < CaixaDeDoaçãoDaEsquina.PRECO_doacao
	botao_caixa_de_doacao_da_esquina.pressed.connect(func() -> void:
		CaixaDeDoaçãoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_de_doacao_da_esquina)
	var botao_caixa_de_charutos_da_adega := Button.new()
	botao_caixa_de_charutos_da_adega.text = "Caixa de charutos da adega (R$ %d) — cada visita rende +R$11 a caixa de charutos da adega esperava a comemoração do compadre e o fregues que acendia o charuto contava a estória do ano e cada visita rendia prata" % CaixaDeCharutosDaAdega.PRECO_charutos
	botao_caixa_de_charutos_da_adega.disabled = CaixaDeCharutosDaAdega.comprada or Grana.grana < CaixaDeCharutosDaAdega.PRECO_charutos
	botao_caixa_de_charutos_da_adega.pressed.connect(func() -> void:
		CaixaDeCharutosDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_de_charutos_da_adega)
	var botao_viveiro_de_mudas_do_quintal := Button.new()
	botao_viveiro_de_mudas_do_quintal.text = "Viveiro de mudas do quintal (R$ %d) — cada visita rende +R$11 o viveiro de mudas do quintal criava a muda pra horta do vizinho e a visita que levava a muda voltava com a cesta da colheita e cada visita rendia prata" % ViveiroDeMudasDoQuintal.PRECO_viveiro
	botao_viveiro_de_mudas_do_quintal.disabled = ViveiroDeMudasDoQuintal.comprada or Grana.grana < ViveiroDeMudasDoQuintal.PRECO_viveiro
	botao_viveiro_de_mudas_do_quintal.pressed.connect(func() -> void:
		ViveiroDeMudasDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_viveiro_de_mudas_do_quintal)
	var botao_cabide_de_casacos_do_ponto := Button.new()
	botao_cabide_de_casacos_do_ponto.text = "Cabide de casacos do ponto (R$ %d) — cada visita rende +R$11 o cabide de casacos do ponto recebia o agasalho do frio da manhã e a visita que pendurava o casaco ficava mais tempo na loja e cada visita rendia prata" % CabideDeCasacosDoPonto.PRECO_cabide
	botao_cabide_de_casacos_do_ponto.disabled = CabideDeCasacosDoPonto.comprada or Grana.grana < CabideDeCasacosDoPonto.PRECO_cabide
	botao_cabide_de_casacos_do_ponto.pressed.connect(func() -> void:
		CabideDeCasacosDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_cabide_de_casacos_do_ponto)
	var botao_paliteiro_do_bar := Button.new()
	botao_paliteiro_do_bar.text = "Paliteiro do bar (R$ %d) — cada visita rende +R$11 o paliteiro de madeira do bar fechava o almoço da turma e a visita que pegava o palito começava a conversa da tarde e cada visita rendia prata" % PaliteiroDoBar.PRECO_paliteiro
	botao_paliteiro_do_bar.disabled = PaliteiroDoBar.comprada or Grana.grana < PaliteiroDoBar.PRECO_paliteiro
	botao_paliteiro_do_bar.pressed.connect(func() -> void:
		PaliteiroDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_paliteiro_do_bar)
	var botao_mesa_de_futebol_de_botao_da_esquina := Button.new()
	botao_mesa_de_futebol_de_botao_da_esquina.text = "Mesa de futebol de botão da esquina (R$ %d) — cada visita rende +R$11 a mesa de futebol de botão da esquina reunia o campeonato do sábado e a visita que jogava o time de botão voltava todo fim de semana e cada visita rendia prata" % MesaDeFutebolDeBotãoDaEsquina.PRECO_botao
	botao_mesa_de_futebol_de_botao_da_esquina.disabled = MesaDeFutebolDeBotãoDaEsquina.comprada or Grana.grana < MesaDeFutebolDeBotãoDaEsquina.PRECO_botao
	botao_mesa_de_futebol_de_botao_da_esquina.pressed.connect(func() -> void:
		MesaDeFutebolDeBotãoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_mesa_de_futebol_de_botao_da_esquina)
	var botao_dorna_da_adega := Button.new()
	botao_dorna_da_adega.text = "Dorna da adega (R$ %d) — cada visita rende +R$11 a dorna de carvalho da adega curtia o vinagre da casa e o fregues que levava o vinagre da dorna voltava com a salada do almoço e cada visita rendia prata" % DornaDaAdega.PRECO_dorna
	botao_dorna_da_adega.disabled = DornaDaAdega.comprada or Grana.grana < DornaDaAdega.PRECO_dorna
	botao_dorna_da_adega.pressed.connect(func() -> void:
		DornaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_dorna_da_adega)
	var botao_tanque_de_peixe_do_quintal := Button.new()
	botao_tanque_de_peixe_do_quintal.text = "Tanque de peixe do quintal (R$ %d) — cada visita rende +R$11 o tanque de peixe do quintal criava a tilápia da fritura de domingo e a visita que pescava o peixe levava o almoço da semana e cada visita rendia prata" % TanqueDePeixeDoQuintal.PRECO_peixe
	botao_tanque_de_peixe_do_quintal.disabled = TanqueDePeixeDoQuintal.comprada or Grana.grana < TanqueDePeixeDoQuintal.PRECO_peixe
	botao_tanque_de_peixe_do_quintal.pressed.connect(func() -> void:
		TanqueDePeixeDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_tanque_de_peixe_do_quintal)
	var botao_caixa_de_papel_de_presente_do_ponto := Button.new()
	botao_caixa_de_papel_de_presente_do_ponto.text = "Caixa de papel de presente do ponto (R$ %d) — cada visita rende +R$11 a caixa de papel de presente do ponto embrulhava a lembrança do aniversário e a visita que saía com o pacote voltava no próximo aniversário e cada visita rendia prata" % CaixaDePapelDePresenteDoPonto.PRECO_papelpresente
	botao_caixa_de_papel_de_presente_do_ponto.disabled = CaixaDePapelDePresenteDoPonto.comprada or Grana.grana < CaixaDePapelDePresenteDoPonto.PRECO_papelpresente
	botao_caixa_de_papel_de_presente_do_ponto.pressed.connect(func() -> void:
		CaixaDePapelDePresenteDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_de_papel_de_presente_do_ponto)
	var botao_cofre_do_troco_do_bar := Button.new()
	botao_cofre_do_troco_do_bar.text = "Cofre do troco do bar (R$ %d) — cada visita rende +R$11 o cofre do troco do bar guardava a moeda da rodada do fim de semana e a visita que ouvia o tilintar do cofre já pedia a conta fiada e cada visita rendia prata" % CofreDoTrocoDoBar.PRECO_cofre
	botao_cofre_do_troco_do_bar.disabled = CofreDoTrocoDoBar.comprada or Grana.grana < CofreDoTrocoDoBar.PRECO_cofre
	botao_cofre_do_troco_do_bar.pressed.connect(func() -> void:
		CofreDoTrocoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cofre_do_troco_do_bar)
	var botao_barraca_de_pastel_da_esquina := Button.new()
	botao_barraca_de_pastel_da_esquina.text = "Barraca de pastel da esquina (R$ %d) — cada visita rende +R$11 a barraca de pastel da esquina fritava o petisco da feira e a visita que comprava o pastel esperava a fila conversando com a vizinhança e cada visita rendia prata" % BarracaDePastelDaEsquina.PRECO_pastel
	botao_barraca_de_pastel_da_esquina.disabled = BarracaDePastelDaEsquina.comprada or Grana.grana < BarracaDePastelDaEsquina.PRECO_pastel
	botao_barraca_de_pastel_da_esquina.pressed.connect(func() -> void:
		BarracaDePastelDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_barraca_de_pastel_da_esquina)
	var botao_prateleira_de_conserva_da_adega := Button.new()
	botao_prateleira_de_conserva_da_adega.text = "Prateleira de conserva da adega (R$ %d) — cada visita rende +R$11 a prateleira de conserva da adega exibia o picles e a azeitona da casa e o fregues que comprava o vidro de conserva voltava com a receita da tia e cada visita rendia prata" % PrateleiraDeConservaDaAdega.PRECO_conserva
	botao_prateleira_de_conserva_da_adega.disabled = PrateleiraDeConservaDaAdega.comprada or Grana.grana < PrateleiraDeConservaDaAdega.PRECO_conserva
	botao_prateleira_de_conserva_da_adega.pressed.connect(func() -> void:
		PrateleiraDeConservaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_prateleira_de_conserva_da_adega)
	var botao_bancada_de_vasos_do_quintal := Button.new()
	botao_bancada_de_vasos_do_quintal.text = "Bancada de vasos do quintal (R$ %d) — cada visita rende +R$11 a bancada de vasos do quintal arrumava os vasos das mudas do ano e a visita que levava o vaso da muda voltava com a flor nascida e cada visita rendia prata" % BancadaDeVasosDoQuintal.PRECO_vasos
	botao_bancada_de_vasos_do_quintal.disabled = BancadaDeVasosDoQuintal.comprada or Grana.grana < BancadaDeVasosDoQuintal.PRECO_vasos
	botao_bancada_de_vasos_do_quintal.pressed.connect(func() -> void:
		BancadaDeVasosDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_bancada_de_vasos_do_quintal)
	var botao_livro_de_caixa_do_ponto := Button.new()
	botao_livro_de_caixa_do_ponto.text = "Livro de caixa do ponto (R$ %d) — cada visita rende +R$11 o livro de caixa do ponto anotava o movimento da semana e a visita que via a caneta anotando confiava no preço da casa e cada visita rendia prata" % LivroDeCaixaDoPonto.PRECO_livrocaixa
	botao_livro_de_caixa_do_ponto.disabled = LivroDeCaixaDoPonto.comprada or Grana.grana < LivroDeCaixaDoPonto.PRECO_livrocaixa
	botao_livro_de_caixa_do_ponto.pressed.connect(func() -> void:
		LivroDeCaixaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_livro_de_caixa_do_ponto)
	var botao_suporte_de_guardanapo_do_bar := Button.new()
	botao_suporte_de_guardanapo_do_bar.text = "Suporte de guardanapo do bar (R$ %d) — cada visita rende +R$11 o suporte de guardanapo do bar segurava o guardanapo da refeição de pressa e a visita que pegava o guardanapo enrolava o sanduíche da viagem e cada visita rendia prata" % SuporteDeGuardanapoDoBar.PRECO_guardanapo
	botao_suporte_de_guardanapo_do_bar.disabled = SuporteDeGuardanapoDoBar.comprada or Grana.grana < SuporteDeGuardanapoDoBar.PRECO_guardanapo
	botao_suporte_de_guardanapo_do_bar.pressed.connect(func() -> void:
		SuporteDeGuardanapoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_suporte_de_guardanapo_do_bar)
	var botao_girassol_da_esquina := Button.new()
	botao_girassol_da_esquina.text = "Girassol da esquina (R$ %d) — cada visita rende +R$11 o girassol plantado na esquina virava o rosto pro sol da manhã e a visita que parava pra ver o girassol começava o dia com a foto da flor e cada visita rendia prata" % GirassolDaEsquina.PRECO_girassol
	botao_girassol_da_esquina.disabled = GirassolDaEsquina.comprada or Grana.grana < GirassolDaEsquina.PRECO_girassol
	botao_girassol_da_esquina.pressed.connect(func() -> void:
		GirassolDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_girassol_da_esquina)
	var botao_escaninho_de_doce_da_adega := Button.new()
	botao_escaninho_de_doce_da_adega.text = "Escaninho de doce da adega (R$ %d) — cada visita rende +R$11 o escaninho de doce da adega guardava a goiabada e o doce de leite da casa e o fregues que comprava o doce levava o café da sobremesa e cada visita rendia prata" % EscaninhoDeDoceDaAdega.PRECO_escaninho
	botao_escaninho_de_doce_da_adega.disabled = EscaninhoDeDoceDaAdega.comprada or Grana.grana < EscaninhoDeDoceDaAdega.PRECO_escaninho
	botao_escaninho_de_doce_da_adega.pressed.connect(func() -> void:
		EscaninhoDeDoceDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_escaninho_de_doce_da_adega)
	var botao_casinha_de_cachorro_do_quintal := Button.new()
	botao_casinha_de_cachorro_do_quintal.text = "Casinha de cachorro do quintal (R$ %d) — cada visita rende +R$11 a casinha de cachorro do quintal abrigava o cão da porteira e a visita que fazia carinho no cão entrava no quintal sem medo e cada visita rendia prata" % CasinhaDeCachorroDoQuintal.PRECO_cachorro
	botao_casinha_de_cachorro_do_quintal.disabled = CasinhaDeCachorroDoQuintal.comprada or Grana.grana < CasinhaDeCachorroDoQuintal.PRECO_cachorro
	botao_casinha_de_cachorro_do_quintal.pressed.connect(func() -> void:
		CasinhaDeCachorroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_casinha_de_cachorro_do_quintal)
	var botao_espelho_de_provador_do_ponto := Button.new()
	botao_espelho_de_provador_do_ponto.text = "Espelho de provador do ponto (R$ %d) — cada visita rende +R$11 o espelho de provador do ponto recebia a prova da roupa do sábado e a visita que se olhava no espelho saía da loja com o vestido da festa e cada visita rendia prata" % EspelhoDeProvadorDoPonto.PRECO_provador
	botao_espelho_de_provador_do_ponto.disabled = EspelhoDeProvadorDoPonto.comprada or Grana.grana < EspelhoDeProvadorDoPonto.PRECO_provador
	botao_espelho_de_provador_do_ponto.pressed.connect(func() -> void:
		EspelhoDeProvadorDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_espelho_de_provador_do_ponto)
	var botao_balde_de_gelo_do_bar := Button.new()
	botao_balde_de_gelo_do_bar.text = "Balde de gelo do bar (R$ %d) — cada visita rende +R$11 o balde de gelo do bar refrescava a garrafa da mesa do fundo e a visita que servia a gelada do balde esticava a conversa da tarde e cada visita rendia prata" % BaldeDeGeloDoBar.PRECO_balde
	botao_balde_de_gelo_do_bar.disabled = BaldeDeGeloDoBar.comprada or Grana.grana < BaldeDeGeloDoBar.PRECO_balde
	botao_balde_de_gelo_do_bar.pressed.connect(func() -> void:
		BaldeDeGeloDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_balde_de_gelo_do_bar)
	var botao_pipa_de_cometa_da_esquina := Button.new()
	botao_pipa_de_cometa_da_esquina.text = "Pipa de cometa da esquina (R$ %d) — cada visita rende +R$11 a pipa de cometa da esquina subia no vento da tarde e a visita que soltava a pipa da laje chamava a molecada pra brincar e cada visita rendia prata" % PipaDeCometaDaEsquina.PRECO_cometa
	botao_pipa_de_cometa_da_esquina.disabled = PipaDeCometaDaEsquina.comprada or Grana.grana < PipaDeCometaDaEsquina.PRECO_cometa
	botao_pipa_de_cometa_da_esquina.pressed.connect(func() -> void:
		PipaDeCometaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_pipa_de_cometa_da_esquina)
	var botao_tamborete_de_balcao_da_adega := Button.new()
	botao_tamborete_de_balcao_da_adega.text = "Tamborete de balcão da adega (R$ %d) — cada visita rende +R$11 o tamborete de balcão da adega esperava o freguês do copo cheio e o fregues que sentava no tamborete virava cliente de balcão e cada visita rendia prata" % TamboreteDeBalcãoDaAdega.PRECO_tamborete
	botao_tamborete_de_balcao_da_adega.disabled = TamboreteDeBalcãoDaAdega.comprada or Grana.grana < TamboreteDeBalcãoDaAdega.PRECO_tamborete
	botao_tamborete_de_balcao_da_adega.pressed.connect(func() -> void:
		TamboreteDeBalcãoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_tamborete_de_balcao_da_adega)
	var botao_pe_de_inhame_do_quintal := Button.new()
	botao_pe_de_inhame_do_quintal.text = "Pé de inhame do quintal (R$ %d) — cada visita rende +R$11 o pé de inhame do quintal dava o inhame do caldo de quarta-feira e a visita que colhia o inhame levava a receita do caldo da vó e cada visita rendia prata" % PéDeInhameDoQuintal.PRECO_inhame
	botao_pe_de_inhame_do_quintal.disabled = PéDeInhameDoQuintal.comprada or Grana.grana < PéDeInhameDoQuintal.PRECO_inhame
	botao_pe_de_inhame_do_quintal.pressed.connect(func() -> void:
		PéDeInhameDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pe_de_inhame_do_quintal)
	var botao_maquina_de_datilografia_do_ponto := Button.new()
	botao_maquina_de_datilografia_do_ponto.text = "Máquina de datilografia do ponto (R$ %d) — cada visita rende +R$11 a máquina de datilografia do ponto digitava a nota do pedido da semana e a visita que ouvia o toque das teclas confiava no pedido anotado e cada visita rendia prata" % MáquinaDeDatilografiaDoPonto.PRECO_datilografia
	botao_maquina_de_datilografia_do_ponto.disabled = MáquinaDeDatilografiaDoPonto.comprada or Grana.grana < MáquinaDeDatilografiaDoPonto.PRECO_datilografia
	botao_maquina_de_datilografia_do_ponto.pressed.connect(func() -> void:
		MáquinaDeDatilografiaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_maquina_de_datilografia_do_ponto)
	var botao_jarrinha_de_suco_do_bar := Button.new()
	botao_jarrinha_de_suco_do_bar.text = "Jarrinha de suco do bar (R$ %d) — cada visita rende +R$11 a jarrinha de suco do bar servia o suco de graviola da manhã e a visita que tomava o suco da jarrinha pedia o copo cheio até a borda e cada visita rendia prata" % JarrinhaDeSucoDoBar.PRECO_suco
	botao_jarrinha_de_suco_do_bar.disabled = JarrinhaDeSucoDoBar.comprada or Grana.grana < JarrinhaDeSucoDoBar.PRECO_suco
	botao_jarrinha_de_suco_do_bar.pressed.connect(func() -> void:
		JarrinhaDeSucoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_jarrinha_de_suco_do_bar)
	var botao_mesa_de_xadrez_da_esquina := Button.new()
	botao_mesa_de_xadrez_da_esquina.text = "Mesa de xadrez da esquina (R$ %d) — cada visita rende +R$11 a mesa de xadrez da esquina reunia o xeque-mate da tarde e a visita que assistia a partida aprendia o jogo olhando o tabuleiro e cada visita rendia prata" % MesaDeXadrezDaEsquina.PRECO_xadrez
	botao_mesa_de_xadrez_da_esquina.disabled = MesaDeXadrezDaEsquina.comprada or Grana.grana < MesaDeXadrezDaEsquina.PRECO_xadrez
	botao_mesa_de_xadrez_da_esquina.pressed.connect(func() -> void:
		MesaDeXadrezDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_mesa_de_xadrez_da_esquina)
	var botao_porta_ovos_da_adega := Button.new()
	botao_porta_ovos_da_adega.text = "Porta-ovos da adega (R$ %d) — cada visita rende +R$11 o porta-ovos da adega guardava a dúzia da fazenda da semana e o fregues que comprava a dúzia levava a vovó do ovo caipira e cada visita rendia prata" % PortaOvosDaAdega.PRECO_ovos
	botao_porta_ovos_da_adega.disabled = PortaOvosDaAdega.comprada or Grana.grana < PortaOvosDaAdega.PRECO_ovos
	botao_porta_ovos_da_adega.pressed.connect(func() -> void:
		PortaOvosDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_ovos_da_adega)
	var botao_gangorra_do_quintal := Button.new()
	botao_gangorra_do_quintal.text = "Gangorra do quintal (R$ %d) — cada visita rende +R$11 a gangorra de tábuas do quintal equilibrava a brincadeira da molecada e a visita que subia na gangorra voltava com a risada da tarde e cada visita rendia prata" % GangorraDoQuintal.PRECO_gangorra
	botao_gangorra_do_quintal.disabled = GangorraDoQuintal.comprada or Grana.grana < GangorraDoQuintal.PRECO_gangorra
	botao_gangorra_do_quintal.pressed.connect(func() -> void:
		GangorraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_gangorra_do_quintal)
	var botao_estante_de_sapato_do_ponto := Button.new()
	botao_estante_de_sapato_do_ponto.text = "Estante de sapato do ponto (R$ %d) — cada visita rende +R$11 a estante de sapato do ponto expunha a novidade da semana em pé de vitrine e a visita que provava o sapato da estante saía com a caixa na mão e cada visita rendia prata" % EstanteDeSapatoDoPonto.PRECO_sapato
	botao_estante_de_sapato_do_ponto.disabled = EstanteDeSapatoDoPonto.comprada or Grana.grana < EstanteDeSapatoDoPonto.PRECO_sapato
	botao_estante_de_sapato_do_ponto.pressed.connect(func() -> void:
		EstanteDeSapatoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_estante_de_sapato_do_ponto)
	var botao_tripe_de_violao_do_bar := Button.new()
	botao_tripe_de_violao_do_bar.text = "Tripé de violão do bar (R$ %d) — cada visita rende +R$11 o tripé de violão do bar esperava a roda de samba da sexta e a visita que pegava o violão do tripé virava a noite em serenata e cada visita rendia prata" % TripéDeViolãoDoBar.PRECO_violao
	botao_tripe_de_violao_do_bar.disabled = TripéDeViolãoDoBar.comprada or Grana.grana < TripéDeViolãoDoBar.PRECO_violao
	botao_tripe_de_violao_do_bar.pressed.connect(func() -> void:
		TripéDeViolãoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_tripe_de_violao_do_bar)
	var botao_bicicleta_de_sorvete_da_esquina := Button.new()
	botao_bicicleta_de_sorvete_da_esquina.text = "Bicicleta de sorvete da esquina (R$ %d) — cada visita rende +R$11 a bicicleta de sorvete da esquina tocava o sininho da tarde e a visita que corria atrás da biciclete comprava a casquinha do recreio e cada visita rendia prata" % BicicletaDeSorveteDaEsquina.PRECO_sorvete
	botao_bicicleta_de_sorvete_da_esquina.disabled = BicicletaDeSorveteDaEsquina.comprada or Grana.grana < BicicletaDeSorveteDaEsquina.PRECO_sorvete
	botao_bicicleta_de_sorvete_da_esquina.pressed.connect(func() -> void:
		BicicletaDeSorveteDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_bicicleta_de_sorvete_da_esquina)
	var botao_rolha_de_cera_da_adega := Button.new()
	botao_rolha_de_cera_da_adega.text = "Rolha de cera da adega (R$ %d) — cada visita rende +R$11 a rolha de cera da adega selava a garrafa da reserva da casa e o fregues que quebrava o selo da cera provava o vinho da safra guardada e cada visita rendia prata" % RolhaDeCeraDaAdega.PRECO_cera
	botao_rolha_de_cera_da_adega.disabled = RolhaDeCeraDaAdega.comprada or Grana.grana < RolhaDeCeraDaAdega.PRECO_cera
	botao_rolha_de_cera_da_adega.pressed.connect(func() -> void:
		RolhaDeCeraDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_rolha_de_cera_da_adega)
	var botao_balanco_de_pneu_do_quintal := Button.new()
	botao_balanco_de_pneu_do_quintal.text = "Balanço de pneu do quintal (R$ %d) — cada visita rende +R$11 o balanço de pneu do quintal pendurava a diversão da molecada no galho da árvore e a visita que empurrava o balanço ficava pra ver a risada e cada visita rendia prata" % BalançoDePneuDoQuintal.PRECO_pneu
	botao_balanco_de_pneu_do_quintal.disabled = BalançoDePneuDoQuintal.comprada or Grana.grana < BalançoDePneuDoQuintal.PRECO_pneu
	botao_balanco_de_pneu_do_quintal.pressed.connect(func() -> void:
		BalançoDePneuDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_balanco_de_pneu_do_quintal)
	var botao_tabela_de_precos_do_ponto := Button.new()
	botao_tabela_de_precos_do_ponto.text = "Tabela de preços do ponto (R$ %d) — cada visita rende +R$11 a tabela de preços do ponto esclarecia o valor de cada mercadoria da casa e a visita que lia a tabela fechava a compra sem tatear o troco e cada visita rendia prata" % TabelaDePreçosDoPonto.PRECO_precos
	botao_tabela_de_precos_do_ponto.disabled = TabelaDePreçosDoPonto.comprada or Grana.grana < TabelaDePreçosDoPonto.PRECO_precos
	botao_tabela_de_precos_do_ponto.pressed.connect(func() -> void:
		TabelaDePreçosDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_tabela_de_precos_do_ponto)
	var botao_pipoqueira_do_bar := Button.new()
	botao_pipoqueira_do_bar.text = "Pipoqueira do bar (R$ %d) — cada visita rende +R$11 a pipoqueira do bar estourava a pipoca do jogo de domingo e a visita que roubava a punhada da pipoqueira ficava pro segundo tempo e cada visita rendia prata" % PipoqueiraDoBar.PRECO_pipoca
	botao_pipoqueira_do_bar.disabled = PipoqueiraDoBar.comprada or Grana.grana < PipoqueiraDoBar.PRECO_pipoca
	botao_pipoqueira_do_bar.pressed.connect(func() -> void:
		PipoqueiraDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_pipoqueira_do_bar)
	var botao_banquinho_de_conversa_da_esquina := Button.new()
	botao_banquinho_de_conversa_da_esquina.text = "Banquinho de conversa da esquina (R$ %d) — cada visita rende +R$11 o banquinho de conversa da esquina recebia o causo da tarde na porta da padaria e a visita que sentava no banquinho demorava o dia inteiro e cada visita rendia prata" % BanquinhoDeConversaDaEsquina.PRECO_banquinho
	botao_banquinho_de_conversa_da_esquina.disabled = BanquinhoDeConversaDaEsquina.comprada or Grana.grana < BanquinhoDeConversaDaEsquina.PRECO_banquinho
	botao_banquinho_de_conversa_da_esquina.pressed.connect(func() -> void:
		BanquinhoDeConversaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_banquinho_de_conversa_da_esquina)
	var botao_chaleira_de_aluminio_da_adega := Button.new()
	botao_chaleira_de_aluminio_da_adega.text = "Chaleira de alumínio da adega (R$ %d) — cada visita rende +R$11 a chaleira de alumínio da adega apitava o chá da tarde do balcão e o fregues que ouvia o apito da chaleira pedia a dose com o chá e cada visita rendia prata" % ChaleiraDeAlumínioDaAdega.PRECO_chaleira
	botao_chaleira_de_aluminio_da_adega.disabled = ChaleiraDeAlumínioDaAdega.comprada or Grana.grana < ChaleiraDeAlumínioDaAdega.PRECO_chaleira
	botao_chaleira_de_aluminio_da_adega.pressed.connect(func() -> void:
		ChaleiraDeAlumínioDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_chaleira_de_aluminio_da_adega)
	var botao_pupunheira_do_quintal := Button.new()
	botao_pupunheira_do_quintal.text = "Pupunheira do quintal (R$ %d) — cada visita rende +R$11 a pupunheira do quintal dava o cacho do cozido de segunda e a visita que descascava a pupunha levava o panelão pro almoço da rua e cada visita rendia prata" % PupunheiraDoQuintal.PRECO_pupunha
	botao_pupunheira_do_quintal.disabled = PupunheiraDoQuintal.comprada or Grana.grana < PupunheiraDoQuintal.PRECO_pupunha
	botao_pupunheira_do_quintal.pressed.connect(func() -> void:
		PupunheiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pupunheira_do_quintal)
	var botao_gaveta_de_troco_do_ponto := Button.new()
	botao_gaveta_de_troco_do_ponto.text = "Gaveta de troco do ponto (R$ %d) — cada visita rende +R$11 a gaveta de troco do ponto guardava a moeda do dia de feira e a visita que ouvia a gaveta abrir fechava a compra na hora e cada visita rendia prata" % GavetaDeTrocoDoPonto.PRECO_gaveta
	botao_gaveta_de_troco_do_ponto.disabled = GavetaDeTrocoDoPonto.comprada or Grana.grana < GavetaDeTrocoDoPonto.PRECO_gaveta
	botao_gaveta_de_troco_do_ponto.pressed.connect(func() -> void:
		GavetaDeTrocoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_gaveta_de_troco_do_ponto)
	var botao_copo_americano_do_bar := Button.new()
	botao_copo_americano_do_bar.text = "Copo americano do bar (R$ %d) — cada visita rende +R$11 o copo americano do bar media a rodada da mesa de baralho e a visita que brinda no copo americano pedia a segunda rodada da casa e cada visita rendia prata" % CopoAmericanoDoBar.PRECO_copo
	botao_copo_americano_do_bar.disabled = CopoAmericanoDoBar.comprada or Grana.grana < CopoAmericanoDoBar.PRECO_copo
	botao_copo_americano_do_bar.pressed.connect(func() -> void:
		CopoAmericanoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_copo_americano_do_bar)
	var botao_carroca_de_feira_da_esquina := Button.new()
	botao_carroca_de_feira_da_esquina.text = "Carroça de feira da esquina (R$ %d) — cada visita rende +R$11 a carroça de feira da esquina descia o morro cheia de verdura e a visita que comprava da carroça garantia o molho do domingo e cada visita rendia prata" % CarroçaDeFeiraDaEsquina.PRECO_carroca
	botao_carroca_de_feira_da_esquina.disabled = CarroçaDeFeiraDaEsquina.comprada or Grana.grana < CarroçaDeFeiraDaEsquina.PRECO_carroca
	botao_carroca_de_feira_da_esquina.pressed.connect(func() -> void:
		CarroçaDeFeiraDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_carroca_de_feira_da_esquina)
	var botao_estante_de_garrafa_da_adega := Button.new()
	botao_estante_de_garrafa_da_adega.text = "Estante de garrafa da adega (R$ %d) — cada visita rende +R$11 a estante de garrafa da adega enfileirava o vinho da casa deitado na prateleira e o fregues que escolhia da estante levava a garrafa da safra boa e cada visita rendia prata" % EstanteDeGarrafaDaAdega.PRECO_estantegarrafa
	botao_estante_de_garrafa_da_adega.disabled = EstanteDeGarrafaDaAdega.comprada or Grana.grana < EstanteDeGarrafaDaAdega.PRECO_estantegarrafa
	botao_estante_de_garrafa_da_adega.pressed.connect(func() -> void:
		EstanteDeGarrafaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_estante_de_garrafa_da_adega)
	var botao_pe_de_graviola_do_quintal := Button.new()
	botao_pe_de_graviola_do_quintal.text = "Pé de graviola do quintal (R$ %d) — cada visita rende +R$11 o pé de graviola do quintal pendurava o fruto pesado da sombra e a visita que colhia a graviola levava o suco da tarde gelado e cada visita rendia prata" % PéDeGraviolaDoQuintal.PRECO_graviola
	botao_pe_de_graviola_do_quintal.disabled = PéDeGraviolaDoQuintal.comprada or Grana.grana < PéDeGraviolaDoQuintal.PRECO_graviola
	botao_pe_de_graviola_do_quintal.pressed.connect(func() -> void:
		PéDeGraviolaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pe_de_graviola_do_quintal)
	var botao_cesta_de_compras_do_ponto := Button.new()
	botao_cesta_de_compras_do_ponto.text = "Cesta de compras do ponto (R$ %d) — cada visita rende +R$11 a cesta de compras do ponto circulava de mão em mão na correria do sábado e a visita que enchia a cesta conferia a lista da dona de casa e cada visita rendia prata" % CestaDeComprasDoPonto.PRECO_cesta
	botao_cesta_de_compras_do_ponto.disabled = CestaDeComprasDoPonto.comprada or Grana.grana < CestaDeComprasDoPonto.PRECO_cesta
	botao_cesta_de_compras_do_ponto.pressed.connect(func() -> void:
		CestaDeComprasDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_cesta_de_compras_do_ponto)
	var botao_suporte_de_chaves_do_bar := Button.new()
	botao_suporte_de_chaves_do_bar.text = "Suporte de chaves do bar (R$ %d) — cada visita rende +R$11 o suporte de chaves do bar guardava a chave do depósito da cerveja e a visita que pedia a chave do freezer virava o sócio do estoque e cada visita rendia prata" % SuporteDeChavesDoBar.PRECO_chaves
	botao_suporte_de_chaves_do_bar.disabled = SuporteDeChavesDoBar.comprada or Grana.grana < SuporteDeChavesDoBar.PRECO_chaves
	botao_suporte_de_chaves_do_bar.pressed.connect(func() -> void:
		SuporteDeChavesDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_suporte_de_chaves_do_bar)
	var botao_carrinho_de_pipoca_da_esquina := Button.new()
	botao_carrinho_de_pipoca_da_esquina.text = "Carrinho de pipoca da esquina (R$ %d) — cada visita rende +R$11 o carrinho de pipoca da esquina estourava a pipoca do cinema da praça e a visita que comprava o saco do carrinho guardava o lugar da sessão e cada visita rendia prata" % CarrinhoDePipocaDaEsquina.PRECO_pipocaesquina
	botao_carrinho_de_pipoca_da_esquina.disabled = CarrinhoDePipocaDaEsquina.comprada or Grana.grana < CarrinhoDePipocaDaEsquina.PRECO_pipocaesquina
	botao_carrinho_de_pipoca_da_esquina.pressed.connect(func() -> void:
		CarrinhoDePipocaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_carrinho_de_pipoca_da_esquina)
	var botao_pegador_de_garrafa_da_adega := Button.new()
	botao_pegador_de_garrafa_da_adega.text = "Pegador de garrafa da adega (R$ %d) — cada visita rende +R$11 o pegador de garrafa da adega alcançava a garrafa do alto da prateleira e o fregues que via o pegador andando confiava na escolha do dono e cada visita rendia prata" % PegadorDeGarrafaDaAdega.PRECO_pegador
	botao_pegador_de_garrafa_da_adega.disabled = PegadorDeGarrafaDaAdega.comprada or Grana.grana < PegadorDeGarrafaDaAdega.PRECO_pegador
	botao_pegador_de_garrafa_da_adega.pressed.connect(func() -> void:
		PegadorDeGarrafaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_pegador_de_garrafa_da_adega)
	var botao_piso_de_tijolo_do_quintal := Button.new()
	botao_piso_de_tijolo_do_quintal.text = "Piso de tijolo do quintal (R$ %d) — cada visita rende +R$11 o piso de tijolo do quintal secava a roupa do varal no chão quente e a visita que andava descalço no tijolo sentia o calor da casa e cada visita rendia prata" % PisoDeTijoloDoQuintal.PRECO_tijolo
	botao_piso_de_tijolo_do_quintal.disabled = PisoDeTijoloDoQuintal.comprada or Grana.grana < PisoDeTijoloDoQuintal.PRECO_tijolo
	botao_piso_de_tijolo_do_quintal.pressed.connect(func() -> void:
		PisoDeTijoloDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_piso_de_tijolo_do_quintal)
	var botao_balanca_de_feira_do_ponto := Button.new()
	botao_balanca_de_feira_do_ponto.text = "Balança de feira do ponto (R$ %d) — cada visita rende +R$11 a balança de feira do ponto pesava o quilo do quiabo da manhã e a visita que via o ponteiro parado confiava na pesagem da casa e cada visita rendia prata" % BalançaDeFeiraDoPonto.PRECO_balanca
	botao_balanca_de_feira_do_ponto.disabled = BalançaDeFeiraDoPonto.comprada or Grana.grana < BalançaDeFeiraDoPonto.PRECO_balanca
	botao_balanca_de_feira_do_ponto.pressed.connect(func() -> void:
		BalançaDeFeiraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_balanca_de_feira_do_ponto)
	var botao_avental_do_bar := Button.new()
	botao_avental_do_bar.text = "Avental do bar (R$ %d) — cada visita rende +R$11 o avental do bar carregava a mancha da dose derramada do balcão e o fregues que via o avental sujo sabia que a noite foi boa e cada visita rendia prata" % AventalDoBar.PRECO_avental
	botao_avental_do_bar.disabled = AventalDoBar.comprada or Grana.grana < AventalDoBar.PRECO_avental
	botao_avental_do_bar.pressed.connect(func() -> void:
		AventalDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_avental_do_bar)
	var botao_fonte_de_agua_da_esquina := Button.new()
	botao_fonte_de_agua_da_esquina.text = "Fonte de água da esquina (R$ %d) — cada visita rende +R$11 a fonte de água da esquina refrescava o copo do canteiro da tarde e a visita que bebia da fonte ficava mais tempo na roda e cada visita rendia prata" % FonteDeAguaDaEsquina.PRECO_fonte
	botao_fonte_de_agua_da_esquina.disabled = FonteDeAguaDaEsquina.comprada or Grana.grana < FonteDeAguaDaEsquina.PRECO_fonte
	botao_fonte_de_agua_da_esquina.pressed.connect(func() -> void:
		FonteDeAguaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_fonte_de_agua_da_esquina)
	var botao_doseiro_da_adega := Button.new()
	botao_doseiro_da_adega.text = "Doseiro da adega (R$ %d) — cada visita rende +R$11 o doseiro da adega marcava a dose cheia da cachaça do balcão e o fregues que via o doseiro transbordar pedia a rodada da casa e cada visita rendia prata" % DoseiroDaAdega.PRECO_doseiro
	botao_doseiro_da_adega.disabled = DoseiroDaAdega.comprada or Grana.grana < DoseiroDaAdega.PRECO_doseiro
	botao_doseiro_da_adega.pressed.connect(func() -> void:
		DoseiroDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_doseiro_da_adega)
	var botao_canteiro_de_tempero_do_quintal := Button.new()
	botao_canteiro_de_tempero_do_quintal.text = "Canteiro de tempero do quintal (R$ %d) — cada visita rende +R$11 o canteiro de tempero do quintal cheirava a cebolinha do cozido da tarde e a visita que apanhava o tempero levava o cheiro pro almoço e cada visita rendia prata" % CanteiroDeTemperoDoQuintal.PRECO_canteiro
	botao_canteiro_de_tempero_do_quintal.disabled = CanteiroDeTemperoDoQuintal.comprada or Grana.grana < CanteiroDeTemperoDoQuintal.PRECO_canteiro
	botao_canteiro_de_tempero_do_quintal.pressed.connect(func() -> void:
		CanteiroDeTemperoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_canteiro_de_tempero_do_quintal)
	var botao_geladeira_de_bebida_do_ponto := Button.new()
	botao_geladeira_de_bebida_do_ponto.text = "Geladeira de bebida do ponto (R$ %d) — cada visita rende +R$11 a geladeira de bebida do ponto cantava o motor da tarde cheia de refresco e a visita que abria a geladeira escolhia o refresco mais frio e cada visita rendia prata" % GeladeiraDeBebidaDoPonto.PRECO_geladeira
	botao_geladeira_de_bebida_do_ponto.disabled = GeladeiraDeBebidaDoPonto.comprada or Grana.grana < GeladeiraDeBebidaDoPonto.PRECO_geladeira
	botao_geladeira_de_bebida_do_ponto.pressed.connect(func() -> void:
		GeladeiraDeBebidaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_geladeira_de_bebida_do_ponto)
	var botao_quadro_de_recados_do_bar := Button.new()
	botao_quadro_de_recados_do_bar.text = "Quadro de recados do bar (R$ %d) — cada visita rende +R$11 o quadro de recados do bar guardava o bilhete do fregues que devia a dose de ontem e a visita que lia o quadro ria do recado antigo e cada visita rendia prata" % QuadroDeRecadosDoBar.PRECO_quadro
	botao_quadro_de_recados_do_bar.disabled = QuadroDeRecadosDoBar.comprada or Grana.grana < QuadroDeRecadosDoBar.PRECO_quadro
	botao_quadro_de_recados_do_bar.pressed.connect(func() -> void:
		QuadroDeRecadosDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_quadro_de_recados_do_bar)
	var botao_lata_de_lixo_da_esquina := Button.new()
	botao_lata_de_lixo_da_esquina.text = "Lata de lixo da esquina (R$ %d) — cada visita rende +R$11 a lata de lixo da esquina recebia a casca da laranja da vendedora da calçada e a visita que respeitava a lata ganhava o respeito da rua e cada visita rendia prata" % LataDeLixoDaEsquina.PRECO_lata
	botao_lata_de_lixo_da_esquina.disabled = LataDeLixoDaEsquina.comprada or Grana.grana < LataDeLixoDaEsquina.PRECO_lata
	botao_lata_de_lixo_da_esquina.pressed.connect(func() -> void:
		LataDeLixoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_lata_de_lixo_da_esquina)
	var botao_funil_da_adega := Button.new()
	botao_funil_da_adega.text = "Funil da adega (R$ %d) — cada visita rende +R$11 o funil da adega enchia a garrafa do vinho da casa sem derramar uma gota e o fregues que pedia o funil garantia a dose redonda e cada visita rendia prata" % FunilDaAdega.PRECO_funil
	botao_funil_da_adega.disabled = FunilDaAdega.comprada or Grana.grana < FunilDaAdega.PRECO_funil
	botao_funil_da_adega.pressed.connect(func() -> void:
		FunilDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_funil_da_adega)
	var botao_varanda_do_quintal := Button.new()
	botao_varanda_do_quintal.text = "Varanda do quintal (R$ %d) — cada visita rende +R$11 a varanda do quintal recebia a cadeira da conversa do fim de tarde e a visita que sentava na varanda via o bairro inteiro passar e cada visita rendia prata" % VarandaDoQuintal.PRECO_varanda
	botao_varanda_do_quintal.disabled = VarandaDoQuintal.comprada or Grana.grana < VarandaDoQuintal.PRECO_varanda
	botao_varanda_do_quintal.pressed.connect(func() -> void:
		VarandaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_varanda_do_quintal)
	var botao_caderneta_do_ponto := Button.new()
	botao_caderneta_do_ponto.text = "Caderneta do ponto (R$ %d) — cada visita rende +R$11 a caderneta do ponto anotava a fiado da vizinha da rua de cima e a visita que pagava a caderneta entrava de cabeça erguida no sábado e cada visita rendia prata" % CadernetaDoPonto.PRECO_caderneta
	botao_caderneta_do_ponto.disabled = CadernetaDoPonto.comprada or Grana.grana < CadernetaDoPonto.PRECO_caderneta
	botao_caderneta_do_ponto.pressed.connect(func() -> void:
		CadernetaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_caderneta_do_ponto)
	var botao_toalha_de_mesa_do_bar := Button.new()
	botao_toalha_de_mesa_do_bar.text = "Toalha de mesa do bar (R$ %d) — cada visita rende +R$11 a toalha de mesa do bar cobria a mesa do baralho da noite e a visita que jogava sobre a toalha respeitava a regra da casa e cada visita rendia prata" % ToalhaDeMesaDoBar.PRECO_toalha
	botao_toalha_de_mesa_do_bar.disabled = ToalhaDeMesaDoBar.comprada or Grana.grana < ToalhaDeMesaDoBar.PRECO_toalha
	botao_toalha_de_mesa_do_bar.pressed.connect(func() -> void:
		ToalhaDeMesaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_toalha_de_mesa_do_bar)
	var botao_banca_de_fruta_da_esquina := Button.new()
	botao_banca_de_fruta_da_esquina.text = "Banca de fruta da esquina (R$ %d) — cada visita rende +R$11 a banca de fruta da esquina empilhava a manga da safra na caixa do caminhão e a visita que escolhia na banca levava o doce da semana e cada visita rendia prata" % BancaDeFrutaDaEsquina.PRECO_banca
	botao_banca_de_fruta_da_esquina.disabled = BancaDeFrutaDaEsquina.comprada or Grana.grana < BancaDeFrutaDaEsquina.PRECO_banca
	botao_banca_de_fruta_da_esquina.pressed.connect(func() -> void:
		BancaDeFrutaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_banca_de_fruta_da_esquina)
	var botao_bandeja_da_adega := Button.new()
	botao_bandeja_da_adega.text = "Bandeja da adega (R$ %d) — cada visita rende +R$11 a bandeja da adega servia a dose dupla do fregues freguês do balcão e o fregues que recebia a bandeja cumprimentava a casa e cada visita rendia prata" % BandejaDaAdega.PRECO_bandeja
	botao_bandeja_da_adega.disabled = BandejaDaAdega.comprada or Grana.grana < BandejaDaAdega.PRECO_bandeja
	botao_bandeja_da_adega.pressed.connect(func() -> void:
		BandejaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_bandeja_da_adega)
	var botao_corda_de_roupa_do_quintal := Button.new()
	botao_corda_de_roupa_do_quintal.text = "Corda de roupa do quintal (R$ %d) — cada visita rende +R$11 a corda de roupa do quintal estendia a camisa do domingo entre os postes e a visita que via a roupa na corda sabia que a casa estava viva e cada visita rendia prata" % CordaDeRoupaDoQuintal.PRECO_corda
	botao_corda_de_roupa_do_quintal.disabled = CordaDeRoupaDoQuintal.comprada or Grana.grana < CordaDeRoupaDoQuintal.PRECO_corda
	botao_corda_de_roupa_do_quintal.pressed.connect(func() -> void:
		CordaDeRoupaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_corda_de_roupa_do_quintal)
	var botao_caixa_de_isopor_do_ponto := Button.new()
	botao_caixa_de_isopor_do_ponto.text = "Caixa de isopor do ponto (R$ %d) — cada visita rende +R$11 a caixa de isopor do ponto guardava o gelo do peixe da madrugada e a visita que comprava da caixa garantia o almoço de domingo e cada visita rendia prata" % CaixaDeIsoporDoPonto.PRECO_isopor
	botao_caixa_de_isopor_do_ponto.disabled = CaixaDeIsoporDoPonto.comprada or Grana.grana < CaixaDeIsoporDoPonto.PRECO_isopor
	botao_caixa_de_isopor_do_ponto.pressed.connect(func() -> void:
		CaixaDeIsoporDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_de_isopor_do_ponto)
	var botao_sineta_do_bar := Button.new()
	botao_sineta_do_bar.text = "Sineta do bar (R$ %d) — cada visita rende +R$11 a sineta do bar anunciava a última dose da madrugada e a visita que ouvia a sineta pedia a dose da despedida e cada visita rendia prata" % SinetaDoBar.PRECO_sineta
	botao_sineta_do_bar.disabled = SinetaDoBar.comprada or Grana.grana < SinetaDoBar.PRECO_sineta
	botao_sineta_do_bar.pressed.connect(func() -> void:
		SinetaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_sineta_do_bar)
	var botao_mesa_de_dama_da_esquina := Button.new()
	botao_mesa_de_dama_da_esquina.text = "Mesa de dama da esquina (R$ %d) — cada visita rende +R$11 a mesa de dama da esquina reunia o desafio da tarde na porta da barbearia e a visita que sentava na mesa da dama virava o rival da rua e cada visita rendia prata" % MesaDeDamaDaEsquina.PRECO_dama
	botao_mesa_de_dama_da_esquina.disabled = MesaDeDamaDaEsquina.comprada or Grana.grana < MesaDeDamaDaEsquina.PRECO_dama
	botao_mesa_de_dama_da_esquina.pressed.connect(func() -> void:
		MesaDeDamaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_mesa_de_dama_da_esquina)
	var botao_coador_da_adega := Button.new()
	botao_coador_da_adega.text = "Coador da adega (R$ %d) — cada visita rende +R$11 o coador da adega filtrava a cachaça do barril na garrafa do balcão e o fregues que via o coador trabalhar pedia a dose coada e cada visita rendia prata" % CoadorDaAdega.PRECO_coador
	botao_coador_da_adega.disabled = CoadorDaAdega.comprada or Grana.grana < CoadorDaAdega.PRECO_coador
	botao_coador_da_adega.pressed.connect(func() -> void:
		CoadorDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_coador_da_adega)
	var botao_balanco_do_quintal := Button.new()
	botao_balanco_do_quintal.text = "Balanço do quintal (R$ %d) — cada visita rende +R$11 o balanço do quintal embalava a criançada da tarde no galho da mangueira e a visita que empurrava o balanço lembrava da própria infância e cada visita rendia prata" % BalançoDoQuintal.PRECO_balanco
	botao_balanco_do_quintal.disabled = BalançoDoQuintal.comprada or Grana.grana < BalançoDoQuintal.PRECO_balanco
	botao_balanco_do_quintal.pressed.connect(func() -> void:
		BalançoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_balanco_do_quintal)
	var botao_vassoura_do_ponto := Button.new()
	botao_vassoura_do_ponto.text = "Vassoura do ponto (R$ %d) — cada visita rende +R$11 a vassoura do ponto varria a poeira da calçada antes da abertura e a visita que chegava cedo via a vassoura trabalhando e já entrava confiando e cada visita rendia prata" % VassouraDoPonto.PRECO_vassoura
	botao_vassoura_do_ponto.disabled = VassouraDoPonto.comprada or Grana.grana < VassouraDoPonto.PRECO_vassoura
	botao_vassoura_do_ponto.pressed.connect(func() -> void:
		VassouraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_vassoura_do_ponto)
	var botao_porta_copo_do_bar := Button.new()
	botao_porta_copo_do_bar.text = "Porta-copo do bar (R$ %d) — cada visita rende +R$11 o porta-copo do bar enfileirava o copo limpo de cabeça pra baixo no balcão e o fregues que pegava o copo do porta-copo sabia que a rodada era servida na hora e cada visita rendia prata" % PortaCopoDoBar.PRECO_portacopo
	botao_porta_copo_do_bar.disabled = PortaCopoDoBar.comprada or Grana.grana < PortaCopoDoBar.PRECO_portacopo
	botao_porta_copo_do_bar.pressed.connect(func() -> void:
		PortaCopoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_copo_do_bar)
	var botao_jornal_da_esquina := Button.new()
	botao_jornal_da_esquina.text = "Jornal da esquina (R$ %d) — cada visita rende +R$11 o jornal da esquina circulava de mão em mão na banca do coreto e a visita que lia o jornal na esquina comentava a manchete com a roda inteira e cada visita rendia prata" % JornalDaEsquina.PRECO_jornal
	botao_jornal_da_esquina.disabled = JornalDaEsquina.comprada or Grana.grana < JornalDaEsquina.PRECO_jornal
	botao_jornal_da_esquina.pressed.connect(func() -> void:
		JornalDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_jornal_da_esquina)
	var botao_garrafao_da_adega := Button.new()
	botao_garrafao_da_adega.text = "Garrafão da adega (R$ %d) — cada visita rende +R$11 o garrafão da adega guardava o vinho da casa de vinte litros no canto do balcão e o fregues que trazia o vasilhame enchia o garrafão por conta da casa e cada visita rendia prata" % GarrafãoDaAdega.PRECO_garrafao
	botao_garrafao_da_adega.disabled = GarrafãoDaAdega.comprada or Grana.grana < GarrafãoDaAdega.PRECO_garrafao
	botao_garrafao_da_adega.pressed.connect(func() -> void:
		GarrafãoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_garrafao_da_adega)
	var botao_forno_de_barro_do_quintal := Button.new()
	botao_forno_de_barro_do_quintal.text = "Forno de barro do quintal (R$ %d) — cada visita rende +R$11 o forno de barro do quintal assava o pão da manhã no fogo da lenha e a visita que acordava com o cheiro do forno ficava pro café da casa e cada visita rendia prata" % FornoDeBarroDoQuintal.PRECO_fornobarro
	botao_forno_de_barro_do_quintal.disabled = FornoDeBarroDoQuintal.comprada or Grana.grana < FornoDeBarroDoQuintal.PRECO_fornobarro
	botao_forno_de_barro_do_quintal.pressed.connect(func() -> void:
		FornoDeBarroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_forno_de_barro_do_quintal)
	var botao_saca_de_arroz_do_ponto := Button.new()
	botao_saca_de_arroz_do_ponto.text = "Saca de arroz do ponto (R$ %d) — cada visita rende +R$11 a saca de arroz do ponto esperava a semana de vendas empilhada no depósito e a visita que levava a saca inteira ganhava o desconto do mês e cada visita rendia prata" % SacaDeArrozDoPonto.PRECO_arroz
	botao_saca_de_arroz_do_ponto.disabled = SacaDeArrozDoPonto.comprada or Grana.grana < SacaDeArrozDoPonto.PRECO_arroz
	botao_saca_de_arroz_do_ponto.pressed.connect(func() -> void:
		SacaDeArrozDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_saca_de_arroz_do_ponto)
	var botao_fosforo_do_bar := Button.new()
	botao_fosforo_do_bar.text = "Fósforo do bar (R$ %d) — cada visita rende +R$11 o fósforo do bar acendia o cigarro da prosa no balcão e o fregues que riscava o fósforo da casa oferecia a primeira brasa da conversa e cada visita rendia prata" % FósforoDoBar.PRECO_fosforo
	botao_fosforo_do_bar.disabled = FósforoDoBar.comprada or Grana.grana < FósforoDoBar.PRECO_fosforo
	botao_fosforo_do_bar.pressed.connect(func() -> void:
		FósforoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_fosforo_do_bar)
	var botao_bandeirinha_da_esquina := Button.new()
	botao_bandeirinha_da_esquina.text = "Bandeirinha da esquina (R$ %d) — cada visita rende +R$11 a bandeirinha da esquina enfeitava o fio da festa de junho da rua e a visita que via a bandeirinha balançando já sabia que o arraiá chegou e cada visita rendia prata" % BandeirinhaDaEsquina.PRECO_bandeirinha
	botao_bandeirinha_da_esquina.disabled = BandeirinhaDaEsquina.comprada or Grana.grana < BandeirinhaDaEsquina.PRECO_bandeirinha
	botao_bandeirinha_da_esquina.pressed.connect(func() -> void:
		BandeirinhaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_bandeirinha_da_esquina)
	var botao_caneca_da_adega := Button.new()
	botao_caneca_da_adega.text = "Caneca da adega (R$ %d) — cada visita rende +R$11 a caneca da adega media a dose do freguês de sempre no balcão e o fregues que recebia a caneca cheia brindava com a dona da casa e cada visita rendia prata" % CanecaDaAdega.PRECO_caneca
	botao_caneca_da_adega.disabled = CanecaDaAdega.comprada or Grana.grana < CanecaDaAdega.PRECO_caneca
	botao_caneca_da_adega.pressed.connect(func() -> void:
		CanecaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_caneca_da_adega)
	var botao_poco_do_quintal := Button.new()
	botao_poco_do_quintal.text = "Poço do quintal (R$ %d) — cada visita rende +R$11 o poço do quintal dava a água gelada da rolda da tarde e a visita que puxava a corda do poço tomava o copo da água mais doce da rua e cada visita rendia prata" % PoçoDoQuintal.PRECO_poco
	botao_poco_do_quintal.disabled = PoçoDoQuintal.comprada or Grana.grana < PoçoDoQuintal.PRECO_poco
	botao_poco_do_quintal.pressed.connect(func() -> void:
		PoçoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_poco_do_quintal)
	var botao_esteira_do_ponto := Button.new()
	botao_esteira_do_ponto.text = "Esteira do ponto (R$ %d) — cada visita rende +R$11 a esteira do ponto estendia o tecido da barraca na porta da loja e a visita que via a esteira estendida já sabia que a novidade chegou e cada visita rendia prata" % EsteiraDoPonto.PRECO_esteira
	botao_esteira_do_ponto.disabled = EsteiraDoPonto.comprada or Grana.grana < EsteiraDoPonto.PRECO_esteira
	botao_esteira_do_ponto.pressed.connect(func() -> void:
		EsteiraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_esteira_do_ponto)
	var botao_bandeja_de_amendoim_do_bar := Button.new()
	botao_bandeja_de_amendoim_do_bar.text = "Bandeja de amendoim do bar (R$ %d) — cada visita rende +R$11 a bandeja de amendoim do bar abria a roda da mesa do meio-dia e a visita que descascava o amendoim da bandeja demorava a tarde inteira e cada visita rendia prata" % BandejaDeAmendoimDoBar.PRECO_amendoim
	botao_bandeja_de_amendoim_do_bar.disabled = BandejaDeAmendoimDoBar.comprada or Grana.grana < BandejaDeAmendoimDoBar.PRECO_amendoim
	botao_bandeja_de_amendoim_do_bar.pressed.connect(func() -> void:
		BandejaDeAmendoimDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_bandeja_de_amendoim_do_bar)
	var botao_poste_da_esquina := Button.new()
	botao_poste_da_esquina.text = "Poste da esquina (R$ %d) — cada visita rende +R$11 o poste da esquina segurava o fio da luz da calçada e a visita que encostava no poste da esquina marcava o ponto de encontro da rua e cada visita rendia prata" % PosteDaEsquina.PRECO_poste
	botao_poste_da_esquina.disabled = PosteDaEsquina.comprada or Grana.grana < PosteDaEsquina.PRECO_poste
	botao_poste_da_esquina.pressed.connect(func() -> void:
		PosteDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_poste_da_esquina)
	var botao_engradado_da_adega := Button.new()
	botao_engradado_da_adega.text = "Engradado da adega (R$ %d) — cada visita rende +R$11 o engradado da adega carregava a dúzia de garrafa cheia do depósito pro balcão e o fregues que pedia o engradado levava a semana inteira de dose e cada visita rendia prata" % EngradadoDaAdega.PRECO_engradado
	botao_engradado_da_adega.disabled = EngradadoDaAdega.comprada or Grana.grana < EngradadoDaAdega.PRECO_engradado
	botao_engradado_da_adega.pressed.connect(func() -> void:
		EngradadoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_engradado_da_adega)
	var botao_bica_do_quintal := Button.new()
	botao_bica_do_quintal.text = "Bica do quintal (R$ %d) — cada visita rende +R$11 a bica do quintal cantava a água da torneira na lata do cimento e a visita que lavava a mão na bica refrescava o dia quente da lavagem e cada visita rendia prata" % BicaDoQuintal.PRECO_bica
	botao_bica_do_quintal.disabled = BicaDoQuintal.comprada or Grana.grana < BicaDoQuintal.PRECO_bica
	botao_bica_do_quintal.pressed.connect(func() -> void:
		BicaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_bica_do_quintal)
	var botao_balcao_de_frios_do_ponto := Button.new()
	botao_balcao_de_frios_do_ponto.text = "Balcão de frios do ponto (R$ %d) — cada visita rende +R$11 o balcão de frios do ponto guardava o queijo e a presunto da vidraça gelada e a visita que pedia a fatia do balcão levava o lanche da merenda e cada visita rendia prata" % BalcãoDeFriosDoPonto.PRECO_frios
	botao_balcao_de_frios_do_ponto.disabled = BalcãoDeFriosDoPonto.comprada or Grana.grana < BalcãoDeFriosDoPonto.PRECO_frios
	botao_balcao_de_frios_do_ponto.pressed.connect(func() -> void:
		BalcãoDeFriosDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_balcao_de_frios_do_ponto)
	var botao_abajur_do_bar := Button.new()
	botao_abajur_do_bar.text = "Abajur do bar (R$ %d) — cada visita rende +R$11 o abajur do bar iluminava a mesa da última roda da noite e o fregues que sentava no canto do abajur pedia a dose da mesa iluminada e cada visita rendia prata" % AbajurDoBar.PRECO_abajur
	botao_abajur_do_bar.disabled = AbajurDoBar.comprada or Grana.grana < AbajurDoBar.PRECO_abajur
	botao_abajur_do_bar.pressed.connect(func() -> void:
		AbajurDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_abajur_do_bar)
	var botao_coreto_da_esquina := Button.new()
	botao_coreto_da_esquina.text = "Coreto da esquina (R$ %d) — cada visita rende +R$11 o coreto da esquina recebia o violeiro da festa da praça e a visita que ouvia o coreto tocar puxava a roda de samba da rua e cada visita rendia prata" % CoretoDaEsquina.PRECO_coreto
	botao_coreto_da_esquina.disabled = CoretoDaEsquina.comprada or Grana.grana < CoretoDaEsquina.PRECO_coreto
	botao_coreto_da_esquina.pressed.connect(func() -> void:
		CoretoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_coreto_da_esquina)
	var botao_garrafinha_da_adega := Button.new()
	botao_garrafinha_da_adega.text = "Garrafinha da adega (R$ %d) — cada visita rende +R$11 a garrafinha da adega media a dose de cortesia do balcão pro freguês novo e o fregues que provava a garrafinha voltava pela dose grande e cada visita rendia prata" % GarrafinhaDaAdega.PRECO_garrafinha
	botao_garrafinha_da_adega.disabled = GarrafinhaDaAdega.comprada or Grana.grana < GarrafinhaDaAdega.PRECO_garrafinha
	botao_garrafinha_da_adega.pressed.connect(func() -> void:
		GarrafinhaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_garrafinha_da_adega)
	var botao_escorregador_do_quintal := Button.new()
	botao_escorregador_do_quintal.text = "Escorregador do quintal (R$ %d) — cada visita rende +R$11 o escorregador do quintal reunia a gargalhada da criançada no sábado e a visita que empurrava o escorregador ficava pro lanche da tarde e cada visita rendia prata" % EscorregadorDoQuintal.PRECO_escorregador
	botao_escorregador_do_quintal.disabled = EscorregadorDoQuintal.comprada or Grana.grana < EscorregadorDoQuintal.PRECO_escorregador
	botao_escorregador_do_quintal.pressed.connect(func() -> void:
		EscorregadorDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_escorregador_do_quintal)
	var botao_etiqueta_do_ponto := Button.new()
	botao_etiqueta_do_ponto.text = "Etiqueta do ponto (R$ %d) — cada visita rende +R$11 a etiqueta do ponto marcava o preço do lápis na prateleira e a visita que lia a etiqueta conferia o troco na hora da compra e cada visita rendia prata" % EtiquetaDoPonto.PRECO_etiqueta
	botao_etiqueta_do_ponto.disabled = EtiquetaDoPonto.comprada or Grana.grana < EtiquetaDoPonto.PRECO_etiqueta
	botao_etiqueta_do_ponto.pressed.connect(func() -> void:
		EtiquetaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_etiqueta_do_ponto)
	var botao_guardanapo_de_pano_do_bar := Button.new()
	botao_guardanapo_de_pano_do_bar.text = "Guardanapo de pano do bar (R$ %d) — cada visita rende +R$11 o guardanapo de pano do bar embrulhava a fatia da torta da tarde e a visita que recebia o guardanapo de pano sabia que era freguês da casa e cada visita rendia prata" % GuardanapoDePanoDoBar.PRECO_pano
	botao_guardanapo_de_pano_do_bar.disabled = GuardanapoDePanoDoBar.comprada or Grana.grana < GuardanapoDePanoDoBar.PRECO_pano
	botao_guardanapo_de_pano_do_bar.pressed.connect(func() -> void:
		GuardanapoDePanoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_guardanapo_de_pano_do_bar)
	var botao_mureta_da_esquina := Button.new()
	botao_mureta_da_esquina.text = "Mureta da esquina (R$ %d) — cada visita rende +R$11 a mureta da esquina recebia o sentar da tarde no quebra-vento da calçada e a visita que sentava na mureta assistia o bairro passar e cada visita rendia prata" % MuretaDaEsquina.PRECO_mureta
	botao_mureta_da_esquina.disabled = MuretaDaEsquina.comprada or Grana.grana < MuretaDaEsquina.PRECO_mureta
	botao_mureta_da_esquina.pressed.connect(func() -> void:
		MuretaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_mureta_da_esquina)
	var botao_geladeira_da_adega := Button.new()
	botao_geladeira_da_adega.text = "Geladeira da adega (R$ %d) — cada visita rende +R$11 a geladeira da adega gelava o vinho branco do fim de tarde do balcão e o fregues que pedia o vinho da geladeira levava a garrafa estalando de fria e cada visita rendia prata" % GeladeiraDaAdega.PRECO_geladeira
	botao_geladeira_da_adega.disabled = GeladeiraDaAdega.comprada or Grana.grana < GeladeiraDaAdega.PRECO_geladeira
	botao_geladeira_da_adega.pressed.connect(func() -> void:
		GeladeiraDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_geladeira_da_adega)
	var botao_capim_do_quintal := Button.new()
	botao_capim_do_quintal.text = "Capim do quintal (R$ %d) — cada visita rende +R$11 o capim do quintal cobria o chão da beira do muro de verde e a visita que pisava o capim sentia o cheiro do campo no meio da rua e cada visita rendia prata" % CapimDoQuintal.PRECO_capim
	botao_capim_do_quintal.disabled = CapimDoQuintal.comprada or Grana.grana < CapimDoQuintal.PRECO_capim
	botao_capim_do_quintal.pressed.connect(func() -> void:
		CapimDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_capim_do_quintal)
	var botao_fardo_do_ponto := Button.new()
	botao_fardo_do_ponto.text = "Fardo do ponto (R$ %d) — cada visita rende +R$11 o fardo do ponto chegava do caminhão da distribuidora no fundo da loja e a visita que via o fardo abrir sabia que a mercadoria nova chegou e cada visita rendia prata" % FardoDoPonto.PRECO_fardo
	botao_fardo_do_ponto.disabled = FardoDoPonto.comprada or Grana.grana < FardoDoPonto.PRECO_fardo
	botao_fardo_do_ponto.pressed.connect(func() -> void:
		FardoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_fardo_do_ponto)
	var botao_palhinha_do_bar := Button.new()
	botao_palhinha_do_bar.text = "Palhinha do bar (R$ %d) — cada visita rende +R$11 a palhinha do bar tocava a valsa do provérbio do copo do refresco e o fregues que misturava a dose com a palhinha bebia devagar a tarde e cada visita rendia prata" % PalhinhaDoBar.PRECO_palhinha
	botao_palhinha_do_bar.disabled = PalhinhaDoBar.comprada or Grana.grana < PalhinhaDoBar.PRECO_palhinha
	botao_palhinha_do_bar.pressed.connect(func() -> void:
		PalhinhaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_palhinha_do_bar)
	var botao_semaforo_da_esquina := Button.new()
	botao_semaforo_da_esquina.text = "Semáforo da esquina (R$ %d) — cada visita rende +R$11 o semáforo da esquina dava o sinal do travessia do movimento da avenida e a visita que esperava o semáforo fechou a conversa no verde e cada visita rendia prata" % SemáforoDaEsquina.PRECO_semaforo
	botao_semaforo_da_esquina.disabled = SemáforoDaEsquina.comprada or Grana.grana < SemáforoDaEsquina.PRECO_semaforo
	botao_semaforo_da_esquina.pressed.connect(func() -> void:
		SemáforoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_semaforo_da_esquina)
	var botao_limao_da_adega := Button.new()
	botao_limao_da_adega.text = "Limão da adega (R$ %d) — cada visita rende +R$11 o limão da adega cortava a dose da caipirinha do balcão e o fregues que pedia o limão da casa garantia a rodada mais gelada e cada visita rendia prata" % LimãoDaAdega.PRECO_limao
	botao_limao_da_adega.disabled = LimãoDaAdega.comprada or Grana.grana < LimãoDaAdega.PRECO_limao
	botao_limao_da_adega.pressed.connect(func() -> void:
		LimãoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_limao_da_adega)
	var botao_cerquinha_do_quintal := Button.new()
	botao_cerquinha_do_quintal.text = "Cerquinha do quintal (R$ %d) — cada visita rende +R$11 a cerquinha do quintal cercava o canteiro da horta do fundo e a visita que olhava por cima da cerquinha pedia a mudinha da horta e cada visita rendia prata" % CerquinhaDoQuintal.PRECO_cerquinha
	botao_cerquinha_do_quintal.disabled = CerquinhaDoQuintal.comprada or Grana.grana < CerquinhaDoQuintal.PRECO_cerquinha
	botao_cerquinha_do_quintal.pressed.connect(func() -> void:
		CerquinhaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cerquinha_do_quintal)
	var botao_espelho_do_ponto := Button.new()
	botao_espelho_do_ponto.text = "Espelho do ponto (R$ %d) — cada visita rende +R$11 o espelho do ponto devolvia o chapéu do freguês da porta da loja e a visita que se olhava no espelho do ponto saia arrumado pra rua e cada visita rendia prata" % EspelhoDoPonto.PRECO_espelho
	botao_espelho_do_ponto.disabled = EspelhoDoPonto.comprada or Grana.grana < EspelhoDoPonto.PRECO_espelho
	botao_espelho_do_ponto.pressed.connect(func() -> void:
		EspelhoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_espelho_do_ponto)
	var botao_prateleira_do_bar := Button.new()
	botao_prateleira_do_bar.text = "Prateleira do bar (R$ %d) — cada visita rende +R$11 a prateleira do bar enfileirava a garrafa do rótulo antigo no fundo iluminado do balcão e o fregues que apontava na prateleira pedia a dose rara e cada visita rendia prata" % PrateleiraDoBar.PRECO_prateleira
	botao_prateleira_do_bar.disabled = PrateleiraDoBar.comprada or Grana.grana < PrateleiraDoBar.PRECO_prateleira
	botao_prateleira_do_bar.pressed.connect(func() -> void:
		PrateleiraDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_prateleira_do_bar)
	var botao_cruza_mastro_da_esquina := Button.new()
	botao_cruza_mastro_da_esquina.text = "Cruza-mastro da esquina (R$ %d) — cada visita rende +R$11 o cruza-mastro da esquina amarrava a corda da bandeira da festa da rua e a visita que dependurava o mastro garantia o dia da quermesse e cada visita rendia prata" % CruzaMastroDaEsquina.PRECO_cruzamastro
	botao_cruza_mastro_da_esquina.disabled = CruzaMastroDaEsquina.comprada or Grana.grana < CruzaMastroDaEsquina.PRECO_cruzamastro
	botao_cruza_mastro_da_esquina.pressed.connect(func() -> void:
		CruzaMastroDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_cruza_mastro_da_esquina)
	var botao_boca_da_adega := Button.new()
	botao_boca_da_adega.text = "Boca da adega (R$ %d) — cada visita rende +R$11 a boca da adega abria o barril da cerveja chopp do fim de semana e o fregues que via a boca do barril aberta pedia o chope da casa e cada visita rendia prata" % BocaDaAdega.PRECO_boca
	botao_boca_da_adega.disabled = BocaDaAdega.comprada or Grana.grana < BocaDaAdega.PRECO_boca
	botao_boca_da_adega.pressed.connect(func() -> void:
		BocaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_boca_da_adega)
	var botao_pe_de_jaca_do_quintal := Button.new()
	botao_pe_de_jaca_do_quintal.text = "Pé de jaca do quintal (R$ %d) — cada visita rende +R$11 o pé de jaca do quintal derrubava o fruto gigante da sombra do muro e a visita que ouvia a jaca cair corria pro doce da sobremesa e cada visita rendia prata" % PéDeJacaDoQuintal.PRECO_jaca
	botao_pe_de_jaca_do_quintal.disabled = PéDeJacaDoQuintal.comprada or Grana.grana < PéDeJacaDoQuintal.PRECO_jaca
	botao_pe_de_jaca_do_quintal.pressed.connect(func() -> void:
		PéDeJacaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pe_de_jaca_do_quintal)
	var botao_vidro_de_doce_do_ponto := Button.new()
	botao_vidro_de_doce_do_ponto.text = "Vidro de doce do ponto (R$ %d) — cada visita rende +R$11 o vidro de doce do ponto guardava a bala e a pirulito do balcão e a visita que apontava o vidro de doce comprava a guloseima da saída da escola e cada visita rendia prata" % VidroDeDoceDoPonto.PRECO_vidrodoce
	botao_vidro_de_doce_do_ponto.disabled = VidroDeDoceDoPonto.comprada or Grana.grana < VidroDeDoceDoPonto.PRECO_vidrodoce
	botao_vidro_de_doce_do_ponto.pressed.connect(func() -> void:
		VidroDeDoceDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_vidro_de_doce_do_ponto)
	var botao_abridor_de_garrafa_do_bar := Button.new()
	botao_abridor_de_garrafa_do_bar.text = "Abridor de garrafa do bar (R$ %d) — cada visita rende +R$11 o abridor de garrafa do bar pendurava na corda do balcão e o fregues que estalava a tampa no abridor pedia a primeira gelada da roda e cada visita rendia prata" % AbridorDeGarrafaDoBar.PRECO_abridor
	botao_abridor_de_garrafa_do_bar.disabled = AbridorDeGarrafaDoBar.comprada or Grana.grana < AbridorDeGarrafaDoBar.PRECO_abridor
	botao_abridor_de_garrafa_do_bar.pressed.connect(func() -> void:
		AbridorDeGarrafaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_abridor_de_garrafa_do_bar)
	var botao_parada_de_onibus_da_esquina := Button.new()
	botao_parada_de_onibus_da_esquina.text = "Parada de ônibus da esquina (R$ %d) — cada visita rende +R$11 a parada de ônibus da esquina reunia a espera da manhã do trabalho e a visita que esperava a parada dividia o café da lancheira e cada visita rendia prata" % ParadaDeÔnibusDaEsquina.PRECO_parada
	botao_parada_de_onibus_da_esquina.disabled = ParadaDeÔnibusDaEsquina.comprada or Grana.grana < ParadaDeÔnibusDaEsquina.PRECO_parada
	botao_parada_de_onibus_da_esquina.pressed.connect(func() -> void:
		ParadaDeÔnibusDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_parada_de_onibus_da_esquina)
	var botao_baralho_da_adega := Button.new()
	botao_baralho_da_adega.text = "Baralho da adega (R$ %d) — cada visita rende +R$11 o baralho da adega corria a mesa da trucoada do fim de tarde e o fregues que embaralhava o baralho da casa virava o zagueiro da dupla e cada visita rendia prata" % BaralhoDaAdega.PRECO_baralho
	botao_baralho_da_adega.disabled = BaralhoDaAdega.comprada or Grana.grana < BaralhoDaAdega.PRECO_baralho
	botao_baralho_da_adega.pressed.connect(func() -> void:
		BaralhoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_baralho_da_adega)
	var botao_lampiao_do_quintal := Button.new()
	botao_lampiao_do_quintal.text = "Lampião do quintal (R$ %d) — cada visita rende +R$11 o lampião do quintal iluminava a mesa da janta no fundo do terreno e a visita que sentava no brilho do lampião ficava até o querosente acabar e cada visita rendia prata" % LampiãoDoQuintal.PRECO_lampiao
	botao_lampiao_do_quintal.disabled = LampiãoDoQuintal.comprada or Grana.grana < LampiãoDoQuintal.PRECO_lampiao
	botao_lampiao_do_quintal.pressed.connect(func() -> void:
		LampiãoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_lampiao_do_quintal)
	var botao_sacola_do_ponto := Button.new()
	botao_sacola_do_ponto.text = "Sacola do ponto (R$ %d) — cada visita rende +R$11 a sacola do ponto embrulhava a compra da semana no papel do anúncio e a visita que levava a sacola do ponto saia com o pedido inteiro na mão e cada visita rendia prata" % SacolaDoPonto.PRECO_sacola
	botao_sacola_do_ponto.disabled = SacolaDoPonto.comprada or Grana.grana < SacolaDoPonto.PRECO_sacola
	botao_sacola_do_ponto.pressed.connect(func() -> void:
		SacolaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_sacola_do_ponto)
	var botao_mesinha_do_bar := Button.new()
	botao_mesinha_do_bar.text = "Mesinha do bar (R$ %d) — cada visita rende +R$11 a mesinha do bar pousava o copo da conversa na calçada em frente ao balcão e a visita que ocupava a mesinha virava o dono da calçada e cada visita rendia prata" % MesinhaDoBar.PRECO_mesinha
	botao_mesinha_do_bar.disabled = MesinhaDoBar.comprada or Grana.grana < MesinhaDoBar.PRECO_mesinha
	botao_mesinha_do_bar.pressed.connect(func() -> void:
		MesinhaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_mesinha_do_bar)
	var botao_guarita_da_esquina := Button.new()
	botao_guarita_da_esquina.text = "Guarita da esquina (R$ %d) — cada visita rende +R$11 a guarita da esquina abrigava o vigia da madrugada da rua e a visita que cumprimentava o vigia da guarita dormia sossegado e cada visita rendia prata" % GuaritaDaEsquina.PRECO_guarita
	botao_guarita_da_esquina.disabled = GuaritaDaEsquina.comprada or Grana.grana < GuaritaDaEsquina.PRECO_guarita
	botao_guarita_da_esquina.pressed.connect(func() -> void:
		GuaritaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_guarita_da_esquina)
	var botao_copo_medidor_da_adega := Button.new()
	botao_copo_medidor_da_adega.text = "Copo medidor da adega (R$ %d) — cada visita rende +R$11 o copo medidor da adega marcava a dose justa da venda a granel do balcão e o fregues que via o copo medidor encher confiava na medida da casa e cada visita rendia prata" % CopoMedidorDaAdega.PRECO_medidor
	botao_copo_medidor_da_adega.disabled = CopoMedidorDaAdega.comprada or Grana.grana < CopoMedidorDaAdega.PRECO_medidor
	botao_copo_medidor_da_adega.pressed.connect(func() -> void:
		CopoMedidorDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_copo_medidor_da_adega)
	var botao_pena_do_quintal := Button.new()
	botao_pena_do_quintal.text = "Pena do quintal (R$ %d) — cada visita rende +R$11 a pena do quintal voava do galinheiro pro tapete da varanda e a visita que achava a pena do quintal guardava o amuleto da sorte da casa e cada visita rendia prata" % PenaDoQuintal.PRECO_pena
	botao_pena_do_quintal.disabled = PenaDoQuintal.comprada or Grana.grana < PenaDoQuintal.PRECO_pena
	botao_pena_do_quintal.pressed.connect(func() -> void:
		PenaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pena_do_quintal)
	var botao_revista_do_ponto := Button.new()
	botao_revista_do_ponto.text = "Revista do ponto (R$ %d) — cada visita rende +R$11 a revista do ponto circulava a semana na banca da porta da loja e a visita que folheava a revista do ponto atrasava a compra no fofoca da capa e cada visita rendia prata" % RevistaDoPonto.PRECO_revista
	botao_revista_do_ponto.disabled = RevistaDoPonto.comprada or Grana.grana < RevistaDoPonto.PRECO_revista
	botao_revista_do_ponto.pressed.connect(func() -> void:
		RevistaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_revista_do_ponto)
	var botao_gelo_do_bar := Button.new()
	botao_gelo_do_bar.text = "Gelo do bar (R$ %d) — cada visita rende +R$11 o gelo do bar estalava no copo da dose da tarde e o fregues que pedia o gelo da casa garantia a rodada mais fria da rua e cada visita rendia prata" % GeloDoBar.PRECO_gelo
	botao_gelo_do_bar.disabled = GeloDoBar.comprada or Grana.grana < GeloDoBar.PRECO_gelo
	botao_gelo_do_bar.pressed.connect(func() -> void:
		GeloDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_gelo_do_bar)
	var botao_guarda_chuva_da_esquina := Button.new()
	botao_guarda_chuva_da_esquina.text = "Guarda-chuva da esquina (R$ %d) — cada visita rende +R$11 o guarda-chuva da esquina cobria a barraca do vendedor no aguaceiro da tarde e a visita que se abrigava no guarda-chuva comprava o grude da chuva e cada visita rendia prata" % GuardaChuvaDaEsquina.PRECO_guardachuva
	botao_guarda_chuva_da_esquina.disabled = GuardaChuvaDaEsquina.comprada or Grana.grana < GuardaChuvaDaEsquina.PRECO_guardachuva
	botao_guarda_chuva_da_esquina.pressed.connect(func() -> void:
		GuardaChuvaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_guarda_chuva_da_esquina)
	var botao_tampa_da_adega := Button.new()
	botao_tampa_da_adega.text = "Tampa da adega (R$ %d) — cada visita rende +R$11 a tampa da adega fechava o barril da dose da noite e o fregues que ouvia a tampa bater sabia que a rodada acabou por hoje e cada visita rendia prata" % TampaDaAdega.PRECO_tampa
	botao_tampa_da_adega.disabled = TampaDaAdega.comprada or Grana.grana < TampaDaAdega.PRECO_tampa
	botao_tampa_da_adega.pressed.connect(func() -> void:
		TampaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_tampa_da_adega)
	var botao_canaleta_do_quintal := Button.new()
	botao_canaleta_do_quintal.text = "Canaleta do quintal (R$ %d) — cada visita rende +R$11 a canaleta do quintal colhia a água da chuva do telhado pro balde da horta e a visita que via a canleta pingando sabia que a casa aproveitava tudo e cada visita rendia prata" % CanaletaDoQuintal.PRECO_canaleta
	botao_canaleta_do_quintal.disabled = CanaletaDoQuintal.comprada or Grana.grana < CanaletaDoQuintal.PRECO_canaleta
	botao_canaleta_do_quintal.pressed.connect(func() -> void:
		CanaletaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_canaleta_do_quintal)
	var botao_toldo_listrado_do_ponto := Button.new()
	botao_toldo_listrado_do_ponto.text = "Toldo listrado do ponto (R$ %d) — cada visita rende +R$11 o toldo listrado do ponto sombreava a vitrine no sol da hora do almoço e a visita que parava no toldo listrado do ponto olhava a vitrine com calma e cada visita rendia prata" % ToldoListradoDoPonto.PRECO_toldolistrado
	botao_toldo_listrado_do_ponto.disabled = ToldoListradoDoPonto.comprada or Grana.grana < ToldoListradoDoPonto.PRECO_toldolistrado
	botao_toldo_listrado_do_ponto.pressed.connect(func() -> void:
		ToldoListradoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_toldo_listrado_do_ponto)
	var botao_aperitivo_do_bar := Button.new()
	botao_aperitivo_do_bar.text = "Aperitivo do bar (R$ %d) — cada visita rende +R$11 o aperitivo do bar abria a conversa na tirinha da casa e o fregues que aceitava o aperitivo do bar ficava pra rodada inteira e cada visita rendia prata" % AperitivoDoBar.PRECO_aperitivo
	botao_aperitivo_do_bar.disabled = AperitivoDoBar.comprada or Grana.grana < AperitivoDoBar.PRECO_aperitivo
	botao_aperitivo_do_bar.pressed.connect(func() -> void:
		AperitivoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_aperitivo_do_bar)
	var botao_bueiro_da_esquina := Button.new()
	botao_bueiro_da_esquina.text = "Bueiro da esquina (R$ %d) — cada visita rende +R$11 o bueiro da esquina levava o aguaceiro da tarde sem alagar a calçada e a visita que passava pelo bueiro da esquina cruzava a rua de sapato seco e cada visita rendia prata" % BueiroDaEsquina.PRECO_bueiro
	botao_bueiro_da_esquina.disabled = BueiroDaEsquina.comprada or Grana.grana < BueiroDaEsquina.PRECO_bueiro
	botao_bueiro_da_esquina.pressed.connect(func() -> void:
		BueiroDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_bueiro_da_esquina)
	var botao_bojo_da_adega := Button.new()
	botao_bojo_da_adega.text = "Bojo da adega (R$ %d) — cada visita rende +R$11 o bojo da adega guardava o vinho da reserva no escuro da prateleira de baixo e o fregues que provava do bojo da adega pedia pra repetir a dose e cada visita rendia prata" % BojoDaAdega.PRECO_bojo
	botao_bojo_da_adega.disabled = BojoDaAdega.comprada or Grana.grana < BojoDaAdega.PRECO_bojo
	botao_bojo_da_adega.pressed.connect(func() -> void:
		BojoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_bojo_da_adega)
	var botao_cachimbo_do_quintal := Button.new()
	botao_cachimbo_do_quintal.text = "Cachimbo do quintal (R$ %d) — cada visita rende +R$11 o cachimbo do quintal descansava na mesinha da varanda depois do jantar e a visita que trazia o cachimbo do quintal ficava na prosa até tarde e cada visita rendia prata" % CachimboDoQuintal.PRECO_cachimbo
	botao_cachimbo_do_quintal.disabled = CachimboDoQuintal.comprada or Grana.grana < CachimboDoQuintal.PRECO_cachimbo
	botao_cachimbo_do_quintal.pressed.connect(func() -> void:
		CachimboDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cachimbo_do_quintal)
	var botao_sacolinha_do_ponto := Button.new()
	botao_sacolinha_do_ponto.text = "Sacolinha do ponto (R$ %d) — cada visita rende +R$11 a sacolinha do ponto carregava o troco do dia até o cofre do caixa e a visita que esperava a sacolinha do ponto conferia o recado na nota e cada visita rendia prata" % SacolinhaDoPonto.PRECO_sacolinha
	botao_sacolinha_do_ponto.disabled = SacolinhaDoPonto.comprada or Grana.grana < SacolinhaDoPonto.PRECO_sacolinha
	botao_sacolinha_do_ponto.pressed.connect(func() -> void:
		SacolinhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_sacolinha_do_ponto)
	var botao_escumadeira_do_bar := Button.new()
	botao_escumadeira_do_bar.text = "Escumadeira do bar (R$ %d) — cada visita rende +R$11 a escumadeira do bar tirava a espuma da fritura do balcão e o fregues que via a escumadeira do bar em ação pedia a porção de novo e cada visita rendia prata" % EscumadeiraDoBar.PRECO_escumadeira
	botao_escumadeira_do_bar.disabled = EscumadeiraDoBar.comprada or Grana.grana < EscumadeiraDoBar.PRECO_escumadeira
	botao_escumadeira_do_bar.pressed.connect(func() -> void:
		EscumadeiraDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_escumadeira_do_bar)
	var botao_canteiro_da_esquina := Button.new()
	botao_canteiro_da_esquina.text = "Canteiro da esquina (R$ %d) — cada visita rende +R$11 o canteiro da esquina florava na beira do passeio e a visita que sentava no canteiro da esquina levava o perfume da flor pra casa e cada visita rendia prata" % CanteiroDaEsquina.PRECO_canteiro
	botao_canteiro_da_esquina.disabled = CanteiroDaEsquina.comprada or Grana.grana < CanteiroDaEsquina.PRECO_canteiro
	botao_canteiro_da_esquina.pressed.connect(func() -> void:
		CanteiroDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_canteiro_da_esquina)
	var botao_moedor_da_adega := Button.new()
	botao_moedor_da_adega.text = "Moedor da adega (R$ %d) — cada visita rende +R$11 o moedor da adega ralava a canela da receita da casa na hora e o fregues que sentia o moedor da adega moer já sabia que a dose vinha caprichada e cada visita rendia prata" % MoedorDaAdega.PRECO_moedor
	botao_moedor_da_adega.disabled = MoedorDaAdega.comprada or Grana.grana < MoedorDaAdega.PRECO_moedor
	botao_moedor_da_adega.pressed.connect(func() -> void:
		MoedorDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_moedor_da_adega)
	var botao_palete_do_quintal := Button.new()
	botao_palete_do_quintal.text = "Palete do quintal (R$ %d) — cada visita rende +R$11 o palete do quintal virava banco da horta no fim de tarde e a visita que sentava no palete do quintal levava a semente da troca e cada visita rendia prata" % PaleteDoQuintal.PRECO_palete
	botao_palete_do_quintal.disabled = PaleteDoQuintal.comprada or Grana.grana < PaleteDoQuintal.PRECO_palete
	botao_palete_do_quintal.pressed.connect(func() -> void:
		PaleteDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_palete_do_quintal)
	var botao_pano_do_ponto := Button.new()
	botao_pano_do_ponto.text = "Pano do ponto (R$ %d) — cada visita rende +R$11 o pano do ponto limpava o vidro da vitrine na virada do dia e a visita que via o pano do ponto passar sabia que a loja abria impecável e cada visita rendia prata" % PanoDoPonto.PRECO_pano
	botao_pano_do_ponto.disabled = PanoDoPonto.comprada or Grana.grana < PanoDoPonto.PRECO_pano
	botao_pano_do_ponto.pressed.connect(func() -> void:
		PanoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_pano_do_ponto)
	var botao_tremoco_do_bar := Button.new()
	botao_tremoco_do_bar.text = "Tremoço do bar (R$ %d) — cada visita rende +R$11 o tremoço do bar temperava a tigela da mesa de bar e o fregues que descascava o tremoço do bar esticava a prosa da rodada e cada visita rendia prata" % TremocoDoBar.PRECO_tremoco
	botao_tremoco_do_bar.disabled = TremocoDoBar.comprada or Grana.grana < TremocoDoBar.PRECO_tremoco
	botao_tremoco_do_bar.pressed.connect(func() -> void:
		TremocoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_tremoco_do_bar)
	var botao_sarjeta_da_esquina := Button.new()
	botao_sarjeta_da_esquina.text = "Sarjeta da esquina (R$ %d) — cada visita rende +R$11 a sarjeta da esquina encaixava o meio-fio da calçada nova e a visita que pisava na sarjeta da esquina atravessava a rua no passo firme e cada visita rendia prata" % SarjetaDaEsquina.PRECO_sarjeta
	botao_sarjeta_da_esquina.disabled = SarjetaDaEsquina.comprada or Grana.grana < SarjetaDaEsquina.PRECO_sarjeta
	botao_sarjeta_da_esquina.pressed.connect(func() -> void:
		SarjetaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_sarjeta_da_esquina)
	var botao_bica_da_adega := Button.new()
	botao_bica_da_adega.text = "Bica da adega (R$ %d) — cada visita rende +R$11 a bica da adega vertia a dose do barril sem pingar no balcão e o fregues que via a bica da adega correr confiava na dose cheia e cada visita rendia prata" % BicaDaAdega.PRECO_bica
	botao_bica_da_adega.disabled = BicaDaAdega.comprada or Grana.grana < BicaDaAdega.PRECO_bica
	botao_bica_da_adega.pressed.connect(func() -> void:
		BicaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_bica_da_adega)
	var botao_jabuticaba_do_quintal := Button.new()
	botao_jabuticaba_do_quintal.text = "Jabuticaba do quintal (R$ %d) — cada visita rende +R$11 a jabuticaba do quintal amadurecia no pé junto ao muro e a visita que colhia a jabuticaba do quintal levava a fruta da casa no bolso e cada visita rendia prata" % JabuticabaDoQuintal.PRECO_jabuticaba
	botao_jabuticaba_do_quintal.disabled = JabuticabaDoQuintal.comprada or Grana.grana < JabuticabaDoQuintal.PRECO_jabuticaba
	botao_jabuticaba_do_quintal.pressed.connect(func() -> void:
		JabuticabaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_jabuticaba_do_quintal)
	var botao_rolo_do_ponto := Button.new()
	botao_rolo_do_ponto.text = "Rolo do ponto (R$ %d) — cada visita rende +R$11 o rolo do ponto imprimia a nota da compra atrás do balcão e a visita que esperava o rolo do ponto conferia o pedido na hora e cada visita rendia prata" % RoloDoPonto.PRECO_rolo
	botao_rolo_do_ponto.disabled = RoloDoPonto.comprada or Grana.grana < RoloDoPonto.PRECO_rolo
	botao_rolo_do_ponto.pressed.connect(func() -> void:
		RoloDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_rolo_do_ponto)
	var botao_petisco_do_bar := Button.new()
	botao_petisco_do_bar.text = "Petisco do bar (R$ %d) — cada visita rende +R$11 o petisco do bar chegava de graça com a primeira rodada e o fregues que provava o petisco do bar ficava pra segunda e cada visita rendia prata" % PetiscoDoBar.PRECO_petisco
	botao_petisco_do_bar.disabled = PetiscoDoBar.comprada or Grana.grana < PetiscoDoBar.PRECO_petisco
	botao_petisco_do_bar.pressed.connect(func() -> void:
		PetiscoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_petisco_do_bar)
	var botao_parada_da_esquina := Button.new()
	botao_parada_da_esquina.text = "Parada da esquina (R$ %d) — cada visita rende +R$11 a parada da esquina abrigava o ponto do ônibus da linha velha e a visita que esperava na parada da esquina rendia o papo da espera e cada visita rendia prata" % ParadaDaEsquina.PRECO_parada
	botao_parada_da_esquina.disabled = ParadaDaEsquina.comprada or Grana.grana < ParadaDaEsquina.PRECO_parada
	botao_parada_da_esquina.pressed.connect(func() -> void:
		ParadaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_parada_da_esquina)
	var botao_cuba_da_adega := Button.new()
	botao_cuba_da_adega.text = "Cuba da adega (R$ %d) — cada visita rende +R$11 a cuba da adega lavava o copo da dose no canto do balcão e o fregues que via a cuba da adega brilhar pedia o copo da casa e cada visita rendia prata" % CubaDaAdega.PRECO_cuba
	botao_cuba_da_adega.disabled = CubaDaAdega.comprada or Grana.grana < CubaDaAdega.PRECO_cuba
	botao_cuba_da_adega.pressed.connect(func() -> void:
		CubaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_cuba_da_adega)
	var botao_cacho_do_quintal := Button.new()
	botao_cacho_do_quintal.text = "Cacho do quintal (R$ %d) — cada visita rende +R$11 o cacho do quintal pendia da parreira sobre o banco da varanda e a visita que arrancava o cacho do quintal levava a uva da tarde e cada visita rendia prata" % CachoDoQuintal.PRECO_cacho
	botao_cacho_do_quintal.disabled = CachoDoQuintal.comprada or Grana.grana < CachoDoQuintal.PRECO_cacho
	botao_cacho_do_quintal.pressed.connect(func() -> void:
		CachoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cacho_do_quintal)
	var botao_moeda_do_ponto := Button.new()
	botao_moeda_do_ponto.text = "Moeda do ponto (R$ %d) — cada visita rende +R$11 a moeda do ponto girava na lata do troco atrás do balcão e a visita que ouvia a moeda do ponto cantar saía com o troco certo e cada visita rendia prata" % MoedaDoPonto.PRECO_moeda
	botao_moeda_do_ponto.disabled = MoedaDoPonto.comprada or Grana.grana < MoedaDoPonto.PRECO_moeda
	botao_moeda_do_ponto.pressed.connect(func() -> void:
		MoedaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_moeda_do_ponto)
	var botao_dedo_duro_do_bar := Button.new()
	botao_dedo_duro_do_bar.text = "Dedo-duro do bar (R$ %d) — cada visita rende +R$11 o dedo-duro do bar apontava a fofoca da rua do balcão e o fregues que comprava o dedo-duro do bar sabia a novidade antes de todos e cada visita rendia prata" % DedoDuroDoBar.PRECO_dedoduro
	botao_dedo_duro_do_bar.disabled = DedoDuroDoBar.comprada or Grana.grana < DedoDuroDoBar.PRECO_dedoduro
	botao_dedo_duro_do_bar.pressed.connect(func() -> void:
		DedoDuroDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_dedo_duro_do_bar)
	var botao_fio_da_esquina := Button.new()
	botao_fio_da_esquina.text = "Fio da esquina (R$ %d) — cada visita rende +R$11 o fio da esquina estendia a roupa lavada entre os postes e a visita que passava sob o fio da esquina sentia o cheiro de roupa limpa da rua e cada visita rendia prata" % FioDaEsquina.PRECO_fio
	botao_fio_da_esquina.disabled = FioDaEsquina.comprada or Grana.grana < FioDaEsquina.PRECO_fio
	botao_fio_da_esquina.pressed.connect(func() -> void:
		FioDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_fio_da_esquina)
	var botao_talon_da_adega := Button.new()
	botao_talon_da_adega.text = "Talão da adega (R$ %d) — cada visita rende +R$11 o talão da adega anotava a conta fiado do mês no bloquinho do balcão e o fregues que assava o talão da adega guardava o confete da dívida e cada visita rendia prata" % TalonDaAdega.PRECO_talon
	botao_talon_da_adega.disabled = TalonDaAdega.comprada or Grana.grana < TalonDaAdega.PRECO_talon
	botao_talon_da_adega.pressed.connect(func() -> void:
		TalonDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_talon_da_adega)
	var botao_moita_do_quintal := Button.new()
	botao_moita_do_quintal.text = "Moita do quintal (R$ %d) — cada visita rende +R$11 a moita do quintal escondia o ninho da sabiá perto do muro e a visita que achava a moita do quintal ganhava o segredo da casa e cada visita rendia prata" % MoitaDoQuintal.PRECO_moita
	botao_moita_do_quintal.disabled = MoitaDoQuintal.comprada or Grana.grana < MoitaDoQuintal.PRECO_moita
	botao_moita_do_quintal.pressed.connect(func() -> void:
		MoitaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_moita_do_quintal)
	var botao_vitrola_do_ponto := Button.new()
	botao_vitrola_do_ponto.text = "Vitrola do ponto (R$ %d) — cada visita rende +R$11 a vitrola do ponto tocava o disco da tarde na vitrine da loja e a visita que parava pra ouvir a vitrola do ponto ficava mais tempo na compra e cada visita rendia prata" % VitrolaDoPonto.PRECO_vitrola
	botao_vitrola_do_ponto.disabled = VitrolaDoPonto.comprada or Grana.grana < VitrolaDoPonto.PRECO_vitrola
	botao_vitrola_do_ponto.pressed.connect(func() -> void:
		VitrolaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_vitrola_do_ponto)
	var botao_samba_do_bar := Button.new()
	botao_samba_do_bar.text = "Samba do bar (R$ %d) — cada visita rende +R$11 o samba do bar arrebentava na caixa de som da calçada e o fregues que entrava no samba do bar puxava a roda até de madrugada e cada visita rendia prata" % SambaDoBar.PRECO_samba
	botao_samba_do_bar.disabled = SambaDoBar.comprada or Grana.grana < SambaDoBar.PRECO_samba
	botao_samba_do_bar.pressed.connect(func() -> void:
		SambaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_samba_do_bar)
	var botao_correio_da_esquina := Button.new()
	botao_correio_da_esquina.text = "Correio da esquina (R$ %d) — cada visita rende +R$11 o correio da esquina guardava a carta do ausente na gaveta da banca e a visita que perguntava do correio da esquina levava o recado da família e cada visita rendia prata" % CorreioDaEsquina.PRECO_correio
	botao_correio_da_esquina.disabled = CorreioDaEsquina.comprada or Grana.grana < CorreioDaEsquina.PRECO_correio
	botao_correio_da_esquina.pressed.connect(func() -> void:
		CorreioDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_correio_da_esquina)
	var botao_dose_da_adega := Button.new()
	botao_dose_da_adega.text = "Dose da adega (R$ %d) — cada visita rende +R$11 a dose da adega caía no copo grosso da casa e o fregues que brindava a dose da adega pagava a rodada do dia e cada visita rendia prata" % DoseDaAdega.PRECO_dose
	botao_dose_da_adega.disabled = DoseDaAdega.comprada or Grana.grana < DoseDaAdega.PRECO_dose
	botao_dose_da_adega.pressed.connect(func() -> void:
		DoseDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_dose_da_adega)
	var botao_manga_do_quintal := Button.new()
	botao_manga_do_quintal.text = "Manga do quintal (R$ %d) — cada visita rende +R$11 a manga do quintal caía do pé alto no toldo de lona da varanda e a visita que apanhava a manga do quintal levava a sobremesa da tarde e cada visita rendia prata" % MangaDoQuintal.PRECO_manga
	botao_manga_do_quintal.disabled = MangaDoQuintal.comprada or Grana.grana < MangaDoQuintal.PRECO_manga
	botao_manga_do_quintal.pressed.connect(func() -> void:
		MangaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_manga_do_quintal)
	var botao_toldo_dobrado_do_ponto := Button.new()
	botao_toldo_dobrado_do_ponto.text = "Toldo dobrado do ponto (R$ %d) — cada visita rende +R$11 o toldo dobrado do ponto guardava o fim de tarde fechado junto à porta e a visita que chegava com o toldo dobrado do ponto já sabia que a loja fechava e cada visita rendia prata" % ToldoDobradoDoPonto.PRECO_toldodobrado
	botao_toldo_dobrado_do_ponto.disabled = ToldoDobradoDoPonto.comprada or Grana.grana < ToldoDobradoDoPonto.PRECO_toldodobrado
	botao_toldo_dobrado_do_ponto.pressed.connect(func() -> void:
		ToldoDobradoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_toldo_dobrado_do_ponto)
	var botao_chope_do_bar := Button.new()
	botao_chope_do_bar.text = "Chope do bar (R$ %d) — cada visita rende +R$11 o chope do bar descia gelado da torneira da parede e o fregues que pedia o chope do bar levantava a rodada da noite e cada visita rendia prata" % ChopeDoBar.PRECO_chope
	botao_chope_do_bar.disabled = ChopeDoBar.comprada or Grana.grana < ChopeDoBar.PRECO_chope
	botao_chope_do_bar.pressed.connect(func() -> void:
		ChopeDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_chope_do_bar)
	var botao_giro_da_esquina := Button.new()
	botao_giro_da_esquina.text = "Giro da esquina (R$ %d) — cada visita rende +R$11 o giro da esquina era a volta que o guarda dava no quarteirão e a visita que via o giro da esquina chegando endireitava o papo e cada visita rendia prata" % GiroDaEsquina.PRECO_giro
	botao_giro_da_esquina.disabled = GiroDaEsquina.comprada or Grana.grana < GiroDaEsquina.PRECO_giro
	botao_giro_da_esquina.pressed.connect(func() -> void:
		GiroDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_giro_da_esquina)
	var botao_cortica_da_adega := Button.new()
	botao_cortica_da_adega.text = "Cortiça da adega (R$ %d) — cada visita rende +R$11 a cortiça da adega guardava o perfume do vinho na garrafa aberta e o fregues que sentia a cortiça da adega confirmava a bebida de verdade e cada visita rendia prata" % CorticaDaAdega.PRECO_cortica
	botao_cortica_da_adega.disabled = CorticaDaAdega.comprada or Grana.grana < CorticaDaAdega.PRECO_cortica
	botao_cortica_da_adega.pressed.connect(func() -> void:
		CorticaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_cortica_da_adega)
	var botao_coqueiro_do_quintal := Button.new()
	botao_coqueiro_do_quintal.text = "Coqueiro do quintal (R$ %d) — cada visita rende +R$11 o coqueiro do quintal dava a sombra alta no canto do terreno e a visita que estendia a rede no coqueiro do quintal não acordava mais cedo e cada visita rendia prata" % CoqueiroDoQuintal.PRECO_coqueiro
	botao_coqueiro_do_quintal.disabled = CoqueiroDoQuintal.comprada or Grana.grana < CoqueiroDoQuintal.PRECO_coqueiro
	botao_coqueiro_do_quintal.pressed.connect(func() -> void:
		CoqueiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_coqueiro_do_quintal)
	var botao_bilhete_do_ponto := Button.new()
	botao_bilhete_do_ponto.text = "Bilhete do ponto (R$ %d) — cada visita rende +R$11 o bilhete do ponto sorteava o brinde da semana na gaveta do caixa e a visita que tirava o bilhete do ponto saía com o prêmio da loja e cada visita rendia prata" % BilheteDoPonto.PRECO_bilhete
	botao_bilhete_do_ponto.disabled = BilheteDoPonto.comprada or Grana.grana < BilheteDoPonto.PRECO_bilhete
	botao_bilhete_do_ponto.pressed.connect(func() -> void:
		BilheteDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_bilhete_do_ponto)
	var botao_caneca_do_bar := Button.new()
	botao_caneca_do_bar.text = "Caneca do bar (R$ %d) — cada visita rende +R$11 a caneca do bar tinha o nome do fregues gravado no cabo e o dono da caneca do bar tinha a mesa garantida e cada visita rendia prata" % CanecaDoBar.PRECO_caneca
	botao_caneca_do_bar.disabled = CanecaDoBar.comprada or Grana.grana < CanecaDoBar.PRECO_caneca
	botao_caneca_do_bar.pressed.connect(func() -> void:
		CanecaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_caneca_do_bar)
	var botao_jogo_da_esquina := Button.new()
	botao_jogo_da_esquina.text = "Jogo da esquina (R$ %d) — cada visita rende +R$11 o jogo da esquina reunia a turma no banco da calçada e a visita que parava no jogo da esquina virava torcedor do time da rua e cada visita rendia prata" % JogoDaEsquina.PRECO_jogo
	botao_jogo_da_esquina.disabled = JogoDaEsquina.comprada or Grana.grana < JogoDaEsquina.PRECO_jogo
	botao_jogo_da_esquina.pressed.connect(func() -> void:
		JogoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_jogo_da_esquina)
	var botao_luneta_da_adega := Button.new()
	botao_luneta_da_adega.text = "Luneta da adega (R$ %d) — cada visita rende +R$11 a luneta da adega vigiava o estoque da prateleira alta do balcão e o fregues que via a luneta da adega girar sabia que chegada bebida nova e cada visita rendia prata" % LunetaDaAdega.PRECO_luneta
	botao_luneta_da_adega.disabled = LunetaDaAdega.comprada or Grana.grana < LunetaDaAdega.PRECO_luneta
	botao_luneta_da_adega.pressed.connect(func() -> void:
		LunetaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_luneta_da_adega)
	var botao_cercado_do_quintal := Button.new()
	botao_cercado_do_quintal.text = "Cercado do quintal (R$ %d) — cada visita rende +R$11 o cercado do quintal protegia a horta do bicho da noite e a visita que olhava o cercado do quintal elogiava o alface da casa e cada visita rendia prata" % CercadoDoQuintal.PRECO_cercado
	botao_cercado_do_quintal.disabled = CercadoDoQuintal.comprada or Grana.grana < CercadoDoQuintal.PRECO_cercado
	botao_cercado_do_quintal.pressed.connect(func() -> void:
		CercadoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cercado_do_quintal)
	var botao_vitrine_do_ponto := Button.new()
	botao_vitrine_do_ponto.text = "Vitrine do ponto (R$ %d) — cada visita rende +R$11 a vitrine do ponto mostrava a novidade da semana na vidraça da frente e a visita que parava na vitrine do ponto entrava pra conferir de perto e cada visita rendia prata" % VitrineDoPonto.PRECO_vitrine
	botao_vitrine_do_ponto.disabled = VitrineDoPonto.comprada or Grana.grana < VitrineDoPonto.PRECO_vitrine
	botao_vitrine_do_ponto.pressed.connect(func() -> void:
		VitrineDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_vitrine_do_ponto)
	var botao_dado_do_bar := Button.new()
	botao_dado_do_bar.text = "Dado do bar (R$ %d) — cada visita rende +R$11 o dado do bar decidia quem pagava a rodada no balcão de madeira e a visita que jogava o dado do bar apostava a vez da mesa e cada visita rendia prata" % DadoDoBar.PRECO_dado
	botao_dado_do_bar.disabled = DadoDoBar.comprada or Grana.grana < DadoDoBar.PRECO_dado
	botao_dado_do_bar.pressed.connect(func() -> void:
		DadoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_dado_do_bar)
	var botao_ladeira_da_esquina := Button.new()
	botao_ladeira_da_esquina.text = "Ladeira da esquina (R$ %d) — cada visita rende +R$11 a ladeira da esquina descia pro antigo mercado da cidade e a visita que rolava a ladeira da esquina de bicicleta chegava primeiro em tudo e cada visita rendia prata" % LadeiraDaEsquina.PRECO_ladeira
	botao_ladeira_da_esquina.disabled = LadeiraDaEsquina.comprada or Grana.grana < LadeiraDaEsquina.PRECO_ladeira
	botao_ladeira_da_esquina.pressed.connect(func() -> void:
		LadeiraDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_ladeira_da_esquina)
	var botao_prateleira_da_adega := Button.new()
	botao_prateleira_da_adega.text = "Prateleira da adega (R$ %d) — cada visita rende +R$11 a prateleira da adega exibia as garrafas raras de trás do balcão e o fregues que olhava a prateleira da adega pedia a história de cada rótulo e cada visita rendia prata" % PrateleiraDaAdega.PRECO_prateleira
	botao_prateleira_da_adega.disabled = PrateleiraDaAdega.comprada or Grana.grana < PrateleiraDaAdega.PRECO_prateleira
	botao_prateleira_da_adega.pressed.connect(func() -> void:
		PrateleiraDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_prateleira_da_adega)
	var botao_amoreira_do_quintal := Button.new()
	botao_amoreira_do_quintal.text = "Amoreira do quintal (R$ %d) — cada visita rende +R$11 a amoreira do quintal manchava a calçada de roxo no tempo da fruta e a visita que colhia a amoreira do quintal voltava pra casa lambendo os dedos e cada visita rendia prata" % AmoreiraDoQuintal.PRECO_amoreira
	botao_amoreira_do_quintal.disabled = AmoreiraDoQuintal.comprada or Grana.grana < AmoreiraDoQuintal.PRECO_amoreira
	botao_amoreira_do_quintal.pressed.connect(func() -> void:
		AmoreiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_amoreira_do_quintal)
	var botao_peseiro_do_ponto := Button.new()
	botao_peseiro_do_ponto.text = "Peseiro do ponto (R$ %d) — cada visita rende +R$11 o peseiro do ponto pesava o quilo justo da banca de frutas e a visita que confiava no peseiro do ponto voltava toda semana e cada visita rendia prata" % PeseiroDoPonto.PRECO_peseiro
	botao_peseiro_do_ponto.disabled = PeseiroDoPonto.comprada or Grana.grana < PeseiroDoPonto.PRECO_peseiro
	botao_peseiro_do_ponto.pressed.connect(func() -> void:
		PeseiroDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_peseiro_do_ponto)
	var botao_fosqueiro_do_bar := Button.new()
	botao_fosqueiro_do_bar.text = "Fósqueiro do bar (R$ %d) — cada visita rende +R$11 o fósqueiro do bar acendia o cigarro da prosa no balcão e o fregues que pedia o fogo do fósqueiro do bar puxava o assunto da noite e cada visita rendia prata" % FosqueiroDoBar.PRECO_fosqueiro
	botao_fosqueiro_do_bar.disabled = FosqueiroDoBar.comprada or Grana.grana < FosqueiroDoBar.PRECO_fosqueiro
	botao_fosqueiro_do_bar.pressed.connect(func() -> void:
		FosqueiroDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_fosqueiro_do_bar)
	var botao_muro_da_esquina := Button.new()
	botao_muro_da_esquina.text = "Muro da esquina (R$ %d) — cada visita rende +R$11 o muro da esquina guardava o recado pintado da turma e a visita que lia o muro da esquina ficava por dentro das novidades da rua e cada visita rendia prata" % MuroDaEsquina.PRECO_muro
	botao_muro_da_esquina.disabled = MuroDaEsquina.comprada or Grana.grana < MuroDaEsquina.PRECO_muro
	botao_muro_da_esquina.pressed.connect(func() -> void:
		MuroDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_muro_da_esquina)
	var botao_caixa_da_adega := Button.new()
	botao_caixa_da_adega.text = "Caixa da adega (R$ %d) — cada visita rende +R$11 a caixa da adega chegava lacrada do interior com o vinho da safra e o fregues que esperava a caixa da adega reservava a garrafa do domingo e cada visita rendia prata" % CaixaDaAdega.PRECO_caixa
	botao_caixa_da_adega.disabled = CaixaDaAdega.comprada or Grana.grana < CaixaDaAdega.PRECO_caixa
	botao_caixa_da_adega.pressed.connect(func() -> void:
		CaixaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_da_adega)
	var botao_cafuca_do_quintal := Button.new()
	botao_cafuca_do_quintal.text = "Cafuça do quintal (R$ %d) — cada visita rende +R$11 a cafuça do quintal abrigava as ferramentas do fim de semana e a visita que pedia emprestado da cafuça do quintal devolvia na segunda com café e cada visita rendia prata" % CafucaDoQuintal.PRECO_cafuca
	botao_cafuca_do_quintal.disabled = CafucaDoQuintal.comprada or Grana.grana < CafucaDoQuintal.PRECO_cafuca
	botao_cafuca_do_quintal.pressed.connect(func() -> void:
		CafucaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cafuca_do_quintal)
	var botao_toldo_branco_do_ponto := Button.new()
	botao_toldo_branco_do_ponto.text = "Toldo branco do ponto (R$ %d) — cada visita rende +R$11 o toldo branco do ponto enxergava de longe na curva da avenida e a visita que achava o toldo branco do ponto nunca mais esquecia o endereço e cada visita rendia prata" % ToldoBrancoDoPonto.PRECO_toldobranco
	botao_toldo_branco_do_ponto.disabled = ToldoBrancoDoPonto.comprada or Grana.grana < ToldoBrancoDoPonto.PRECO_toldobranco
	botao_toldo_branco_do_ponto.pressed.connect(func() -> void:
		ToldoBrancoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_toldo_branco_do_ponto)
	var botao_dose_dia_do_bar := Button.new()
	botao_dose_dia_do_bar.text = "Dose do dia do bar (R$ %d) — cada visita rende +R$11 a dose do dia do bar saía em promoção no lousa do balcão e o fregues que caçava a dose do dia do bar chegava antes do meio-dia e cada visita rendia prata" % DoseDiaDoBar.PRECO_dosedia
	botao_dose_dia_do_bar.disabled = DoseDiaDoBar.comprada or Grana.grana < DoseDiaDoBar.PRECO_dosedia
	botao_dose_dia_do_bar.pressed.connect(func() -> void:
		DoseDiaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_dose_dia_do_bar)
	var botao_curva_da_esquina := Button.new()
	botao_curva_da_esquina.text = "Curva da esquina (R$ %d) — cada visita rende +R$11 a curva da esquina exigia a buzina do carroço do leite e a visita que ouvia a curva da esquina acordava já sabendo a hora e cada visita rendia prata" % CurvaDaEsquina.PRECO_curva
	botao_curva_da_esquina.disabled = CurvaDaEsquina.comprada or Grana.grana < CurvaDaEsquina.PRECO_curva
	botao_curva_da_esquina.pressed.connect(func() -> void:
		CurvaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_curva_da_esquina)
	var botao_alambique_novo_da_adega := Button.new()
	botao_alambique_novo_da_adega.text = "Alambique novo da adega (R$ %d) — cada visita rende +R$11 o alambique novo da adega destilava a cachaça da safra no fundo do quintal da casa e o fregues que provava do alambique novo da adega pedia a garrafa inteira e cada visita rendia prata" % AlambiqueNovoDaAdega.PRECO_alambiquenovo
	botao_alambique_novo_da_adega.disabled = AlambiqueNovoDaAdega.comprada or Grana.grana < AlambiqueNovoDaAdega.PRECO_alambiquenovo
	botao_alambique_novo_da_adega.pressed.connect(func() -> void:
		AlambiqueNovoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_alambique_novo_da_adega)
	var botao_jambeiro_do_quintal := Button.new()
	botao_jambeiro_do_quintal.text = "Jambeiro do quintal (R$ %d) — cada visita rende +R$11 o jambeiro do quintal ruborizava o canteiro da cerca viva no verão e a visita que provava do jambeiro do quintal pedia a muda da fruta e cada visita rendia prata" % JambeiroDoQuintal.PRECO_jambeiro
	botao_jambeiro_do_quintal.disabled = JambeiroDoQuintal.comprada or Grana.grana < JambeiroDoQuintal.PRECO_jambeiro
	botao_jambeiro_do_quintal.pressed.connect(func() -> void:
		JambeiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_jambeiro_do_quintal)
	var botao_vitrola_de_moeda_do_ponto := Button.new()
	botao_vitrola_de_moeda_do_ponto.text = "Vitrola de moeda do ponto (R$ %d) — cada visita rende +R$11 a vitrola de moeda do ponto tocava a música do fregues no canto da loja e a visita que ponia a moeda na vitrola de moeda do ponto esperava a fila cantando e cada visita rendia prata" % VitrolaDeMoedaDoPonto.PRECO_vitrolamoeda
	botao_vitrola_de_moeda_do_ponto.disabled = VitrolaDeMoedaDoPonto.comprada or Grana.grana < VitrolaDeMoedaDoPonto.PRECO_vitrolamoeda
	botao_vitrola_de_moeda_do_ponto.pressed.connect(func() -> void:
		VitrolaDeMoedaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_vitrola_de_moeda_do_ponto)
	var botao_copo_longo_do_bar := Button.new()
	botao_copo_longo_do_bar.text = "Copo longo do bar (R$ %d) — cada visita rende +R$11 o copo longo do bar servia o refresco da tarde com duas rodadas de gelo e o fregues que pedia o copo longo do bar ficava até o sol se pôr e cada visita rendia prata" % CopoLongoDoBar.PRECO_copolongo
	botao_copo_longo_do_bar.disabled = CopoLongoDoBar.comprada or Grana.grana < CopoLongoDoBar.PRECO_copolongo
	botao_copo_longo_do_bar.pressed.connect(func() -> void:
		CopoLongoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_copo_longo_do_bar)
	var botao_poste_da_rodagem_da_esquina := Button.new()
	botao_poste_da_rodagem_da_esquina.text = "Poste da rodagem da esquina (R$ %d) — cada visita rende +R$11 o poste da rodagem da esquina marcava o ponto final da linha da noite e a visita que descia no poste da rodagem da esquina despedida da rodada e cada visita rendia prata" % PosteDaRodagemDaEsquina.PRECO_posterodagem
	botao_poste_da_rodagem_da_esquina.disabled = PosteDaRodagemDaEsquina.comprada or Grana.grana < PosteDaRodagemDaEsquina.PRECO_posterodagem
	botao_poste_da_rodagem_da_esquina.pressed.connect(func() -> void:
		PosteDaRodagemDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_poste_da_rodagem_da_esquina)
	var botao_rolha_de_arame_da_adega := Button.new()
	botao_rolha_de_arame_da_adega.text = "Rolha de arame da adega (R$ %d) — cada visita rende +R$11 a rolha de arame da adega selava o espumante da festa na prateleira do fundo e o fregues que arrancava a rolha de arame da adega abria o motivo do brinde e cada visita rendia prata" % RolhaDeArameDaAdega.PRECO_rolhaarame
	botao_rolha_de_arame_da_adega.disabled = RolhaDeArameDaAdega.comprada or Grana.grana < RolhaDeArameDaAdega.PRECO_rolhaarame
	botao_rolha_de_arame_da_adega.pressed.connect(func() -> void:
		RolhaDeArameDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_rolha_de_arame_da_adega)
	var botao_abacateiro_do_quintal := Button.new()
	botao_abacateiro_do_quintal.text = "Abacateiro do quintal (R$ %d) — cada visita rende +R$11 o abacateiro do quintal dava a fruta do creme no tempo da colheita e a visita que ganhava do abacateiro do quintal voltava com a vasilha emprestada e cada visita rendia prata" % AbacateiroDoQuintal.PRECO_abacateiro
	botao_abacateiro_do_quintal.disabled = AbacateiroDoQuintal.comprada or Grana.grana < AbacateiroDoQuintal.PRECO_abacateiro
	botao_abacateiro_do_quintal.pressed.connect(func() -> void:
		AbacateiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_abacateiro_do_quintal)
	var botao_toldo_de_lona_do_ponto := Button.new()
	botao_toldo_de_lona_do_ponto.text = "Toldo de lona do ponto (R$ %d) — cada visita rende +R$11 o toldo de lona do ponto estalava no vento da tarde da calçada e a visita que parava sob o toldo de lona do ponto descansava o saco da compra e cada visita rendia prata" % ToldoDeLonaDoPonto.PRECO_toldolona
	botao_toldo_de_lona_do_ponto.disabled = ToldoDeLonaDoPonto.comprada or Grana.grana < ToldoDeLonaDoPonto.PRECO_toldolona
	botao_toldo_de_lona_do_ponto.pressed.connect(func() -> void:
		ToldoDeLonaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_toldo_de_lona_do_ponto)
	var botao_chinelinho_do_bar := Button.new()
	botao_chinelinho_do_bar.text = "Chinelinho do bar (R$ %d) — cada visita rende +R$11 o chinelinho do bar esperava o fregues da casa na porta da cozinha e quem calçava o chinelinho do bar tinha cadeira cativa no balcão e cada visita rendia prata" % ChinelinhoDoBar.PRECO_chinelinho
	botao_chinelinho_do_bar.disabled = ChinelinhoDoBar.comprada or Grana.grana < ChinelinhoDoBar.PRECO_chinelinho
	botao_chinelinho_do_bar.pressed.connect(func() -> void:
		ChinelinhoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_chinelinho_do_bar)
	var botao_poste_da_sarjeta_da_esquina := Button.new()
	botao_poste_da_sarjeta_da_esquina.text = "Poste da sarjeta da esquina (R$ %d) — cada visita rende +R$11 o poste da sarjeta da esquina segurava a placa da rua torta da chuva e a visita que olhava o poste da sarjeta da esquina confirmava o endereço do recado e cada visita rendia prata" % PosteDaSarjetaDaEsquina.PRECO_postesarjeta
	botao_poste_da_sarjeta_da_esquina.disabled = PosteDaSarjetaDaEsquina.comprada or Grana.grana < PosteDaSarjetaDaEsquina.PRECO_postesarjeta
	botao_poste_da_sarjeta_da_esquina.pressed.connect(func() -> void:
		PosteDaSarjetaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_poste_da_sarjeta_da_esquina)
	var botao_rodo_da_adega := Button.new()
	botao_rodo_da_adega.text = "Rodo da adega (R$ %d) — cada visita rende +R$11 o rodo da adega limpava o piso do balcão depois da rodada e o fregues que via o rodo da adega passar sabia que a casa fechava em ponto e cada visita rendia prata" % RodoDaAdega.PRECO_rodo
	botao_rodo_da_adega.disabled = RodoDaAdega.comprada or Grana.grana < RodoDaAdega.PRECO_rodo
	botao_rodo_da_adega.pressed.connect(func() -> void:
		RodoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_rodo_da_adega)
	var botao_banquinho_da_varanda_do_quintal := Button.new()
	botao_banquinho_da_varanda_do_quintal.text = "Banquinho da varanda do quintal (R$ %d) — cada visita rende +R$11 o banquinho da varanda do quintal esperava o cafezinho das cinco e a visita que sentava no banquinho da varanda do quintal ficava até a serenata e cada visita rendia prata" % BanquinhoDaVarandaDoQuintal.PRECO_banquinhovaranda
	botao_banquinho_da_varanda_do_quintal.disabled = BanquinhoDaVarandaDoQuintal.comprada or Grana.grana < BanquinhoDaVarandaDoQuintal.PRECO_banquinhovaranda
	botao_banquinho_da_varanda_do_quintal.pressed.connect(func() -> void:
		BanquinhoDaVarandaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_banquinho_da_varanda_do_quintal)
	var botao_jornal_do_ponto := Button.new()
	botao_jornal_do_ponto.text = "Jornal do ponto (R$ %d) — cada visita rende +R$11 o jornal do ponto abria a conversa da fila na banca da entrada e a visita que folheava o jornal do ponto chegava sabendo o preço do café e cada visita rendia prata" % JornalDoPonto.PRECO_jornal
	botao_jornal_do_ponto.disabled = JornalDoPonto.comprada or Grana.grana < JornalDoPonto.PRECO_jornal
	botao_jornal_do_ponto.pressed.connect(func() -> void:
		JornalDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_jornal_do_ponto)
	var botao_guarda_sol_do_bar := Button.new()
	botao_guarda_sol_do_bar.text = "Guarda-sol do bar (R$ %d) — cada visita rende +R$11 o guarda-sol do bar sombreava a mesa da calçada no calor da tarde e o fregues que ocupava o guarda-sol do bar virava cliente da sombra e cada visita rendia prata" % GuardaSolDoBar.PRECO_guardasol
	botao_guarda_sol_do_bar.disabled = GuardaSolDoBar.comprada or Grana.grana < GuardaSolDoBar.PRECO_guardasol
	botao_guarda_sol_do_bar.pressed.connect(func() -> void:
		GuardaSolDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_guarda_sol_do_bar)
	var botao_chafariz_da_esquina := Button.new()
	botao_chafariz_da_esquina.text = "Chafariz da esquina (R$ %d) — cada visita rende +R$11 o chafariz da esquina refrescava o bairro no meio da praça pequena e a visita que mojava a mão no chafariz da esquina levava a água da história e cada visita rendia prata" % ChafarizDaEsquina.PRECO_chafariz
	botao_chafariz_da_esquina.disabled = ChafarizDaEsquina.comprada or Grana.grana < ChafarizDaEsquina.PRECO_chafariz
	botao_chafariz_da_esquina.pressed.connect(func() -> void:
		ChafarizDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_chafariz_da_esquina)
	var botao_tampa_de_lata_da_adega := Button.new()
	botao_tampa_de_lata_da_adega.text = "Tampa de lata da adega (R$ %d) — cada visita rende +R$11 a tampa de lata da adega fechava o galão da dose da semana e o fregues que ouvia a tampa de lata da adega bater já pedia o copo e cada visita rendia prata" % TampaDeLataDaAdega.PRECO_tampalata
	botao_tampa_de_lata_da_adega.disabled = TampaDeLataDaAdega.comprada or Grana.grana < TampaDeLataDaAdega.PRECO_tampalata
	botao_tampa_de_lata_da_adega.pressed.connect(func() -> void:
		TampaDeLataDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_tampa_de_lata_da_adega)
	var botao_lenha_do_quintal := Button.new()
	botao_lenha_do_quintal.text = "Lenha do quintal (R$ %d) — cada visita rende +R$11 a lenha do quintal esquentava a água do banho no fogão a lenha do fundo e a visita que sentia a lenha do quintal arder ficava pra o jantar e cada visita rendia prata" % LenhaDoQuintal.PRECO_lenha
	botao_lenha_do_quintal.disabled = LenhaDoQuintal.comprada or Grana.grana < LenhaDoQuintal.PRECO_lenha
	botao_lenha_do_quintal.pressed.connect(func() -> void:
		LenhaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_lenha_do_quintal)
	var botao_calendario_do_ponto := Button.new()
	botao_calendario_do_ponto.text = "Calendário do ponto (R$ %d) — cada visita rende +R$11 o calendário do ponto riscava os dias bons de venda atrás do balcão e a visita que via o calendário do ponto cheio de risquinho sabia que a loja ia bem e cada visita rendia prata" % CalendarioDoPonto.PRECO_calendario
	botao_calendario_do_ponto.disabled = CalendarioDoPonto.comprada or Grana.grana < CalendarioDoPonto.PRECO_calendario
	botao_calendario_do_ponto.pressed.connect(func() -> void:
		CalendarioDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_calendario_do_ponto)
	var botao_fosforinho_do_bar := Button.new()
	botao_fosforinho_do_bar.text = "Fosforinho do bar (R$ %d) — cada visita rende +R$11 o fosforinho do bar acendia de graça no pote do balcão e o fregues que pegava o fosforinho do bar devolvia o pote cheio no outro dia e cada visita rendia prata" % FosforinhoDoBar.PRECO_fosforinho
	botao_fosforinho_do_bar.disabled = FosforinhoDoBar.comprada or Grana.grana < FosforinhoDoBar.PRECO_fosforinho
	botao_fosforinho_do_bar.pressed.connect(func() -> void:
		FosforinhoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_fosforinho_do_bar)
	var botao_taxi_da_esquina := Button.new()
	botao_taxi_da_esquina.text = "Táxi da esquina (R$ %d) — cada visita rende +R$11 o táxi da esquina esperava a corrida da madrugada no posto do quarteirão e a visita que pegava o táxi da esquina chegava em casa sem medo e cada visita rendia prata" % TaxiDaEsquina.PRECO_taxi
	botao_taxi_da_esquina.disabled = TaxiDaEsquina.comprada or Grana.grana < TaxiDaEsquina.PRECO_taxi
	botao_taxi_da_esquina.pressed.connect(func() -> void:
		TaxiDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_taxi_da_esquina)
	var botao_torneira_nova_da_adega := Button.new()
	botao_torneira_nova_da_adega.text = "Torneira nova da adega (R$ %d) — cada visita rende +R$11 a torneira nova da adega vertia o vinho da casa sem vazar gota e o fregues que provava da torneira nova da adega elogiava a dose limpa e cada visita rendia prata" % TorneiraNovaDaAdega.PRECO_torneiranova
	botao_torneira_nova_da_adega.disabled = TorneiraNovaDaAdega.comprada or Grana.grana < TorneiraNovaDaAdega.PRECO_torneiranova
	botao_torneira_nova_da_adega.pressed.connect(func() -> void:
		TorneiraNovaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_torneira_nova_da_adega)
	var botao_gaiola_do_quintal := Button.new()
	botao_gaiola_do_quintal.text = "Gaiola do quintal (R$ %d) — cada visita rende +R$11 a gaiola do quintal abrigava o canário que acordava a rua e a visita que ouvia a gaiola do quintal cantar levava o dia mais leve e cada visita rendia prata" % GaiolaDoQuintal.PRECO_gaiola
	botao_gaiola_do_quintal.disabled = GaiolaDoQuintal.comprada or Grana.grana < GaiolaDoQuintal.PRECO_gaiola
	botao_gaiola_do_quintal.pressed.connect(func() -> void:
		GaiolaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_gaiola_do_quintal)
	var botao_estante_do_ponto := Button.new()
	botao_estante_do_ponto.text = "Estante do ponto (R$ %d) — cada visita rende +R$11 a estante do ponto organizava o estoque da semana no fundo da loja e a visita que pedia da estante do ponto recebia o pacote do fundo novo e cada visita rendia prata" % EstanteDoPonto.PRECO_estante
	botao_estante_do_ponto.disabled = EstanteDoPonto.comprada or Grana.grana < EstanteDoPonto.PRECO_estante
	botao_estante_do_ponto.pressed.connect(func() -> void:
		EstanteDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_estante_do_ponto)
	var botao_azulejo_do_bar := Button.new()
	botao_azulejo_do_bar.text = "Azulejo do bar (R$ %d) — cada visita rende +R$11 o azulejo do bar brilhava na parede do balcão com a cena da cidade antiga e o fregues que olhava o azulejo do bar via a rua de trinta anos atrás e cada visita rendia prata" % AzulejoDoBar.PRECO_azulejo
	botao_azulejo_do_bar.disabled = AzulejoDoBar.comprada or Grana.grana < AzulejoDoBar.PRECO_azulejo
	botao_azulejo_do_bar.pressed.connect(func() -> void:
		AzulejoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_azulejo_do_bar)
	var botao_pedra_da_esquina := Button.new()
	botao_pedra_da_esquina.text = "Pedra da esquina (R$ %d) — cada visita rende +R$11 a pedra da esquina servia de banco pra turma da tarde e a visita que sentava na pedra da esquina ficava sabendo da rua inteira e cada visita rendia prata" % PedraDaEsquina.PRECO_pedra
	botao_pedra_da_esquina.disabled = PedraDaEsquina.comprada or Grana.grana < PedraDaEsquina.PRECO_pedra
	botao_pedra_da_esquina.pressed.connect(func() -> void:
		PedraDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_pedra_da_esquina)
	var botao_bico_da_adega := Button.new()
	botao_bico_da_adega.text = "Bico da adega (R$ %d) — cada visita rende +R$11 o bico da adega dosava a pinga do teste do balcão e o fregues que provava do bico da adega aprovava a safra na hora e cada visita rendia prata" % BicoDaAdega.PRECO_bico
	botao_bico_da_adega.disabled = BicoDaAdega.comprada or Grana.grana < BicoDaAdega.PRECO_bico
	botao_bico_da_adega.pressed.connect(func() -> void:
		BicoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_bico_da_adega)
	var botao_galinha_do_quintal := Button.new()
	botao_galinha_do_quintal.text = "Galinha do quintal (R$ %d) — cada visita rende +R$11 a galinha do quintal botava o ovo do café da manhã no cisco do fundo e a visita que recolhia da galinha do quintal levava o ovo morno da sorte e cada visita rendia prata" % GalinhaDoQuintal.PRECO_galinha
	botao_galinha_do_quintal.disabled = GalinhaDoQuintal.comprada or Grana.grana < GalinhaDoQuintal.PRECO_galinha
	botao_galinha_do_quintal.pressed.connect(func() -> void:
		GalinhaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_galinha_do_quintal)
	var botao_relogio_do_ponto := Button.new()
	botao_relogio_do_ponto.text = "Relógio do ponto (R$ %d) — cada visita rende +R$11 o relógio do ponto marcava a hora do almoço na parede da loja e a visita que conferia o relógio do ponto voltava no mesmo horário no dia seguinte e cada visita rendia prata" % RelogioDoPonto.PRECO_relogio
	botao_relogio_do_ponto.disabled = RelogioDoPonto.comprada or Grana.grana < RelogioDoPonto.PRECO_relogio
	botao_relogio_do_ponto.pressed.connect(func() -> void:
		RelogioDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_relogio_do_ponto)
	var botao_comanda_do_bar := Button.new()
	botao_comanda_do_bar.text = "Comanda do bar (R$ %d) — cada visita rende +R$11 a comanda do bar anotava o pedido do fregues no papel picado do balcão e o fregues que assinava a comanda do bar voltava pra zerar a dívida na sexta e cada visita rendia prata" % ComandaDoBar.PRECO_comanda
	botao_comanda_do_bar.disabled = ComandaDoBar.comprada or Grana.grana < ComandaDoBar.PRECO_comanda
	botao_comanda_do_bar.pressed.connect(func() -> void:
		ComandaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_comanda_do_bar)
	var botao_totem_da_esquina := Button.new()
	botao_totem_da_esquina.text = "Totem da esquina (R$ %d) — cada visita rende +R$11 o totem da esquina apontava a rua certa pro forasteiro perdido e o forasteiro que lia o totem da esquina agradecia com uma moeda de sorte e cada visita rendia prata" % TotemDaEsquina.PRECO_totem
	botao_totem_da_esquina.disabled = TotemDaEsquina.comprada or Grana.grana < TotemDaEsquina.PRECO_totem
	botao_totem_da_esquina.pressed.connect(func() -> void:
		TotemDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_totem_da_esquina)
	var botao_pingadeira_da_adega := Button.new()
	botao_pingadeira_da_adega.text = "Pingadeira da adega (R$ %d) — cada visita rende +R$11 a pingadeira da adega enchia o copo do fregues gota a gota no balcão e o fregues que esperava a pingadeira da adega elogiava a dose caprichada e cada visita rendia prata" % PingadeiraDaAdega.PRECO_pingadeira
	botao_pingadeira_da_adega.disabled = PingadeiraDaAdega.comprada or Grana.grana < PingadeiraDaAdega.PRECO_pingadeira
	botao_pingadeira_da_adega.pressed.connect(func() -> void:
		PingadeiraDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_pingadeira_da_adega)
	var botao_cacimba_do_quintal := Button.new()
	botao_cacimba_do_quintal.text = "Cacimba do quintal (R$ %d) — cada visita rende +R$11 a cacimba do quintal guardava a água fresca do fundo do terreiro e a visita que tirava da cacimba do quintal levava o copo gelado de brinde e cada visita rendia prata" % CacimbaDoQuintal.PRECO_cacimba
	botao_cacimba_do_quintal.disabled = CacimbaDoQuintal.comprada or Grana.grana < CacimbaDoQuintal.PRECO_cacimba
	botao_cacimba_do_quintal.pressed.connect(func() -> void:
		CacimbaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cacimba_do_quintal)
	var botao_ventilador_do_ponto := Button.new()
	botao_ventilador_do_ponto.text = "Ventilador do ponto (R$ %d) — cada visita rende +R$11 o ventilador do ponto espalhava o ar na fila do caixa e a visita que esperava sob o ventilador do ponto ficava mais tempo olhando a vitrine e cada visita rendia prata" % VentiladorDoPonto.PRECO_ventilador
	botao_ventilador_do_ponto.disabled = VentiladorDoPonto.comprada or Grana.grana < VentiladorDoPonto.PRECO_ventilador
	botao_ventilador_do_ponto.pressed.connect(func() -> void:
		VentiladorDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_ventilador_do_ponto)
	var botao_cervejeira_do_bar := Button.new()
	botao_cervejeira_do_bar.text = "Cervejeira do bar (R$ %d) — cada visita rende +R$11 a cervejeira do bar guardava a cerveja trincando atrás do balcão e o fregues que pescava na cervejeira do bar voltava com a turma inteira no dia de calor e cada visita rendia prata" % CervejeiraDoBar.PRECO_cervejeira
	botao_cervejeira_do_bar.disabled = CervejeiraDoBar.comprada or Grana.grana < CervejeiraDoBar.PRECO_cervejeira
	botao_cervejeira_do_bar.pressed.connect(func() -> void:
		CervejeiraDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cervejeira_do_bar)
	var botao_balanco_da_esquina := Button.new()
	botao_balanco_da_esquina.text = "Balanço da esquina (R$ %d) — cada visita rende +R$11 o balanço da esquina pendurava no galho da árvore do quarteirão e a criança que rodava no balanço da esquina chamava a família toda pra rua e cada visita rendia prata" % BalancoDaEsquina.PRECO_balanco
	botao_balanco_da_esquina.disabled = BalancoDaEsquina.comprada or Grana.grana < BalancoDaEsquina.PRECO_balanco
	botao_balanco_da_esquina.pressed.connect(func() -> void:
		BalancoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_balanco_da_esquina)
	var botao_petisco_da_adega := Button.new()
	botao_petisco_da_adega.text = "Petisco da adega (R$ %d) — cada visita rende +R$11 o petisco da adega chegava junto da primeira rodada no balcão e o fregues que provava o petisco da adega pedia outra rodada na hora e cada visita rendia prata" % PetiscoDaAdega.PRECO_petisco
	botao_petisco_da_adega.disabled = PetiscoDaAdega.comprada or Grana.grana < PetiscoDaAdega.PRECO_petisco
	botao_petisco_da_adega.pressed.connect(func() -> void:
		PetiscoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_petisco_da_adega)
	var botao_rede_do_quintal := Button.new()
	botao_rede_do_quintal.text = "Rede do quintal (R$ %d) — cada visita rende +R$11 a rede do quintal descansava entre os pés da jabuticabeira no fundo e a visita que deitava na rede do quintal ficava a tarde toda na sombra e cada visita rendia prata" % RedeDoQuintal.PRECO_rede
	botao_rede_do_quintal.disabled = RedeDoQuintal.comprada or Grana.grana < RedeDoQuintal.PRECO_rede
	botao_rede_do_quintal.pressed.connect(func() -> void:
		RedeDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_rede_do_quintal)
	var botao_cortina_do_ponto := Button.new()
	botao_cortina_do_ponto.text = "Cortina do ponto (R$ %d) — cada visita rende +R$11 a cortina do ponto abria a vitrine logo cedo e a visita que via a cortina do ponto aberta entrava pra olhar as novidades e cada visita rendia prata" % CortinaDoPonto.PRECO_cortina
	botao_cortina_do_ponto.disabled = CortinaDoPonto.comprada or Grana.grana < CortinaDoPonto.PRECO_cortina
	botao_cortina_do_ponto.pressed.connect(func() -> void:
		CortinaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_cortina_do_ponto)
	var botao_coqueteleira_do_bar := Button.new()
	botao_coqueteleira_do_bar.text = "Coqueteleira do bar (R$ %d) — cada visita rende +R$11 a coqueteleira do bar girava o drinque da casa no balcão e o fregues que pedia a coqueteleira do bar brindava com o drinque da noite e cada visita rendia prata" % CoqueteleiraDoBar.PRECO_coqueteleira
	botao_coqueteleira_do_bar.disabled = CoqueteleiraDoBar.comprada or Grana.grana < CoqueteleiraDoBar.PRECO_coqueteleira
	botao_coqueteleira_do_bar.pressed.connect(func() -> void:
		CoqueteleiraDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_coqueteleira_do_bar)
	var botao_basquete_da_esquina := Button.new()
	botao_basquete_da_esquina.text = "Basquete da esquina (R$ %d) — cada visita rende +R$11 o basquete da esquina pendurava na parede do quarteirão e a criança que enterrava no basquete da esquina arrumava torcida na calçada e cada visita rendia prata" % BasqueteDaEsquina.PRECO_basquete
	botao_basquete_da_esquina.disabled = BasqueteDaEsquina.comprada or Grana.grana < BasqueteDaEsquina.PRECO_basquete
	botao_basquete_da_esquina.pressed.connect(func() -> void:
		BasqueteDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_basquete_da_esquina)
	var botao_porao_da_adega := Button.new()
	botao_porao_da_adega.text = "Porão da adega (R$ %d) — cada visita rende +R$11 o porão da adega guardava a reserva da casa na escada de baixo e o fregues que descia ao porão da adega saía com a garrafa rara e cada visita rendia prata" % PoraoDaAdega.PRECO_porao
	botao_porao_da_adega.disabled = PoraoDaAdega.comprada or Grana.grana < PoraoDaAdega.PRECO_porao
	botao_porao_da_adega.pressed.connect(func() -> void:
		PoraoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_porao_da_adega)
	var botao_composteira_do_quintal := Button.new()
	botao_composteira_do_quintal.text = "Composteira do quintal (R$ %d) — cada visita rende +R$11 a composteira do quintal transformava o resto da horta em adubo e a visita que cuidava da composteira do quintal levava mudas de presente e cada visita rendia prata" % ComposteiraDoQuintal.PRECO_composteira
	botao_composteira_do_quintal.disabled = ComposteiraDoQuintal.comprada or Grana.grana < ComposteiraDoQuintal.PRECO_composteira
	botao_composteira_do_quintal.pressed.connect(func() -> void:
		ComposteiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_composteira_do_quintal)
	var botao_capacho_do_ponto := Button.new()
	botao_capacho_do_ponto.text = "Capacho do ponto (R$ %d) — cada visita rende +R$11 o capacho do ponto recebia o cliente com o bom dia bordado na porta e a visita que pisava o capacho do ponto saía com o dia mais leve e cada visita rendia prata" % CapachoDoPonto.PRECO_capacho
	botao_capacho_do_ponto.disabled = CapachoDoPonto.comprada or Grana.grana < CapachoDoPonto.PRECO_capacho
	botao_capacho_do_ponto.pressed.connect(func() -> void:
		CapachoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_capacho_do_ponto)
	var botao_choppeira_do_bar := Button.new()
	botao_choppeira_do_bar.text = "Choppeira do bar (R$ %d) — cada visita rende +R$11 a choppeira do bar puxava o colarinho perfeito no balcão e o fregues que provava da choppeira do bar pedia a segunda antes de acabar a primeira e cada visita rendia prata" % ChoppeiraDoBar.PRECO_choppeira
	botao_choppeira_do_bar.disabled = ChoppeiraDoBar.comprada or Grana.grana < ChoppeiraDoBar.PRECO_choppeira
	botao_choppeira_do_bar.pressed.connect(func() -> void:
		ChoppeiraDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_choppeira_do_bar)
	var botao_pipoca_da_esquina := Button.new()
	botao_pipoca_da_esquina.text = "Pipoca da esquina (R$ %d) — cada visita rende +R$11 a pipoca da esquina estourava no carrinho da praça e a criança que comprava a pipoca da esquina ficava vendo o jogo até escurecer e cada visita rendia prata" % PipocaDaEsquina.PRECO_pipoca
	botao_pipoca_da_esquina.disabled = PipocaDaEsquina.comprada or Grana.grana < PipocaDaEsquina.PRECO_pipoca
	botao_pipoca_da_esquina.pressed.connect(func() -> void:
		PipocaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_pipoca_da_esquina)
	var botao_queijo_da_adega := Button.new()
	botao_queijo_da_adega.text = "Queijo da adega (R$ %d) — cada visita rende +R$11 o queijo da adega acompanhava o vinho na tábua do balcão e o fregues que provava o queijo da adega fechava a noite com a garrafa inteira e cada visita rendia prata" % QueijoDaAdega.PRECO_queijo
	botao_queijo_da_adega.disabled = QueijoDaAdega.comprada or Grana.grana < QueijoDaAdega.PRECO_queijo
	botao_queijo_da_adega.pressed.connect(func() -> void:
		QueijoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_queijo_da_adega)
	var botao_gato_do_quintal := Button.new()
	botao_gato_do_quintal.text = "Gato do quintal (R$ %d) — cada visita rende +R$11 o gato do quintal dormia esticado no muro do terreiro e a visita que fazia carinho no gato do quintal voltava só pra ver ele de novo e cada visita rendia prata" % GatoDoQuintal.PRECO_gato
	botao_gato_do_quintal.disabled = GatoDoQuintal.comprada or Grana.grana < GatoDoQuintal.PRECO_gato
	botao_gato_do_quintal.pressed.connect(func() -> void:
		GatoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_gato_do_quintal)
	var botao_brinde_do_ponto := Button.new()
	botao_brinde_do_ponto.text = "Brinde do ponto (R$ %d) — cada visita rende +R$11 o brinde do ponto saía de graça na compra da semana e a visita que ganhava o brinde do ponto voltava com a vizinha no outro dia e cada visita rendia prata" % BrindeDoPonto.PRECO_brinde
	botao_brinde_do_ponto.disabled = BrindeDoPonto.comprada or Grana.grana < BrindeDoPonto.PRECO_brinde
	botao_brinde_do_ponto.pressed.connect(func() -> void:
		BrindeDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_brinde_do_ponto)
	var botao_acaraje_do_bar := Button.new()
	botao_acaraje_do_bar.text = "Acarajé do bar (R$ %d) — cada visita rende +R$11 o acarajé do bar chegava quentinho da frigideira no balcão e o fregues que provava o acarajé do bar pedia o segundo com pimenta e cada visita rendia prata" % AcarajeDoBar.PRECO_acaraje
	botao_acaraje_do_bar.disabled = AcarajeDoBar.comprada or Grana.grana < AcarajeDoBar.PRECO_acaraje
	botao_acaraje_do_bar.pressed.connect(func() -> void:
		AcarajeDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_acaraje_do_bar)
	var botao_domino_da_esquina := Button.new()
	botao_domino_da_esquina.text = "Dominó da esquina (R$ %d) — cada visita rende +R$11 o dominó da esquina batia na mesa da praça toda tarde e a turma que jogava o dominó da esquina juntava plateia na calçada e cada visita rendia prata" % DominoDaEsquina.PRECO_domino
	botao_domino_da_esquina.disabled = DominoDaEsquina.comprada or Grana.grana < DominoDaEsquina.PRECO_domino
	botao_domino_da_esquina.pressed.connect(func() -> void:
		DominoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_domino_da_esquina)
	var botao_barrica_da_adega := Button.new()
	botao_barrica_da_adega.text = "Barrica da adega (R$ %d) — cada visita rende +R$11 a barrica da adega descansava o vinho da casa no canto do porão e o fregues que provava da barrica da adega elogiava o corpo do vinho e cada visita rendia prata" % BarricaDaAdega.PRECO_barrica
	botao_barrica_da_adega.disabled = BarricaDaAdega.comprada or Grana.grana < BarricaDaAdega.PRECO_barrica
	botao_barrica_da_adega.pressed.connect(func() -> void:
		BarricaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_barrica_da_adega)
	var botao_samambaia_do_quintal := Button.new()
	botao_samambaia_do_quintal.text = "Samambaia do quintal (R$ %d) — cada visita rende +R$11 a samambaia do quintal enfeitava a parede verde do fundo e a visita que regava a samambaia do quintal tirava foto pra lembrar e cada visita rendia prata" % SamambaiaDoQuintal.PRECO_samambaia
	botao_samambaia_do_quintal.disabled = SamambaiaDoQuintal.comprada or Grana.grana < SamambaiaDoQuintal.PRECO_samambaia
	botao_samambaia_do_quintal.pressed.connect(func() -> void:
		SamambaiaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_samambaia_do_quintal)
	var botao_fita_do_ponto := Button.new()
	botao_fita_do_ponto.text = "Fita do ponto (R$ %d) — cada visita rende +R$11 a fita do ponto embrulhava o presente do fregues na esteira do balcão e a visita que levava a fita do ponto voltava no aniversário do filho e cada visita rendia prata" % FitaDoPonto.PRECO_fita
	botao_fita_do_ponto.disabled = FitaDoPonto.comprada or Grana.grana < FitaDoPonto.PRECO_fita
	botao_fita_do_ponto.pressed.connect(func() -> void:
		FitaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_fita_do_ponto)
	var botao_luminaria_do_bar := Button.new()
	botao_luminaria_do_bar.text = "Luminária do bar (R$ %d) — cada visita rende +R$11 a luminária do bar baixava a luz na mesa do canto e o fregues que escolhia a luminária do bar ficava a noite toda conversando e cada visita rendia prata" % LuminariaDoBar.PRECO_luminaria
	botao_luminaria_do_bar.disabled = LuminariaDoBar.comprada or Grana.grana < LuminariaDoBar.PRECO_luminaria
	botao_luminaria_do_bar.pressed.connect(func() -> void:
		LuminariaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_luminaria_do_bar)
	var botao_bola_da_esquina := Button.new()
	botao_bola_da_esquina.text = "Bola da esquina (R$ %d) — cada visita rende +R$11 a bola da esquina rolava na rua até o meio-dia e a molecada que corria atrás da bola da esquina chamava o quarteirão inteiro pro jogo e cada visita rendia prata" % BolaDaEsquina.PRECO_bola
	botao_bola_da_esquina.disabled = BolaDaEsquina.comprada or Grana.grana < BolaDaEsquina.PRECO_bola
	botao_bola_da_esquina.pressed.connect(func() -> void:
		BolaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_bola_da_esquina)
	var botao_azeitona_da_adega := Button.new()
	botao_azeitona_da_adega.text = "Azeitona da adega (R$ %d) — cada visita rende +R$11 a azeitona da adega chegava no potinho junto da dose e o fregues que beliscava a azeitona da adega alongava a conversa no balcão e cada visita rendia prata" % AzeitonaDaAdega.PRECO_azeitona
	botao_azeitona_da_adega.disabled = AzeitonaDaAdega.comprada or Grana.grana < AzeitonaDaAdega.PRECO_azeitona
	botao_azeitona_da_adega.pressed.connect(func() -> void:
		AzeitonaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_azeitona_da_adega)
	var botao_vaso_do_quintal := Button.new()
	botao_vaso_do_quintal.text = "Vaso do quintal (R$ %d) — cada visita rende +R$11 o vaso do quintal criava o manjericão da cozinha na janela e a visita que colhia do vaso do quintal levava o cheiro verde pro almoço e cada visita rendia prata" % VasoDoQuintal.PRECO_vaso
	botao_vaso_do_quintal.disabled = VasoDoQuintal.comprada or Grana.grana < VasoDoQuintal.PRECO_vaso
	botao_vaso_do_quintal.pressed.connect(func() -> void:
		VasoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_vaso_do_quintal)
	var botao_embalagem_do_ponto := Button.new()
	botao_embalagem_do_ponto.text = "Embalagem do ponto (R$ %d) — cada visita rende +R$11 a embalagem do ponto caprichava o papel de seda na caixa e a visita que saía com a embalagem do ponto já voltava com o presente do outro e cada visita rendia prata" % EmbalagemDoPonto.PRECO_embalagem
	botao_embalagem_do_ponto.disabled = EmbalagemDoPonto.comprada or Grana.grana < EmbalagemDoPonto.PRECO_embalagem
	botao_embalagem_do_ponto.pressed.connect(func() -> void:
		EmbalagemDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_embalagem_do_ponto)
	var botao_pastel_do_bar := Button.new()
	botao_pastel_do_bar.text = "Pastel do bar (R$ %d) — cada visita rende +R$11 o pastel do bar fritava crocante na hora no fundo do balcão e o fregues que mordia o pastel do bar pedia logo o par e cada visita rendia prata" % PastelDoBar.PRECO_pastel
	botao_pastel_do_bar.disabled = PastelDoBar.comprada or Grana.grana < PastelDoBar.PRECO_pastel
	botao_pastel_do_bar.pressed.connect(func() -> void:
		PastelDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_pastel_do_bar)
	var botao_papagaio_da_esquina := Button.new()
	botao_papagaio_da_esquina.text = "Papagaio da esquina (R$ %d) — cada visita rende +R$11 o papagaio da esquina repetia o recado da janela pro quarteirão e a visita que ouvia o papagaio da esquina ria e ficava mais tempo na rua e cada visita rendia prata" % PapagaioDaEsquina.PRECO_papagaio
	botao_papagaio_da_esquina.disabled = PapagaioDaEsquina.comprada or Grana.grana < PapagaioDaEsquina.PRECO_papagaio
	botao_papagaio_da_esquina.pressed.connect(func() -> void:
		PapagaioDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_papagaio_da_esquina)
	var botao_rapadura_da_adega := Button.new()
	botao_rapadura_da_adega.text = "Rapadura da adega (R$ %d) — cada visita rende +R$11 a rapadura da adega adoçava o cafezinho do balcão e o fregues que provava a rapadura da adega elogiava a lembrança do interior e cada visita rendia prata" % RapaduraDaAdega.PRECO_rapadura
	botao_rapadura_da_adega.disabled = RapaduraDaAdega.comprada or Grana.grana < RapaduraDaAdega.PRECO_rapadura
	botao_rapadura_da_adega.pressed.connect(func() -> void:
		RapaduraDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_rapadura_da_adega)
	var botao_banquinho_do_quintal := Button.new()
	botao_banquinho_do_quintal.text = "Banquinho do quintal (R$ %d) — cada visita rende +R$11 o banquinho do quintal descansava à sombra do cajueiro e a visita que sentava no banquinho do quintal não via a hora de voltar e cada visita rendia prata" % BanquinhoDoQuintal.PRECO_banquinho
	botao_banquinho_do_quintal.disabled = BanquinhoDoQuintal.comprada or Grana.grana < BanquinhoDoQuintal.PRECO_banquinho
	botao_banquinho_do_quintal.pressed.connect(func() -> void:
		BanquinhoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_banquinho_do_quintal)
	var botao_portinha_do_ponto := Button.new()
	botao_portinha_do_ponto.text = "Portinha do ponto (R$ %d) — cada visita rende +R$11 a portinha do ponto tocava a campainha antiga na entrada e a visita que abria a portinha do ponto era recebida pelo nome e cada visita rendia prata" % PortinhaDoPonto.PRECO_portinha
	botao_portinha_do_ponto.disabled = PortinhaDoPonto.comprada or Grana.grana < PortinhaDoPonto.PRECO_portinha
	botao_portinha_do_ponto.pressed.connect(func() -> void:
		PortinhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_portinha_do_ponto)
	var botao_canudo_do_bar := Button.new()
	botao_canudo_do_bar.text = "Canudo do bar (R$ %d) — cada visita rende +R$11 o canudo do bar sorteava a frase da semana dentro do copo e o fregues que puxava o canudo do bar mostrava a frase pra mesa e cada visita rendia prata" % CanudoDoBar.PRECO_canudo
	botao_canudo_do_bar.disabled = CanudoDoBar.comprada or Grana.grana < CanudoDoBar.PRECO_canudo
	botao_canudo_do_bar.pressed.connect(func() -> void:
		CanudoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_canudo_do_bar)
	var botao_corda_da_esquina := Button.new()
	botao_corda_da_esquina.text = "Corda da esquina (R$ %d) — cada visita rende +R$11 a corda da esquina girava na calçada na hora do recreio e a criança que saltava a corda da esquina juntava a molecada toda e cada visita rendia prata" % CordaDaEsquina.PRECO_corda
	botao_corda_da_esquina.disabled = CordaDaEsquina.comprada or Grana.grana < CordaDaEsquina.PRECO_corda
	botao_corda_da_esquina.pressed.connect(func() -> void:
		CordaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_corda_da_esquina)
	var botao_sardinha_da_adega := Button.new()
	botao_sardinha_da_adega.text = "Sardinha da adega (R$ %d) — cada visita rende +R$11 a sardinha da adega vinha na tábua com a dose da casa e o fregues que petiscava a sardinha da adega pedia mais pão pra molhar e cada visita rendia prata" % SardinhaDaAdega.PRECO_sardinha
	botao_sardinha_da_adega.disabled = SardinhaDaAdega.comprada or Grana.grana < SardinhaDaAdega.PRECO_sardinha
	botao_sardinha_da_adega.pressed.connect(func() -> void:
		SardinhaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_sardinha_da_adega)
	var botao_pinguela_do_quintal := Button.new()
	botao_pinguela_do_quintal.text = "Pinguela do quintal (R$ %d) — cada visita rende +R$11 a pinguela do quintal cruzava o canteiro no caminho do fundo e a visita que pisava na pinguela do quintal chegava na horta sem sujar o sapato e cada visita rendia prata" % PinguelaDoQuintal.PRECO_pinguela
	botao_pinguela_do_quintal.disabled = PinguelaDoQuintal.comprada or Grana.grana < PinguelaDoQuintal.PRECO_pinguela
	botao_pinguela_do_quintal.pressed.connect(func() -> void:
		PinguelaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pinguela_do_quintal)
	var botao_mapa_do_ponto := Button.new()
	botao_mapa_do_ponto.text = "Mapa do ponto (R$ %d) — cada visita rende +R$11 o mapa do ponto pendurava atrás do balcão com os borrões dos endereços e a visita que conferia o mapa do ponto saía com o endereço certo na mão e cada visita rendia prata" % MapaDoPonto.PRECO_mapa
	botao_mapa_do_ponto.disabled = MapaDoPonto.comprada or Grana.grana < MapaDoPonto.PRECO_mapa
	botao_mapa_do_ponto.pressed.connect(func() -> void:
		MapaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_mapa_do_ponto)
	var botao_batata_do_bar := Button.new()
	botao_batata_do_bar.text = "Batata do bar (R$ %d) — cada visita rende +R$11 a batata do bar saía fumaçando na cumbuca do centro e o fregues que beliscava a batata do bar pedia outra cumbuca pra mesa e cada visita rendia prata" % BatataDoBar.PRECO_batata
	botao_batata_do_bar.disabled = BatataDoBar.comprada or Grana.grana < BatataDoBar.PRECO_batata
	botao_batata_do_bar.pressed.connect(func() -> void:
		BatataDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_batata_do_bar)
	var botao_piao_da_esquina := Button.new()
	botao_piao_da_esquina.text = "Pião da esquina (R$ %d) — cada visita rende +R$11 o pião da esquina rodava na calçada com corda de berrante e a molecada que soltava o pião da esquina juntava roda na porta da casa e cada visita rendia prata" % PiaoDaEsquina.PRECO_piao
	botao_piao_da_esquina.disabled = PiaoDaEsquina.comprada or Grana.grana < PiaoDaEsquina.PRECO_piao
	botao_piao_da_esquina.pressed.connect(func() -> void:
		PiaoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_piao_da_esquina)
	var botao_linguica_da_adega := Button.new()
	botao_linguica_da_adega.text = "Linguiça da adega (R$ %d) — cada visita rende +R$11 a linguiça da adega assava na grelha da entrada e o fregues que provava a linguiça da adega pedia a dose da casa pra acompanhar e cada visita rendia prata" % LinguicaDaAdega.PRECO_linguica
	botao_linguica_da_adega.disabled = LinguicaDaAdega.comprada or Grana.grana < LinguicaDaAdega.PRECO_linguica
	botao_linguica_da_adega.pressed.connect(func() -> void:
		LinguicaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_linguica_da_adega)
	var botao_melancia_do_quintal := Button.new()
	botao_melancia_do_quintal.text = "Melancia do quintal (R$ %d) — cada visita rende +R$11 a melancia do quintal amadurecia no canteiro do fundo e a visita que colhia a melancia do quintal levava as fatias pra varanda e cada visita rendia prata" % MelanciaDoQuintal.PRECO_melancia
	botao_melancia_do_quintal.disabled = MelanciaDoQuintal.comprada or Grana.grana < MelanciaDoQuintal.PRECO_melancia
	botao_melancia_do_quintal.pressed.connect(func() -> void:
		MelanciaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_melancia_do_quintal)
	var botao_cabide_do_ponto := Button.new()
	botao_cabide_do_ponto.text = "Cabide do ponto (R$ %d) — cada visita rende +R$11 o cabide do ponto guardava o guarda-chuva do fregues na entrada e a visita que pendurava no cabide do ponto ficava à vontade pra olhar e cada visita rendia prata" % CabideDoPonto.PRECO_cabide
	botao_cabide_do_ponto.disabled = CabideDoPonto.comprada or Grana.grana < CabideDoPonto.PRECO_cabide
	botao_cabide_do_ponto.pressed.connect(func() -> void:
		CabideDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_cabide_do_ponto)
	var botao_guarana_do_bar := Button.new()
	botao_guarana_do_bar.text = "Guaraná do bar (R$ %d) — cada visita rende +R$11 o guaraná do bar estourava o bib no balcão da tarde e a molecada que pedia o guaraná do bar voltava da escola com a turma toda e cada visita rendia prata" % GuaranaDoBar.PRECO_guarana
	botao_guarana_do_bar.disabled = GuaranaDoBar.comprada or Grana.grana < GuaranaDoBar.PRECO_guarana
	botao_guarana_do_bar.pressed.connect(func() -> void:
		GuaranaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_guarana_do_bar)
	var botao_balao_da_esquina := Button.new()
	botao_balao_da_esquina.text = "Balão da esquina (R$ %d) — cada visita rende +R$11 o balão da esquina subia colorido no fim da tarde e a criança que soltava o balão da esquina arrancava olé do quarteirão e cada visita rendia prata" % BalaoDaEsquina.PRECO_balao
	botao_balao_da_esquina.disabled = BalaoDaEsquina.comprada or Grana.grana < BalaoDaEsquina.PRECO_balao
	botao_balao_da_esquina.pressed.connect(func() -> void:
		BalaoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_balao_da_esquina)
	var botao_farofa_da_adega := Button.new()
	botao_farofa_da_adega.text = "Farofa da adega (R$ %d) — cada visita rende +R$11 a farofa da adega vinha na cuscuzeira junto da dose e o fregues que pinicava a farofa da adega alongava a rodada no balcão e cada visita rendia prata" % FarofaDaAdega.PRECO_farofa
	botao_farofa_da_adega.disabled = FarofaDaAdega.comprada or Grana.grana < FarofaDaAdega.PRECO_farofa
	botao_farofa_da_adega.pressed.connect(func() -> void:
		FarofaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_farofa_da_adega)
	var botao_canteiro_do_quintal := Button.new()
	botao_canteiro_do_quintal.text = "Canteiro do quintal (R$ %d) — cada visita rende +R$11 o canteiro do quintal florescia na borda do muro do fundo e a visita que cortava do canteiro do quintal levava o buquê pra cozinha e cada visita rendia prata" % CanteiroDoQuintal.PRECO_canteiro
	botao_canteiro_do_quintal.disabled = CanteiroDoQuintal.comprada or Grana.grana < CanteiroDoQuintal.PRECO_canteiro
	botao_canteiro_do_quintal.pressed.connect(func() -> void:
		CanteiroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_canteiro_do_quintal)
	var botao_mostruario_do_ponto := Button.new()
	botao_mostruario_do_ponto.text = "Mostruário do ponto (R$ %d) — cada visita rende +R$11 o mostruário do ponto renovava a vitrine na primeira segunda do mês e a visita que olhava o mostruário do ponto voltava pro lançamento e cada visita rendia prata" % MostruarioDoPonto.PRECO_mostruario
	botao_mostruario_do_ponto.disabled = MostruarioDoPonto.comprada or Grana.grana < MostruarioDoPonto.PRECO_mostruario
	botao_mostruario_do_ponto.pressed.connect(func() -> void:
		MostruarioDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_mostruario_do_ponto)
	var botao_isca_do_bar := Button.new()
	botao_isca_do_bar.text = "Isca do bar (R$ %d) — cada visita rende +R$11 a isca do bar chegava crocante no palito da tábua e o fregues que pinicava a isca do bar pedia a dose gelada pra acompanhar e cada visita rendia prata" % IscaDoBar.PRECO_isca
	botao_isca_do_bar.disabled = IscaDoBar.comprada or Grana.grana < IscaDoBar.PRECO_isca
	botao_isca_do_bar.pressed.connect(func() -> void:
		IscaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_isca_do_bar)
	var botao_pipa_da_esquina := Button.new()
	botao_pipa_da_esquina.text = "Pipa da esquina (R$ %d) — cada visita rende +R$11 a pipa da esquina subia no vento do fim de tarde e a molecada que soltava a pipa da esquina roubava a linha do vizinho na brincadeira e cada visita rendia prata" % PipaDaEsquina.PRECO_pipa
	botao_pipa_da_esquina.disabled = PipaDaEsquina.comprada or Grana.grana < PipaDaEsquina.PRECO_pipa
	botao_pipa_da_esquina.pressed.connect(func() -> void:
		PipaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_pipa_da_esquina)
	var botao_presunto_da_adega := Button.new()
	botao_presunto_da_adega.text = "Presunto da adega (R$ %d) — cada visita rende +R$11 o presunto da adega pendurava fatiado na sala do fundo e o fregues que provava o presunto da adega pedia a taça da casa junto e cada visita rendia prata" % PresuntoDaAdega.PRECO_presunto
	botao_presunto_da_adega.disabled = PresuntoDaAdega.comprada or Grana.grana < PresuntoDaAdega.PRECO_presunto
	botao_presunto_da_adega.pressed.connect(func() -> void:
		PresuntoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_presunto_da_adega)
	var botao_paineira_do_quintal := Button.new()
	botao_paineira_do_quintal.text = "Paineira do quintal (R$ %d) — cada visita rende +R$11 a paineira do quintal soltava as flores rosadas no muro do fundo e a visita que olhava a paineira do quintal levava a flor pro vidro do carro e cada visita rendia prata" % PaineiraDoQuintal.PRECO_paineira
	botao_paineira_do_quintal.disabled = PaineiraDoQuintal.comprada or Grana.grana < PaineiraDoQuintal.PRECO_paineira
	botao_paineira_do_quintal.pressed.connect(func() -> void:
		PaineiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_paineira_do_quintal)
	var botao_balcao_do_ponto := Button.new()
	botao_balcao_do_ponto.text = "Balcão do ponto (R$ %d) — cada visita rende +R$11 o balcão do ponto recebia a conversa do dia na fila do caixa e a visita que esperava no balcão do ponto saía com a fofoca da semana e cada visita rendia prata" % BalcaoDoPonto.PRECO_balcao
	botao_balcao_do_ponto.disabled = BalcaoDoPonto.comprada or Grana.grana < BalcaoDoPonto.PRECO_balcao
	botao_balcao_do_ponto.pressed.connect(func() -> void:
		BalcaoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_balcao_do_ponto)
	var botao_porcao_do_bar := Button.new()
	botao_porcao_do_bar.text = "Porção do bar (R$ %d) — cada visita rende +R$11 a porção do bar chegava grande na travessa do centro e o fregues que dividia a porção do bar pedia a outra pra mesa dividir de novo e cada visita rendia prata" % PorcaoDoBar.PRECO_porcao
	botao_porcao_do_bar.disabled = PorcaoDoBar.comprada or Grana.grana < PorcaoDoBar.PRECO_porcao
	botao_porcao_do_bar.pressed.connect(func() -> void:
		PorcaoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_porcao_do_bar)
	var botao_coco_da_esquina := Button.new()
	botao_coco_da_esquina.text = "Coco da esquina (R$ %d) — cada visita rende +R$11 o coco da esquina gelava no carrinho de gelo da praça e a criança que tomava o coco da esquina ficava vendo o sol se pôr no poste e cada visita rendia prata" % CocoDaEsquina.PRECO_coco
	botao_coco_da_esquina.disabled = CocoDaEsquina.comprada or Grana.grana < CocoDaEsquina.PRECO_coco
	botao_coco_da_esquina.pressed.connect(func() -> void:
		CocoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_coco_da_esquina)
	var botao_goiabada_da_adega := Button.new()
	botao_goiabada_da_adega.text = "Goiabada da adega (R$ %d) — cada visita rende +R$11 a goiabada da adega vinha com o queijo na tábua do balcão e o fregues que provava a goiabada da adega lembrava da casa da avó e cada visita rendia prata" % GoiabadaDaAdega.PRECO_goiabada
	botao_goiabada_da_adega.disabled = GoiabadaDaAdega.comprada or Grana.grana < GoiabadaDaAdega.PRECO_goiabada
	botao_goiabada_da_adega.pressed.connect(func() -> void:
		GoiabadaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_goiabada_da_adega)
	var botao_forno_do_quintal := Button.new()
	botao_forno_do_quintal.text = "Forno do quintal (R$ %d) — cada visita rende +R$11 o forno do quintal assava o pão de sábado na lenha do fundo e a visita que tirava do forno do quintal levava o pão quente pra mesa e cada visita rendia prata" % FornoDoQuintal.PRECO_forno
	botao_forno_do_quintal.disabled = FornoDoQuintal.comprada or Grana.grana < FornoDoQuintal.PRECO_forno
	botao_forno_do_quintal.pressed.connect(func() -> void:
		FornoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_forno_do_quintal)
	var botao_caixa_do_ponto := Button.new()
	botao_caixa_do_ponto.text = "Caixa do ponto (R$ %d) — cada visita rende +R$11 a caixa do ponto cantava o troco certo na gaveta antiga e a visita que pagava na caixa do ponto saía com o troco contado em voz alta e cada visita rendia prata" % CaixaDoPonto.PRECO_caixa
	botao_caixa_do_ponto.disabled = CaixaDoPonto.comprada or Grana.grana < CaixaDoPonto.PRECO_caixa
	botao_caixa_do_ponto.pressed.connect(func() -> void:
		CaixaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_do_ponto)
	var botao_suco_do_bar := Button.new()
	botao_suco_do_bar.text = "Suco do bar (R$ %d) — cada visita rende +R$11 o suco do bar batia a laranja na hora na coifa do balcão e o fregues que pedia o suco do bar esperava vendo a fruta ser cortada e cada visita rendia prata" % SucoDoBar.PRECO_suco
	botao_suco_do_bar.disabled = SucoDoBar.comprada or Grana.grana < SucoDoBar.PRECO_suco
	botao_suco_do_bar.pressed.connect(func() -> void:
		SucoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_suco_do_bar)
	var botao_gude_da_esquina := Button.new()
	botao_gude_da_esquina.text = "Gude da esquina (R$ %d) — cada visita rende +R$11 o gude da esquina desenhava o traçado no chão da calçada e a molecada que jogava o gude da esquina disputava as bolinhas até o jantar e cada visita rendia prata" % GudeDaEsquina.PRECO_gude
	botao_gude_da_esquina.disabled = GudeDaEsquina.comprada or Grana.grana < GudeDaEsquina.PRECO_gude
	botao_gude_da_esquina.pressed.connect(func() -> void:
		GudeDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_gude_da_esquina)
	var botao_castanha_da_adega := Button.new()
	botao_castanha_da_adega.text = "Castanha da adega (R$ %d) — cada visita rende +R$11 a castanha da adega torrava na panela da entrada e o fregues que descascava a castanha da adega alongava a conversa com a dose e cada visita rendia prata" % CastanhaDaAdega.PRECO_castanha
	botao_castanha_da_adega.disabled = CastanhaDaAdega.comprada or Grana.grana < CastanhaDaAdega.PRECO_castanha
	botao_castanha_da_adega.pressed.connect(func() -> void:
		CastanhaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_castanha_da_adega)
	var botao_maracuja_do_quintal := Button.new()
	botao_maracuja_do_quintal.text = "Maracujá do quintal (R$ %d) — cada visita rende +R$11 o maracujá do quintal trepava na grade do fundo cheio de flor e a visita que colhia o maracujá do quintal levava o suco azedo da tarde e cada visita rendia prata" % MaracujaDoQuintal.PRECO_maracuja
	botao_maracuja_do_quintal.disabled = MaracujaDoQuintal.comprada or Grana.grana < MaracujaDoQuintal.PRECO_maracuja
	botao_maracuja_do_quintal.pressed.connect(func() -> void:
		MaracujaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_maracuja_do_quintal)
	var botao_manequim_do_ponto := Button.new()
	botao_manequim_do_ponto.text = "Manequim do ponto (R$ %d) — cada visita rende +R$11 o manequim do ponto vestia a roupa nova na janela da loja e a visita que parava no manequim do ponto entrava pra provar a peça e cada visita rendia prata" % ManequimDoPonto.PRECO_manequim
	botao_manequim_do_ponto.disabled = ManequimDoPonto.comprada or Grana.grana < ManequimDoPonto.PRECO_manequim
	botao_manequim_do_ponto.pressed.connect(func() -> void:
		ManequimDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_manequim_do_ponto)
	var botao_refri_do_bar := Button.new()
	botao_refri_do_bar.text = "Refri do bar (R$ %d) — cada visita rende +R$11 o refri do bar gelava na casinha de isopor atrás do balcão e a molecada que pedia o refri do bar juntava as tampinhas pra coleção e cada visita rendia prata" % RefriDoBar.PRECO_refri
	botao_refri_do_bar.disabled = RefriDoBar.comprada or Grana.grana < RefriDoBar.PRECO_refri
	botao_refri_do_bar.pressed.connect(func() -> void:
		RefriDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_refri_do_bar)
	var botao_bandeira_da_esquina := Button.new()
	botao_bandeira_da_esquina.text = "Bandeira da esquina (R$ %d) — cada visita rende +R$11 a bandeira da esquina tremulava no poste da festa da rua e a visita que via a bandeira da esquina já sabia que tinha forró no sábado e cada visita rendia prata" % BandeiraDaEsquina.PRECO_bandeira
	botao_bandeira_da_esquina.disabled = BandeiraDaEsquina.comprada or Grana.grana < BandeiraDaEsquina.PRECO_bandeira
	botao_bandeira_da_esquina.pressed.connect(func() -> void:
		BandeiraDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_bandeira_da_esquina)
	var botao_canjica_da_adega := Button.new()
	botao_canjica_da_adega.text = "Canjica da adega (R$ %d) — cada visita rende +R$11 a canjica da adega saía quentinha na caneca do inverno e o fregues que tomava a canjica da adega pedia o canudo de canela pra polvilhar e cada visita rendia prata" % CanjicaDaAdega.PRECO_canjica
	botao_canjica_da_adega.disabled = CanjicaDaAdega.comprada or Grana.grana < CanjicaDaAdega.PRECO_canjica
	botao_canjica_da_adega.pressed.connect(func() -> void:
		CanjicaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_canjica_da_adega)
	var botao_jabuti_do_quintal := Button.new()
	botao_jabuti_do_quintal.text = "Jabuti do quintal (R$ %d) — cada visita rende +R$11 o jabuti do quintal atravessava o terreiro no seu passo devagar e a visita que achava o jabuti do quintal fazia quest de batizar ele e cada visita rendia prata" % JabutiDoQuintal.PRECO_jabuti
	botao_jabuti_do_quintal.disabled = JabutiDoQuintal.comprada or Grana.grana < JabutiDoQuintal.PRECO_jabuti
	botao_jabuti_do_quintal.pressed.connect(func() -> void:
		JabutiDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_jabuti_do_quintal)
	var botao_adesivo_do_ponto := Button.new()
	botao_adesivo_do_ponto.text = "Adesivo do ponto (R$ %d) — cada visita rende +R$11 o adesivo do ponto colava o selo da casa no saco da compra e a visita que ganhava o adesivo do ponto espalhava a marca na porta do carro e cada visita rendia prata" % AdesivoDoPonto.PRECO_adesivo
	botao_adesivo_do_ponto.disabled = AdesivoDoPonto.comprada or Grana.grana < AdesivoDoPonto.PRECO_adesivo
	botao_adesivo_do_ponto.pressed.connect(func() -> void:
		AdesivoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_adesivo_do_ponto)
	var botao_escondidinho_do_bar := Button.new()
	botao_escondidinho_do_bar.text = "Escondidinho do bar (R$ %d) — cada visita rende +R$11 o escondidinho do bar saía gratinado na travessa de barro e o fregues que provava o escondidinho do bar pedia a receita pro dono e cada visita rendia prata" % EscondidinhoDoBar.PRECO_escondidinho
	botao_escondidinho_do_bar.disabled = EscondidinhoDoBar.comprada or Grana.grana < EscondidinhoDoBar.PRECO_escondidinho
	botao_escondidinho_do_bar.pressed.connect(func() -> void:
		EscondidinhoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_escondidinho_do_bar)
	var botao_dique_da_esquina := Button.new()
	botao_dique_da_esquina.text = "Dique da esquina (R$ %d) — cada visita rende +R$11 o dique da esquina juntava água da chuva no cantinho da rua e a molecada que soltava o barquinho no dique da esquina fazia regata de rua e cada visita rendia prata" % DiqueDaEsquina.PRECO_dique
	botao_dique_da_esquina.disabled = DiqueDaEsquina.comprada or Grana.grana < DiqueDaEsquina.PRECO_dique
	botao_dique_da_esquina.pressed.connect(func() -> void:
		DiqueDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_dique_da_esquina)
	var botao_mandioca_da_adega := Button.new()
	botao_mandioca_da_adega.text = "Mandioca da adega (R$ %d) — cada visita rende +R$11 a mandioca da adega vinha cozida na cesta do fundo e o fregues que petiscava a mandioca da adega pedia a manteiga da casa pra regar e cada visita rendia prata" % MandiocaDaAdega.PRECO_mandioca
	botao_mandioca_da_adega.disabled = MandiocaDaAdega.comprada or Grana.grana < MandiocaDaAdega.PRECO_mandioca
	botao_mandioca_da_adega.pressed.connect(func() -> void:
		MandiocaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_mandioca_da_adega)
	var botao_bromelia_do_quintal := Button.new()
	botao_bromelia_do_quintal.text = "Bromélia do quintal (R$ %d) — cada visita rende +R$11 a bromélia do quintal florescia no tronco da árvore velha e a visita que olhava a bromélia do quintal descobria o colibri de manhã e cada visita rendia prata" % BromeliaDoQuintal.PRECO_bromelia
	botao_bromelia_do_quintal.disabled = BromeliaDoQuintal.comprada or Grana.grana < BromeliaDoQuintal.PRECO_bromelia
	botao_bromelia_do_quintal.pressed.connect(func() -> void:
		BromeliaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_bromelia_do_quintal)
	var botao_arara_do_ponto := Button.new()
	botao_arara_do_ponto.text = "Arara do ponto (R$ %d) — cada visita rende +R$11 a arara do ponto girava a promoção da semana no meio da loja e a visita que garimpa a arara do ponto saía com a peça do fim da pilha e cada visita rendia prata" % AraraDoPonto.PRECO_arara
	botao_arara_do_ponto.disabled = AraraDoPonto.comprada or Grana.grana < AraraDoPonto.PRECO_arara
	botao_arara_do_ponto.pressed.connect(func() -> void:
		AraraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_arara_do_ponto)
	var botao_caldo_do_bar := Button.new()
	botao_caldo_do_bar.text = "Caldo do bar (R$ %d) — cada visita rende +R$11 o caldo do bar esquentava a noite fria no bule do balcão e o fregues que tomava o caldo do bar pedia o pão da casa pra mergulhar e cada visita rendia prata" % CaldoDoBar.PRECO_caldo
	botao_caldo_do_bar.disabled = CaldoDoBar.comprada or Grana.grana < CaldoDoBar.PRECO_caldo
	botao_caldo_do_bar.pressed.connect(func() -> void:
		CaldoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_caldo_do_bar)
	var botao_cordao_da_esquina := Button.new()
	botao_cordao_da_esquina.text = "Cordão da esquina (R$ %d) — cada visita rende +R$11 o cordão da esquina pendurava a roupa lavada entre os postes e a vizinha que estendia no cordão da esquina trocava o riso da janela e cada visita rendia prata" % CordaoDaEsquina.PRECO_cordao
	botao_cordao_da_esquina.disabled = CordaoDaEsquina.comprada or Grana.grana < CordaoDaEsquina.PRECO_cordao
	botao_cordao_da_esquina.pressed.connect(func() -> void:
		CordaoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_cordao_da_esquina)
	var botao_cafezinho_da_adega := Button.new()
	botao_cafezinho_da_adega.text = "Cafezinho da adega (R$ %d) — cada visita rende +R$11 o cafezinho da adega passava na coador de pano do fundo e o fregues que aceitava o cafezinho da adega ficava a tarde no balcão e cada visita rendia prata" % CafezinhoDaAdega.PRECO_cafezinho
	botao_cafezinho_da_adega.disabled = CafezinhoDaAdega.comprada or Grana.grana < CafezinhoDaAdega.PRECO_cafezinho
	botao_cafezinho_da_adega.pressed.connect(func() -> void:
		CafezinhoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_cafezinho_da_adega)
	var botao_parreira_do_quintal := Button.new()
	botao_parreira_do_quintal.text = "Parreira do quintal (R$ %d) — cada visita rende +R$11 a parreira do quintal cobria o alambrado de uvas verdes e a visita que colhia da parreira do quintal levava o cacho pra sobremesa e cada visita rendia prata" % ParreiraDoQuintal.PRECO_parreira
	botao_parreira_do_quintal.disabled = ParreiraDoQuintal.comprada or Grana.grana < ParreiraDoQuintal.PRECO_parreira
	botao_parreira_do_quintal.pressed.connect(func() -> void:
		ParreiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_parreira_do_quintal)
	var botao_montra_do_ponto := Button.new()
	botao_montra_do_ponto.text = "Montra do ponto (R$ %d) — cada visita rende +R$11 a montra do ponto empilhava as novidades na janela de vidro e a visita que espiava a montra do ponto já entrava com o pacote na mão e cada visita rendia prata" % MontraDoPonto.PRECO_montra
	botao_montra_do_ponto.disabled = MontraDoPonto.comprada or Grana.grana < MontraDoPonto.PRECO_montra
	botao_montra_do_ponto.pressed.connect(func() -> void:
		MontraDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_montra_do_ponto)
	var botao_milho_do_bar := Button.new()
	botao_milho_do_bar.text = "Milho do bar (R$ %d) — cada visita rende +R$11 o milho do bar estourava na panela com manteiga da casa e o fregues que dividia o milho do bar pedia o segundo com o mesmo par de garfos e cada visita rendia prata" % MilhoDoBar.PRECO_milho
	botao_milho_do_bar.disabled = MilhoDoBar.comprada or Grana.grana < MilhoDoBar.PRECO_milho
	botao_milho_do_bar.pressed.connect(func() -> void:
		MilhoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_milho_do_bar)
	var botao_malha_da_esquina := Button.new()
	botao_malha_da_esquina.text = "Malha da esquina (R$ %d) — cada visita rende +R$11 a malha da esquina mediu a distância na terra batida do canteiro e a turma que jogava a malha da esquina apostava o refrigerante da tarde e cada visita rendia prata" % MalhaDaEsquina.PRECO_malha
	botao_malha_da_esquina.disabled = MalhaDaEsquina.comprada or Grana.grana < MalhaDaEsquina.PRECO_malha
	botao_malha_da_esquina.pressed.connect(func() -> void:
		MalhaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_malha_da_esquina)
	var botao_provolone_da_adega := Button.new()
	botao_provolone_da_adega.text = "Provolone da adega (R$ %d) — cada visita rende +R$11 o provolone da adega grelhava na chapa da entrada e o fregues que puxava o provolone da adega pedia a dose da casa pra fechar a rodada e cada visita rendia prata" % ProvoloneDaAdega.PRECO_provolone
	botao_provolone_da_adega.disabled = ProvoloneDaAdega.comprada or Grana.grana < ProvoloneDaAdega.PRECO_provolone
	botao_provolone_da_adega.pressed.connect(func() -> void:
		ProvoloneDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_provolone_da_adega)
	var botao_chale_do_quintal := Button.new()
	botao_chale_do_quintal.text = "Chalé do quintal (R$ %d) — cada visita rende +R$11 o chalé do quintal guardava as ferramentas da casa no canto do fundo e a visita que entrava no chalé do quintal saía com o cavadeira emprestada e cada visita rendia prata" % ChaleDoQuintal.PRECO_chale
	botao_chale_do_quintal.disabled = ChaleDoQuintal.comprada or Grana.grana < ChaleDoQuintal.PRECO_chale
	botao_chale_do_quintal.pressed.connect(func() -> void:
		ChaleDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_chale_do_quintal)
	var botao_avental_do_ponto := Button.new()
	botao_avental_do_ponto.text = "Avental do ponto (R$ %d) — cada visita rende +R$11 o avental do ponto amarrava o dono no balcão desde o primeiro dia e a visita que via o avental do ponto manchado sabia que a loja era antiga e cada visita rendia prata" % AventalDoPonto.PRECO_avental
	botao_avental_do_ponto.disabled = AventalDoPonto.comprada or Grana.grana < AventalDoPonto.PRECO_avental
	botao_avental_do_ponto.pressed.connect(func() -> void:
		AventalDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_avental_do_ponto)
	var botao_tira_gosto_do_bar := Button.new()
	botao_tira_gosto_do_bar.text = "Tira-gosto do bar (R$ %d) — cada visita rende +R$11 o tira-gosto do bar mudava com a feira da quinta no balcão e o fregues que provava o tira-gosto do bar pedia a rodada da casa pra acompanhar e cada visita rendia prata" % TiraGostoDoBar.PRECO_tiragosto
	botao_tira_gosto_do_bar.disabled = TiraGostoDoBar.comprada or Grana.grana < TiraGostoDoBar.PRECO_tiragosto
	botao_tira_gosto_do_bar.pressed.connect(func() -> void:
		TiraGostoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_tira_gosto_do_bar)
	var botao_moeda_da_esquina := Button.new()
	botao_moeda_da_esquina.text = "Moeda da esquina (R$ %d) — cada visita rende +R$11 a moeda da esquina decidia o time na cara ou coroa da calçada e a molecada que jogava a moeda da esquina arrumava o jogo do quarteirão e cada visita rendia prata" % MoedaDaEsquina.PRECO_moeda
	botao_moeda_da_esquina.disabled = MoedaDaEsquina.comprada or Grana.grana < MoedaDaEsquina.PRECO_moeda
	botao_moeda_da_esquina.pressed.connect(func() -> void:
		MoedaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_moeda_da_esquina)
	var botao_cocada_da_adega := Button.new()
	botao_cocada_da_adega.text = "Cocada da adega (R$ %d) — cada visita rende +R$11 a cocada da adega chegava doce do tabuleiro da cozinha e o fregues que mordia a cocada da adega lembrava do sertão na primeira mordida e cada visita rendia prata" % CocadaDaAdega.PRECO_cocada
	botao_cocada_da_adega.disabled = CocadaDaAdega.comprada or Grana.grana < CocadaDaAdega.PRECO_cocada
	botao_cocada_da_adega.pressed.connect(func() -> void:
		CocadaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_cocada_da_adega)
	var botao_pitanga_do_quintal := Button.new()
	botao_pitanga_do_quintal.text = "Pitanga do quintal (R$ %d) — cada visita rende +R$11 a pitanga do quintal pintava a cerca de vermelho na virada do mês e a visita que colhia a pitanga do quintal levava o gosto azedo da infância e cada visita rendia prata" % PitangaDoQuintal.PRECO_pitanga
	botao_pitanga_do_quintal.disabled = PitangaDoQuintal.comprada or Grana.grana < PitangaDoQuintal.PRECO_pitanga
	botao_pitanga_do_quintal.pressed.connect(func() -> void:
		PitangaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pitanga_do_quintal)
	var botao_sacole_do_ponto := Button.new()
	botao_sacole_do_ponto.text = "Sacolé do ponto (R$ %d) — cada visita rende +R$11 o sacolé do ponto congelava no freezer da porta pro calor da tarde e a molecada que comprava o sacolé do ponto mordia o saquinho na calçada e cada visita rendia prata" % SacoleDoPonto.PRECO_sacole
	botao_sacole_do_ponto.disabled = SacoleDoPonto.comprada or Grana.grana < SacoleDoPonto.PRECO_sacole
	botao_sacole_do_ponto.pressed.connect(func() -> void:
		SacoleDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_sacole_do_ponto)
	var botao_cuscuz_do_bar := Button.new()
	botao_cuscuz_do_bar.text = "Cuscuz do bar (R$ %d) — cada visita rende +R$11 o cuscuz do bar vaporizava na panela do amanhecer e o fregues que abria o cuscuz do bar pedia o ovo frito em cima pra começar o dia e cada visita rendia prata" % CuscuzDoBar.PRECO_cuscuz
	botao_cuscuz_do_bar.disabled = CuscuzDoBar.comprada or Grana.grana < CuscuzDoBar.PRECO_cuscuz
	botao_cuscuz_do_bar.pressed.connect(func() -> void:
		CuscuzDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cuscuz_do_bar)
	var botao_beco_da_esquina := Button.new()
	botao_beco_da_esquina.text = "Beco da esquina (R$ %d) — cada visita rende +R$11 o beco da esquina encurtava o caminho da escola pela laje do vizinho e a molecada que cortava o beco da esquina gritava o apelido na parede e cada visita rendia prata" % BecoDaEsquina.PRECO_beco
	botao_beco_da_esquina.disabled = BecoDaEsquina.comprada or Grana.grana < BecoDaEsquina.PRECO_beco
	botao_beco_da_esquina.pressed.connect(func() -> void:
		BecoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_beco_da_esquina)
	var botao_polenta_da_adega := Button.new()
	botao_polenta_da_adega.text = "Polenta da adega (R$ %d) — cada visita rende +R$11 a polenta da adega fritava na frigideira do fim de semana e o fregues que provava a polenta da adega pedia a dose do sul pra acompanhar e cada visita rendia prata" % PolentaDaAdega.PRECO_polenta
	botao_polenta_da_adega.disabled = PolentaDaAdega.comprada or Grana.grana < PolentaDaAdega.PRECO_polenta
	botao_polenta_da_adega.pressed.connect(func() -> void:
		PolentaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_polenta_da_adega)
	var botao_jasmim_do_quintal := Button.new()
	botao_jasmim_do_quintal.text = "Jasmim do quintal (R$ %d) — cada visita rende +R$11 o jasmim do quintal perfumava a noite na trepadeira da parede e a visita que passava perto do jasmim do quintal ficava mais tempo na porta e cada visita rendia prata" % JasmimDoQuintal.PRECO_jasmim
	botao_jasmim_do_quintal.disabled = JasmimDoQuintal.comprada or Grana.grana < JasmimDoQuintal.PRECO_jasmim
	botao_jasmim_do_quintal.pressed.connect(func() -> void:
		JasmimDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_jasmim_do_quintal)
	var botao_cartaz_do_ponto := Button.new()
	botao_cartaz_do_ponto.text = "Cartaz do ponto (R$ %d) — cada visita rende +R$11 o cartaz do ponto anunciava a liquidação com letra de pincel no papel pardo e a visita que lia o cartaz do ponto chegava antes da fila e cada visita rendia prata" % CartazDoPonto.PRECO_cartaz
	botao_cartaz_do_ponto.disabled = CartazDoPonto.comprada or Grana.grana < CartazDoPonto.PRECO_cartaz
	botao_cartaz_do_ponto.pressed.connect(func() -> void:
		CartazDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_cartaz_do_ponto)
	var botao_petiscada_do_bar := Button.new()
	botao_petiscada_do_bar.text = "Petiscada do bar (R$ %d) — cada visita rende +R$11 a petiscada do bar juntava a turma na mesa comprida de sexta e o fregues que chamava a petiscada do bar nunca pagava a conta sozinho e cada visita rendia prata" % PetiscadaDoBar.PRECO_petiscada
	botao_petiscada_do_bar.disabled = PetiscadaDoBar.comprada or Grana.grana < PetiscadaDoBar.PRECO_petiscada
	botao_petiscada_do_bar.pressed.connect(func() -> void:
		PetiscadaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_petiscada_do_bar)
	var botao_carroca_da_esquina := Button.new()
	botao_carroca_da_esquina.text = "Carroça da esquina (R$ %d) — cada visita rende +R$11 a carroça da esquina parava na sombra do poste do meio-dia e o padeiro que descia da carroça da esquina entregava o pão na janela e cada visita rendia prata" % CarrocaDaEsquina.PRECO_carroca
	botao_carroca_da_esquina.disabled = CarrocaDaEsquina.comprada or Grana.grana < CarrocaDaEsquina.PRECO_carroca
	botao_carroca_da_esquina.pressed.connect(func() -> void:
		CarrocaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_carroca_da_esquina)
	var botao_caipirinha_da_adega := Button.new()
	botao_caipirinha_da_adega.text = "Caipirinha da adega (R$ %d) — cada visita rende +R$11 a caipirinha da adega macetava o limão no pilão do balcão e o fregues que brindava a caipirinha da adega cantava o samba da rádio e cada visita rendia prata" % CaipirinhaDaAdega.PRECO_caipirinha
	botao_caipirinha_da_adega.disabled = CaipirinhaDaAdega.comprada or Grana.grana < CaipirinhaDaAdega.PRECO_caipirinha
	botao_caipirinha_da_adega.pressed.connect(func() -> void:
		CaipirinhaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_caipirinha_da_adega)
	var botao_sabia_do_quintal := Button.new()
	botao_sabia_do_quintal.text = "Sabiá do quintal (R$ %d) — cada visita rende +R$11 o sabiá do quintal cantava no poleiro da mangueira ao amanhecer e a visita que ouvia o sabiá do quintal acordava sem alarme e cada visita rendia prata" % SabiaDoQuintal.PRECO_sabia
	botao_sabia_do_quintal.disabled = SabiaDoQuintal.comprada or Grana.grana < SabiaDoQuintal.PRECO_sabia
	botao_sabia_do_quintal.pressed.connect(func() -> void:
		SabiaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_sabia_do_quintal)
	var botao_filete_do_ponto := Button.new()
	botao_filete_do_ponto.text = "Filete do ponto (R$ %d) — cada visita rende +R$11 o filete do ponto emoldurava a foto da família atrás do balcão e a visita que elogiava o filete do ponto ouvia a história inteira da foto e cada visita rendia prata" % FileteDoPonto.PRECO_filete
	botao_filete_do_ponto.disabled = FileteDoPonto.comprada or Grana.grana < FileteDoPonto.PRECO_filete
	botao_filete_do_ponto.pressed.connect(func() -> void:
		FileteDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_filete_do_ponto)
	var botao_suco_da_farinha_do_bar := Button.new()
	botao_suco_da_farinha_do_bar.text = "Suco da farinha do bar (R$ %d) — cada visita rende +R$11 o suco da farinha do bar misturava a fruta na hora no liquidificador velho e o fregues que pedia o suco da farinha do bar tomava dois copos sem pensar e cada visita rendia prata" % SucoDaFarinhaDoBar.PRECO_sucofarinha
	botao_suco_da_farinha_do_bar.disabled = SucoDaFarinhaDoBar.comprada or Grana.grana < SucoDaFarinhaDoBar.PRECO_sucofarinha
	botao_suco_da_farinha_do_bar.pressed.connect(func() -> void:
		SucoDaFarinhaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_suco_da_farinha_do_bar)
	var botao_bueiro_liso_da_esquina := Button.new()
	botao_bueiro_liso_da_esquina.text = "Bueiro liso da esquina (R$ %d) — cada visita rende +R$11 o bueiro liso da esquina juntava a água da chuva em poça brilhante e a molecada que pulava o bueiro liso da esquina chegava molhada em casa e cada visita rendia prata" % BueiroLisoDaEsquina.PRECO_bueiroliso
	botao_bueiro_liso_da_esquina.disabled = BueiroLisoDaEsquina.comprada or Grana.grana < BueiroLisoDaEsquina.PRECO_bueiroliso
	botao_bueiro_liso_da_esquina.pressed.connect(func() -> void:
		BueiroLisoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_bueiro_liso_da_esquina)
	var botao_broa_da_adega := Button.new()
	botao_broa_da_adega.text = "Broa da adega (R$ %d) — cada visita rende +R$11 a broa da adega esquentava no forno do fundo na hora do café e o fregues que partia a broa da adega pedia o café sem açúcar pra umedecer e cada visita rendia prata" % BroaDaAdega.PRECO_broa
	botao_broa_da_adega.disabled = BroaDaAdega.comprada or Grana.grana < BroaDaAdega.PRECO_broa
	botao_broa_da_adega.pressed.connect(func() -> void:
		BroaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_broa_da_adega)
	var botao_pitangueira_do_quintal := Button.new()
	botao_pitangueira_do_quintal.text = "Pitangueira do quintal (R$ %d) — cada visita rende +R$11 a pitangueira do quintal nascia no canto da cerca cheia de frutinhas e a visita que apanhava da pitangueira do quintal comia direto do galho e cada visita rendia prata" % PitangueiraDoQuintal.PRECO_pitangueira
	botao_pitangueira_do_quintal.disabled = PitangueiraDoQuintal.comprada or Grana.grana < PitangueiraDoQuintal.PRECO_pitangueira
	botao_pitangueira_do_quintal.pressed.connect(func() -> void:
		PitangueiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_pitangueira_do_quintal)
	var botao_etiqueta_preco_do_ponto := Button.new()
	botao_etiqueta_preco_do_ponto.text = "Etiqueta de preço do ponto (R$ %d) — cada visita rende +R$11 a etiqueta de preço do ponto era escrita à mão no papel crepom e a visita que reclamava da etiqueta de preço do ponto fechava o negócio no dedo e cada visita rendia prata" % EtiquetaPrecoDoPonto.PRECO_etiquetapreco
	botao_etiqueta_preco_do_ponto.disabled = EtiquetaPrecoDoPonto.comprada or Grana.grana < EtiquetaPrecoDoPonto.PRECO_etiquetapreco
	botao_etiqueta_preco_do_ponto.pressed.connect(func() -> void:
		EtiquetaPrecoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_etiqueta_preco_do_ponto)
	var botao_sorvete_do_bar := Button.new()
	botao_sorvete_do_bar.text = "Sorvete do bar (R$ %d) — cada visita rende +R$11 o sorvete do bar ficava no freezer da porta com gosto de coco e o fregues que pedia o sorvete do bar sempre dividia a casquinha com o vizinho e cada visita rendia prata" % SorveteDoBar.PRECO_sorvete
	botao_sorvete_do_bar.disabled = SorveteDoBar.comprada or Grana.grana < SorveteDoBar.PRECO_sorvete
	botao_sorvete_do_bar.pressed.connect(func() -> void:
		SorveteDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_sorvete_do_bar)
	var botao_bueiro_novo_da_esquina := Button.new()
	botao_bueiro_novo_da_esquina.text = "Bueiro novo da esquina (R$ %d) — cada visita rende +R$11 o bueiro novo da esquina chegou com a obra da prefeitura na calçada e a molecada que cavou o bueiro novo da esquina achou uma moeda antiga e cada visita rendia prata" % BueiroNovoDaEsquina.PRECO_bueironovo
	botao_bueiro_novo_da_esquina.disabled = BueiroNovoDaEsquina.comprada or Grana.grana < BueiroNovoDaEsquina.PRECO_bueironovo
	botao_bueiro_novo_da_esquina.pressed.connect(func() -> void:
		BueiroNovoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_bueiro_novo_da_esquina)
	var botao_queijo_provolone_da_adega := Button.new()
	botao_queijo_provolone_da_adega.text = "Queijo provolone da adega (R$ %d) — cada visita rende +R$11 o queijo provolone da adega pendurava na corda do balcão inteiro e o fregues que ralava o queijo provolone da adega pedia a dose pra fechar a conta e cada visita rendia prata" % QueijoProvoloneDaAdega.PRECO_provolone
	botao_queijo_provolone_da_adega.disabled = QueijoProvoloneDaAdega.comprada or Grana.grana < QueijoProvoloneDaAdega.PRECO_provolone
	botao_queijo_provolone_da_adega.pressed.connect(func() -> void:
		QueijoProvoloneDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_queijo_provolone_da_adega)
	var botao_cajuzinho_do_quintal := Button.new()
	botao_cajuzinho_do_quintal.text = "Cajuzinho do quintal (R$ %d) — cada visita rende +R$11 o cajuzinho do quintal amadurecia no cajueiro baixo do fundo e a molecada que caçava o cajuzinho do quintal voltava com os dedos roxos e cada visita rendia prata" % CajuzinhoDoQuintal.PRECO_cajuzinho
	botao_cajuzinho_do_quintal.disabled = CajuzinhoDoQuintal.comprada or Grana.grana < CajuzinhoDoQuintal.PRECO_cajuzinho
	botao_cajuzinho_do_quintal.pressed.connect(func() -> void:
		CajuzinhoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cajuzinho_do_quintal)
	var botao_corrente_da_porta_do_ponto := Button.new()
	botao_corrente_da_porta_do_ponto.text = "Corrente da porta do ponto (R$ %d) — cada visita rende +R$11 a corrente da porta do ponto rangia antes mesmo de o cliente entrar e a visita que ouvia a corrente da porta do ponto já pedia o de sempre e cada visita rendia prata" % CorrenteDaPortaDoPonto.PRECO_corrente
	botao_corrente_da_porta_do_ponto.disabled = CorrenteDaPortaDoPonto.comprada or Grana.grana < CorrenteDaPortaDoPonto.PRECO_corrente
	botao_corrente_da_porta_do_ponto.pressed.connect(func() -> void:
		CorrenteDaPortaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_corrente_da_porta_do_ponto)
	var botao_chinelao_do_bar := Button.new()
	botao_chinelao_do_bar.text = "Chinelão do bar (R$ %d) — cada visita rende +R$11 o chinela do bar ficava no canto pra quem quisesse tirar o sapato no fim da noite e o fregues que calçava o chinela do bar virava meia hora contando caso e cada visita rendia prata" % ChinelaoDoBar.PRECO_chinelao
	botao_chinelao_do_bar.disabled = ChinelaoDoBar.comprada or Grana.grana < ChinelaoDoBar.PRECO_chinelao
	botao_chinelao_do_bar.pressed.connect(func() -> void:
		ChinelaoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_chinelao_do_bar)
	var botao_picole_da_esquina := Button.new()
	botao_picole_da_esquina.text = "Picolé da esquina (R$ %d) — cada visita rende +R$11 o picolé da esquina derretia mais rápido que a caminhada pra casa e a molecada que lambia o picolé da esquina disputava o último gole da embalagem e cada visita rendia prata" % PicoleDaEsquina.PRECO_picole
	botao_picole_da_esquina.disabled = PicoleDaEsquina.comprada or Grana.grana < PicoleDaEsquina.PRECO_picole
	botao_picole_da_esquina.pressed.connect(func() -> void:
		PicoleDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_picole_da_esquina)
	var botao_garrafa_de_cristal_da_adega := Button.new()
	botao_garrafa_de_cristal_da_adega.text = "Garrafa de cristal da adega (R$ %d) — cada visita rende +R$11 a garrafa de cristal da adega brilhava na prateleira de cima e o fregues que pedia a garrafa de cristal da adega só servia pra visita ilustre e cada visita rendia prata" % GarrafaDeCristalDaAdega.PRECO_cristal
	botao_garrafa_de_cristal_da_adega.disabled = GarrafaDeCristalDaAdega.comprada or Grana.grana < GarrafaDeCristalDaAdega.PRECO_cristal
	botao_garrafa_de_cristal_da_adega.pressed.connect(func() -> void:
		GarrafaDeCristalDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_garrafa_de_cristal_da_adega)
	var botao_varanda_de_flor_do_quintal := Button.new()
	botao_varanda_de_flor_do_quintal.text = "Varanda de flor do quintal (R$ %d) — cada visita rende +R$11 a varanda de flor do quintal enchia o muro de cor na primavera e a visita que parava na varanda de flor do quintal ia embora com um mudinho e cada visita rendia prata" % VarandaDeFlorDoQuintal.PRECO_varandaflor
	botao_varanda_de_flor_do_quintal.disabled = VarandaDeFlorDoQuintal.comprada or Grana.grana < VarandaDeFlorDoQuintal.PRECO_varandaflor
	botao_varanda_de_flor_do_quintal.pressed.connect(func() -> void:
		VarandaDeFlorDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_varanda_de_flor_do_quintal)
	var botao_tampe_do_barro_do_ponto := Button.new()
	botao_tampe_do_barro_do_ponto.text = "Tampe de barro do ponto (R$ %d) — cada visita rende +R$11 o tampe de barro do ponto guardava o doce da semana na prateleira do balcão e a visita que destampava o tampe de barro do ponto levava dois na saudade e cada visita rendia prata" % TampeDoBarroDoPonto.PRECO_tampe
	botao_tampe_do_barro_do_ponto.disabled = TampeDoBarroDoPonto.comprada or Grana.grana < TampeDoBarroDoPonto.PRECO_tampe
	botao_tampe_do_barro_do_ponto.pressed.connect(func() -> void:
		TampeDoBarroDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_tampe_do_barro_do_ponto)
	var botao_caderno_de_debito_do_bar := Button.new()
	botao_caderno_de_debito_do_bar.text = "Caderno de débito do bar (R$ %d) — cada visita rende +R$11 o caderno de débito do bar anotava a confiança na letra apressada do dono e o fregues que assava o caderno de débito do bar quitava a página no dia do pagamento e cada visita rendia prata" % CadernoDeDebitoDoBar.PRECO_debito
	botao_caderno_de_debito_do_bar.disabled = CadernoDeDebitoDoBar.comprada or Grana.grana < CadernoDeDebitoDoBar.PRECO_debito
	botao_caderno_de_debito_do_bar.pressed.connect(func() -> void:
		CadernoDeDebitoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_caderno_de_debito_do_bar)
	var botao_cisco_da_esquina := Button.new()
	botao_cisco_da_esquina.text = "Cisco da esquina (R$ %d) — cada visita rende +R$11 o cisco da esquina era o apelido do buraco no asfalto que a turma desviava pisando com cuidado e a molecada que pulava o cisco da esquina levava o ponto do ônibus e cada visita rendia prata" % CiscoDaEsquina.PRECO_cisco
	botao_cisco_da_esquina.disabled = CiscoDaEsquina.comprada or Grana.grana < CiscoDaEsquina.PRECO_cisco
	botao_cisco_da_esquina.pressed.connect(func() -> void:
		CiscoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_cisco_da_esquina)
	var botao_matula_da_adega := Button.new()
	botao_matula_da_adega.text = "Matula da adega (R$ %d) — cada visita rende +R$11 a matula da adega chegava embrulhada no pano xadrez da tarde e o fregues que abria a matula da adega dividia o poço do almoço com o caixeiro e cada visita rendia prata" % MatulaDaAdega.PRECO_matula
	botao_matula_da_adega.disabled = MatulaDaAdega.comprada or Grana.grana < MatulaDaAdega.PRECO_matula
	botao_matula_da_adega.pressed.connect(func() -> void:
		MatulaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_matula_da_adega)
	var botao_vassoura_de_cipo_do_quintal := Button.new()
	botao_vassoura_de_cipo_do_quintal.text = "Vassoura de cipó do quintal (R$ %d) — cada visita rende +R$11 a vassoura de cipó do quintal varria o terreiro antes do primeiro café e a visita que pegava a vassoura de cipó do quintal entrava sem pedir licença e cada visita rendia prata" % VassouraDeCipoDoQuintal.PRECO_vassouracipo
	botao_vassoura_de_cipo_do_quintal.disabled = VassouraDeCipoDoQuintal.comprada or Grana.grana < VassouraDeCipoDoQuintal.PRECO_vassouracipo
	botao_vassoura_de_cipo_do_quintal.pressed.connect(func() -> void:
		VassouraDeCipoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_vassoura_de_cipo_do_quintal)
	var botao_vela_do_ponto := Button.new()
	botao_vela_do_ponto.text = "Vela do ponto (R$ %d) — cada visita rende +R$11 a vela do ponto acendia no balcão quando a luz caía na rua e a visita que chegava no escuro da vela do ponto encontrava o caixa aberto na lanterna e cada visita rendia prata" % VelaDoPonto.PRECO_vela
	botao_vela_do_ponto.disabled = VelaDoPonto.comprada or Grana.grana < VelaDoPonto.PRECO_vela
	botao_vela_do_ponto.pressed.connect(func() -> void:
		VelaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_vela_do_ponto)
	var botao_agua_de_coco_do_bar := Button.new()
	botao_agua_de_coco_do_bar.text = "Água de coco do bar (R$ %d) — cada visita rende +R$11 a água de coco do bar chegava verde no isopor da entrada e o fregues que pedia a água de coco do bar mandava cortar o topo na hora com o facão e cada visita rendia prata" % AguaDeCocoDoBar.PRECO_aguacoco
	botao_agua_de_coco_do_bar.disabled = AguaDeCocoDoBar.comprada or Grana.grana < AguaDeCocoDoBar.PRECO_aguacoco
	botao_agua_de_coco_do_bar.pressed.connect(func() -> void:
		AguaDeCocoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_agua_de_coco_do_bar)
	var botao_racha_da_esquina := Button.new()
	botao_racha_da_esquina.text = "Racha da esquina (R$ %d) — cada visita rende +R$11 a racha da esquina marcava o asfalto da saída da rua e a molecada que pulava a racha da esquina fazia conta de quem chegava primeiro e cada visita rendia prata" % RachaDaEsquina.PRECO_racha
	botao_racha_da_esquina.disabled = RachaDaEsquina.comprada or Grana.grana < RachaDaEsquina.PRECO_racha
	botao_racha_da_esquina.pressed.connect(func() -> void:
		RachaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_racha_da_esquina)
	var botao_codorna_da_adega := Button.new()
	botao_codorna_da_adega.text = "Codorna da adega (R$ %d) — cada visita rende +R$11 a codorna da adega chegava em conserva no pote de vidro da prateleira e o fregues que provava a codorna da adega pedia a dose branca pra lavar e cada visita rendia prata" % CodornaDaAdega.PRECO_codorna
	botao_codorna_da_adega.disabled = CodornaDaAdega.comprada or Grana.grana < CodornaDaAdega.PRECO_codorna
	botao_codorna_da_adega.pressed.connect(func() -> void:
		CodornaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_codorna_da_adega)
	var botao_hortela_do_quintal := Button.new()
	botao_hortela_do_quintal.text = "Hortelã do quintal (R$ %d) — cada visita rende +R$11 a hortelã do quintal tomava o canteiro da cozinha com cheiro de chá e a visita que apanhava a hortelã do quintal levava o molho pra segundafeira e cada visita rendia prata" % HortelaDoQuintal.PRECO_hortela
	botao_hortela_do_quintal.disabled = HortelaDoQuintal.comprada or Grana.grana < HortelaDoQuintal.PRECO_hortela
	botao_hortela_do_quintal.pressed.connect(func() -> void:
		HortelaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_hortela_do_quintal)
	var botao_balcao_de_madeira_pintado_do_ponto := Button.new()
	botao_balcao_de_madeira_pintado_do_ponto.text = "Balcão de madeira pintado do ponto (R$ %d) — cada visita rende +R$11 o balcão de madeira pintado do ponto ganhava demão nova de tinta a cada ano e a visita que apoiava o cotovelo no balcão de madeira pintado do ponto já vinha com a conversa pronta e cada visita rendia prata" % BalcaoDeMadeiraPintadoDoPonto.PRECO_balcaopintado
	botao_balcao_de_madeira_pintado_do_ponto.disabled = BalcaoDeMadeiraPintadoDoPonto.comprada or Grana.grana < BalcaoDeMadeiraPintadoDoPonto.PRECO_balcaopintado
	botao_balcao_de_madeira_pintado_do_ponto.pressed.connect(func() -> void:
		BalcaoDeMadeiraPintadoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_balcao_de_madeira_pintado_do_ponto)
	var botao_torresmo_do_bar := Button.new()
	botao_torresmo_do_bar.text = "Torresmo do bar (R$ %d) — cada visita rende +R$11 o torresmo do bar estalava no saquinho de papel da bancada e o fregues que pedia o torresmo do bar nunca deixava o último pedaço na mesa e cada visita rendia prata" % TorresmoDoBar.PRECO_torresmo
	botao_torresmo_do_bar.disabled = TorresmoDoBar.comprada or Grana.grana < TorresmoDoBar.PRECO_torresmo
	botao_torresmo_do_bar.pressed.connect(func() -> void:
		TorresmoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_torresmo_do_bar)
	var botao_placa_da_casa_da_esquina := Button.new()
	botao_placa_da_casa_da_esquina.text = "Placa da casa da esquina (R$ %d) — cada visita rende +R$11 a placa da casa da esquina mostrava o nome da rua pintado em azul na parede e a visita que procurava a placa da casa da esquina já escutava o nome do morador na feira e cada visita rendia prata" % PlacaDaCasaDaEsquina.PRECO_placacasa
	botao_placa_da_casa_da_esquina.disabled = PlacaDaCasaDaEsquina.comprada or Grana.grana < PlacaDaCasaDaEsquina.PRECO_placacasa
	botao_placa_da_casa_da_esquina.pressed.connect(func() -> void:
		PlacaDaCasaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_placa_da_casa_da_esquina)
	var botao_china_da_adega := Button.new()
	botao_china_da_adega.text = "Chinela da adega (R$ %d) — cada visita rende +R$11 a chinela da adega rangia no piso do porão entre os barris e o caixeiro que calçava a chinela da adega subia a escada com a caixa no ombro e cada visita rendia prata" % ChinaDaAdega.PRECO_china
	botao_china_da_adega.disabled = ChinaDaAdega.comprada or Grana.grana < ChinaDaAdega.PRECO_china
	botao_china_da_adega.pressed.connect(func() -> void:
		ChinaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_china_da_adega)
	var botao_lagoa_do_quintal := Button.new()
	botao_lagoa_do_quintal.text = "Lagoa do quintal (R$ %d) — cada visita rende +R$11 a lagoa do quintal juntava água no fundo da baixada depois da chuva e a molecada que brincava perto da lagoa do quintal voltava com os chinelos enlameados e cada visita rendia prata" % LagoaDoQuintal.PRECO_lagoa
	botao_lagoa_do_quintal.disabled = LagoaDoQuintal.comprada or Grana.grana < LagoaDoQuintal.PRECO_lagoa
	botao_lagoa_do_quintal.pressed.connect(func() -> void:
		LagoaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_lagoa_do_quintal)
	var botao_espelho_redondo_do_ponto := Button.new()
	botao_espelho_redondo_do_ponto.text = "Espelho redondo do ponto (R$ %d) — cada visita rende +R$11 o espelho redondo do ponto ficava atrás do caixa mostrando a rua inteira e a visita que se olhava no espelho redondo do ponto conferia o penteado antes de pagar e cada visita rendia prata" % EspelhoRedondoDoPonto.PRECO_espelhorredondo
	botao_espelho_redondo_do_ponto.disabled = EspelhoRedondoDoPonto.comprada or Grana.grana < EspelhoRedondoDoPonto.PRECO_espelhorredondo
	botao_espelho_redondo_do_ponto.pressed.connect(func() -> void:
		EspelhoRedondoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_espelho_redondo_do_ponto)
	var botao_cafe_coado_do_bar := Button.new()
	botao_cafe_coado_do_bar.text = "Café coado do bar (R$ %d) — cada visita rende +R$11 o café coado do bar pingava devagar no coador de pano do balcão e o fregues que esperava o café coado do bar já pedia o pão na chapa junto e cada visita rendia prata" % CafeCoadoDoBar.PRECO_cafecoado
	botao_cafe_coado_do_bar.disabled = CafeCoadoDoBar.comprada or Grana.grana < CafeCoadoDoBar.PRECO_cafecoado
	botao_cafe_coado_do_bar.pressed.connect(func() -> void:
		CafeCoadoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cafe_coado_do_bar)
	var botao_vela_da_mesada_da_esquina := Button.new()
	botao_vela_da_mesada_da_esquina.text = "Vela da mesada da esquina (R$ %d) — cada visita rende +R$11 a vela da mesada da esquina queimava no bar da calçada quando escurecia cedo e a turma que rodeava a vela da mesada da esquina jogava cartas até a luz voltar e cada visita rendia prata" % VelaDaMesadaDaEsquina.PRECO_velamesada
	botao_vela_da_mesada_da_esquina.disabled = VelaDaMesadaDaEsquina.comprada or Grana.grana < VelaDaMesadaDaEsquina.PRECO_velamesada
	botao_vela_da_mesada_da_esquina.pressed.connect(func() -> void:
		VelaDaMesadaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_vela_da_mesada_da_esquina)
	var botao_broa_de_milho_da_adega := Button.new()
	botao_broa_de_milho_da_adega.text = "Broa de milho da adega (R$ %d) — cada visita rende +R$11 a broa de milho da adega chegava quente no cesto de palha do caixeiro e o fregues que rachava a broa de milho da adega pedia a manteiga da lata e cada visita rendia prata" % BroaDeMilhoDaAdega.PRECO_broamilho
	botao_broa_de_milho_da_adega.disabled = BroaDeMilhoDaAdega.comprada or Grana.grana < BroaDeMilhoDaAdega.PRECO_broamilho
	botao_broa_de_milho_da_adega.pressed.connect(func() -> void:
		BroaDeMilhoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_broa_de_milho_da_adega)
	var botao_casca_de_laranja_do_quintal := Button.new()
	botao_casca_de_laranja_do_quintal.text = "Casca de laranja do quintal (R$ %d) — cada visita rende +R$11 a casca de laranja do quintal secava no parapeito da janela pro chá da tarde e a visita que cheirava a casca de laranja do quintal pedia a receita da vó e cada visita rendia prata" % CascaDeLaranjaDoQuintal.PRECO_cascalaranja
	botao_casca_de_laranja_do_quintal.disabled = CascaDeLaranjaDoQuintal.comprada or Grana.grana < CascaDeLaranjaDoQuintal.PRECO_cascalaranja
	botao_casca_de_laranja_do_quintal.pressed.connect(func() -> void:
		CascaDeLaranjaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_casca_de_laranja_do_quintal)
	var botao_gaveta_do_movel_do_ponto := Button.new()
	botao_gaveta_do_movel_do_ponto.text = "Gaveta do móvel do ponto (R$ %d) — cada visita rende +R$11 a gaveta do móvel do ponto guardava as fichas do freguês antigo no fundo do balcão e a visita que ouvia a gaveta do móvel do ponto já sabia que era dia de fiado e cada visita rendia prata" % GavetaDoMovelDoPonto.PRECO_gavetamovel
	botao_gaveta_do_movel_do_ponto.disabled = GavetaDoMovelDoPonto.comprada or Grana.grana < GavetaDoMovelDoPonto.PRECO_gavetamovel
	botao_gaveta_do_movel_do_ponto.pressed.connect(func() -> void:
		GavetaDoMovelDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_gaveta_do_movel_do_ponto)
	var botao_caldo_de_cana_do_bar := Button.new()
	botao_caldo_de_cana_do_bar.text = "Caldo de cana do bar (R$ %d) — cada visita rende +R$11 o caldo de cana do bar escorria da moenda na esquina do balcão e o fregues que tomava o caldo de cana do bar pedia gelo e limão pra gelar a tarde e cada visita rendia prata" % CaldoDeCanaDoBar.PRECO_caldocana
	botao_caldo_de_cana_do_bar.disabled = CaldoDeCanaDoBar.comprada or Grana.grana < CaldoDeCanaDoBar.PRECO_caldocana
	botao_caldo_de_cana_do_bar.pressed.connect(func() -> void:
		CaldoDeCanaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_caldo_de_cana_do_bar)
	var botao_poste_torto_da_esquina := Button.new()
	botao_poste_torto_da_esquina.text = "Poste torto da esquina (R$ %d) — cada visita rende +R$11 o poste torto da esquina encostava no fio da roupa estendida e a molecada que corrida ao redor do poste torto da esquina usava ele de base na caçada e cada visita rendia prata" % PosteTortoDaEsquina.PRECO_postetorto
	botao_poste_torto_da_esquina.disabled = PosteTortoDaEsquina.comprada or Grana.grana < PosteTortoDaEsquina.PRECO_postetorto
	botao_poste_torto_da_esquina.pressed.connect(func() -> void:
		PosteTortoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_poste_torto_da_esquina)
	var botao_doce_de_abobora_da_adega := Button.new()
	botao_doce_de_abobora_da_adega.text = "Doce de abóbora da adega (R$ %d) — cada visita rende +R$11 o doce de abóbora da adega fervia na panela de fundo largo da cozinha e o fregues que provava o doce de abóbora da adega levava o pote pra sobremesa do domingo e cada visita rendia prata" % DoceDeAboboraDaAdega.PRECO_doceabobora
	botao_doce_de_abobora_da_adega.disabled = DoceDeAboboraDaAdega.comprada or Grana.grana < DoceDeAboboraDaAdega.PRECO_doceabobora
	botao_doce_de_abobora_da_adega.pressed.connect(func() -> void:
		DoceDeAboboraDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_doce_de_abobora_da_adega)
	var botao_bebedouro_de_galinha_do_quintal := Button.new()
	botao_bebedouro_de_galinha_do_quintal.text = "Bebedouro de galinha do quintal (R$ %d) — cada visita rende +R$11 o bebedouro de galinha do quintal juntava a água limpa da torneira do fundo e a galinha que bebia no bebedouro de galinha do quintal acordava o terreiro de manhã e cada visita rendia prata" % BebedouroDeGalinhaDoQuintal.PRECO_bebedouro
	botao_bebedouro_de_galinha_do_quintal.disabled = BebedouroDeGalinhaDoQuintal.comprada or Grana.grana < BebedouroDeGalinhaDoQuintal.PRECO_bebedouro
	botao_bebedouro_de_galinha_do_quintal.pressed.connect(func() -> void:
		BebedouroDeGalinhaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_bebedouro_de_galinha_do_quintal)
	var botao_relogio_de_parede_do_ponto := Button.new()
	botao_relogio_de_parede_do_ponto.text = "Relógio de parede do ponto (R$ %d) — cada visita rende +R$11 o relógio de parede do ponto atrasava cinco minutos todo mês na parede do caixa e a visita que conferia o relógio de parede do ponto chegava sempre no horário certo da régua e cada visita rendia prata" % RelogioDeParedeDoPonto.PRECO_relogioparede
	botao_relogio_de_parede_do_ponto.disabled = RelogioDeParedeDoPonto.comprada or Grana.grana < RelogioDeParedeDoPonto.PRECO_relogioparede
	botao_relogio_de_parede_do_ponto.pressed.connect(func() -> void:
		RelogioDeParedeDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_relogio_de_parede_do_ponto)
	var botao_pastel_de_feira_do_bar := Button.new()
	botao_pastel_de_feira_do_bar.text = "Pastel de feira do bar (R$ %d) — cada visita rende +R$11 o pastel de feira do bar chegava quente no saco de papel da feira de domingo e o fregues que mordia o pastel de feira do bar queimava a língua sem se importar e cada visita rendia prata" % PastelDeFeiraDoBar.PRECO_pastelfeira
	botao_pastel_de_feira_do_bar.disabled = PastelDeFeiraDoBar.comprada or Grana.grana < PastelDeFeiraDoBar.PRECO_pastelfeira
	botao_pastel_de_feira_do_bar.pressed.connect(func() -> void:
		PastelDeFeiraDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_pastel_de_feira_do_bar)
	var botao_tapete_da_porta_da_esquina := Button.new()
	botao_tapete_da_porta_da_esquina.text = "Tapete da porta da esquina (R$ %d) — cada visita rende +R$11 o tapete da porta da esquina limpava a poeira da rua na soleira da casa e a visita que batia o pé no tapete da porta da esquina já era recebido pelo cheiro do almoço e cada visita rendia prata" % TapeteDaPortaDaEsquina.PRECO_tapeteporta
	botao_tapete_da_porta_da_esquina.disabled = TapeteDaPortaDaEsquina.comprada or Grana.grana < TapeteDaPortaDaEsquina.PRECO_tapeteporta
	botao_tapete_da_porta_da_esquina.pressed.connect(func() -> void:
		TapeteDaPortaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_tapete_da_porta_da_esquina)
	var botao_queijo_minas_da_adega := Button.new()
	botao_queijo_minas_da_adega.text = "Queijo minas da adega (R$ %d) — cada visita rende +R$11 o queijo minas da adega descansava no pano de prato da bancada e o fregues que cortava o queijo minas da adega pedia o café do meio da manhã pra acompanhar e cada visita rendia prata" % QueijoMinasDaAdega.PRECO_queijominas
	botao_queijo_minas_da_adega.disabled = QueijoMinasDaAdega.comprada or Grana.grana < QueijoMinasDaAdega.PRECO_queijominas
	botao_queijo_minas_da_adega.pressed.connect(func() -> void:
		QueijoMinasDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_queijo_minas_da_adega)
	var botao_varal_do_quintal_do_lado := Button.new()
	botao_varal_do_quintal_do_lado.text = "Varal do quintal do lado (R$ %d) — cada visita rende +R$11 o varal do quintal do lado estendia a roupa do vizinho pela corda do muro e a visita que estendia no varal do quintal do lado aproveitava o sol da manhã pra conversar e cada visita rendia prata" % VaralDoQuintalDoLado.PRECO_varallado
	botao_varal_do_quintal_do_lado.disabled = VaralDoQuintalDoLado.comprada or Grana.grana < VaralDoQuintalDoLado.PRECO_varallado
	botao_varal_do_quintal_do_lado.pressed.connect(func() -> void:
		VaralDoQuintalDoLado.comprar()
		_atualizar())
	_acoes.add_child(botao_varal_do_quintal_do_lado)
	var botao_quintal_da_frente_do_ponto := Button.new()
	botao_quintal_da_frente_do_ponto.text = "Quintal da frente do ponto (R$ %d) — cada visita rende +R$11 o quintal da frente do ponto guardava a bicicleta do entregador sob o toldo da entrada e a visita que passava pelo quintal da frente do ponto já ouvia o rádio da loja e cada visita rendia prata" % QuintalDaFrenteDoPonto.PRECO_quintalfrente
	botao_quintal_da_frente_do_ponto.disabled = QuintalDaFrenteDoPonto.comprada or Grana.grana < QuintalDaFrenteDoPonto.PRECO_quintalfrente
	botao_quintal_da_frente_do_ponto.pressed.connect(func() -> void:
		QuintalDaFrenteDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_quintal_da_frente_do_ponto)
	var botao_fogao_do_bar := Button.new()
	botao_fogao_do_bar.text = "Fogão do bar (R$ %d) — cada visita rende +R$11 o fogão do bar assobiava na boca do fundo da cozinha antes do almoço e o fregues que ouvia o fogão do bar acender já pedia a reserva da mesa da janela e cada visita rendia prata" % FogaoDoBar.PRECO_fogao
	botao_fogao_do_bar.disabled = FogaoDoBar.comprada or Grana.grana < FogaoDoBar.PRECO_fogao
	botao_fogao_do_bar.pressed.connect(func() -> void:
		FogaoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_fogao_do_bar)
	var botao_piaba_da_esquina := Button.new()
	botao_piaba_da_esquina.text = "Piaba da esquina (R$ %d) — cada visita rende +R$11 a piaba da esquina nadava no balde da água da bica que a turma trocava na tarde e a molecada que pescava a piaba da esquina voltava com o anzol emprestado do avô e cada visita rendia prata" % PiabaDaEsquina.PRECO_piaba
	botao_piaba_da_esquina.disabled = PiabaDaEsquina.comprada or Grana.grana < PiabaDaEsquina.PRECO_piaba
	botao_piaba_da_esquina.pressed.connect(func() -> void:
		PiabaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_piaba_da_esquina)
	var botao_vidro_de_licor_da_adega := Button.new()
	botao_vidro_de_licor_da_adega.text = "Vidro de licor da adega (R$ %d) — cada visita rende +R$11 o vidro de licor da adega guardava o doce da fruta da estação no fundo do balcão e o fregues que brindava o vidro de licor da adega falava mais alto da vida e cada visita rendia prata" % VidroDeLicorDaAdega.PRECO_licor
	botao_vidro_de_licor_da_adega.disabled = VidroDeLicorDaAdega.comprada or Grana.grana < VidroDeLicorDaAdega.PRECO_licor
	botao_vidro_de_licor_da_adega.pressed.connect(func() -> void:
		VidroDeLicorDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_vidro_de_licor_da_adega)
	var botao_poco_novo_do_quintal := Button.new()
	botao_poco_novo_do_quintal.text = "Poço novo do quintal (R$ %d) — cada visita rende +R$11 o poço novo do quintal chegou com o caminhão da obra na manhã de terça e a família que estreiou o poço novo do quintal festejou com o caldo da panela e cada visita rendia prata" % PocoNovoDoQuintal.PRECO_poconovo
	botao_poco_novo_do_quintal.disabled = PocoNovoDoQuintal.comprada or Grana.grana < PocoNovoDoQuintal.PRECO_poconovo
	botao_poco_novo_do_quintal.pressed.connect(func() -> void:
		PocoNovoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_poco_novo_do_quintal)
	var botao_rede_de_descanso_do_fundo_do_ponto := Button.new()
	botao_rede_de_descanso_do_fundo_do_ponto.text = "Rede de descanso do fundo do ponto (R$ %d) — cada visita rende +R$11 a rede de descanso do fundo do ponto estendia atrás da porta dos fundos pro cochilo do almoço e a visita que testava a rede de descanso do fundo do ponto só acordava depois da tarde e cada visita rendia prata" % RedeDeDescansoDoFundoDoPonto.PRECO_redefundo
	botao_rede_de_descanso_do_fundo_do_ponto.disabled = RedeDeDescansoDoFundoDoPonto.comprada or Grana.grana < RedeDeDescansoDoFundoDoPonto.PRECO_redefundo
	botao_rede_de_descanso_do_fundo_do_ponto.pressed.connect(func() -> void:
		RedeDeDescansoDoFundoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_rede_de_descanso_do_fundo_do_ponto)
	var botao_xerez_da_casa_do_bar := Button.new()
	botao_xerez_da_casa_do_bar.text = "Xerez da casa do bar (R$ %d) — cada visita rende +R$11 o xerez da casa do bar ficava na garrafa de vidro escuro da prateleira alta e o fregues que pedia o xerez da casa do bar brindava no copo pequeno da dose da casa e cada visita rendia prata" % XerezDaCasaDoBar.PRECO_xerez
	botao_xerez_da_casa_do_bar.disabled = XerezDaCasaDoBar.comprada or Grana.grana < XerezDaCasaDoBar.PRECO_xerez
	botao_xerez_da_casa_do_bar.pressed.connect(func() -> void:
		XerezDaCasaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_xerez_da_casa_do_bar)
	var botao_gato_pintado_da_esquina := Button.new()
	botao_gato_pintado_da_esquina.text = "Gato pintado da esquina (R$ %d) — cada visita rende +R$11 o gato pintado da esquina dormia no muro do meio-dia e acordava pro pão da padaria e a molecada que fazia carinho no gato pintado da esquina ganhava o ronronar da tarde e cada visita rendia prata" % GatoPintadoDaEsquina.PRECO_gatopintado
	botao_gato_pintado_da_esquina.disabled = GatoPintadoDaEsquina.comprada or Grana.grana < GatoPintadoDaEsquina.PRECO_gatopintado
	botao_gato_pintado_da_esquina.pressed.connect(func() -> void:
		GatoPintadoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_gato_pintado_da_esquina)
	var botao_laranja_baia_da_adega := Button.new()
	botao_laranja_baia_da_adega.text = "Laranja baía da adega (R$ %d) — cada visita rende +R$11 a laranja baía da adega empilhava no caixote do canto da porta e o fregues que espremia a laranja baía da adega levava o suco da manhã pro balcão e cada visita rendia prata" % LaranjaBaiaDaAdega.PRECO_laranjabaia
	botao_laranja_baia_da_adega.disabled = LaranjaBaiaDaAdega.comprada or Grana.grana < LaranjaBaiaDaAdega.PRECO_laranjabaia
	botao_laranja_baia_da_adega.pressed.connect(func() -> void:
		LaranjaBaiaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_laranja_baia_da_adega)
	var botao_sol_da_manha_do_quintal := Button.new()
	botao_sol_da_manha_do_quintal.text = "Sol da manhã do quintal (R$ %d) — cada visita rende +R$11 o sol da manhã do quintal batia primeiro no tanque de lavar e a visita que sentava no sol da manhã do quintal aproveitava o calor pra secar a conversa e cada visita rendia prata" % SolDaManhaDoQuintal.PRECO_solmanha
	botao_sol_da_manha_do_quintal.disabled = SolDaManhaDoQuintal.comprada or Grana.grana < SolDaManhaDoQuintal.PRECO_solmanha
	botao_sol_da_manha_do_quintal.pressed.connect(func() -> void:
		SolDaManhaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_sol_da_manha_do_quintal)
	var botao_prateleira_de_especiarias_do_ponto := Button.new()
	botao_prateleira_de_especiarias_do_ponto.text = "Prateleira de especiarias do ponto (R$ %d) — cada visita rende +R$11 a prateleira de especiarias do ponto cheirava a canela e cominho no fundo do balcão e a visita que comprava da prateleira de especiarias do ponto saía com o saquinho selado no dedo e cada visita rendia prata" % PrateleiraDeEspeciariasDoPonto.PRECO_especiarias
	botao_prateleira_de_especiarias_do_ponto.disabled = PrateleiraDeEspeciariasDoPonto.comprada or Grana.grana < PrateleiraDeEspeciariasDoPonto.PRECO_especiarias
	botao_prateleira_de_especiarias_do_ponto.pressed.connect(func() -> void:
		PrateleiraDeEspeciariasDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_prateleira_de_especiarias_do_ponto)
	var botao_torrada_do_bar := Button.new()
	botao_torrada_do_bar.text = "Torrada do bar (R$ %d) — cada visita rende +R$11 a torrada do bar estalava na chapa do café da manhã e o fregues que mordia a torrada do bar pedia a manteiga derretida por cima sem pedintes e cada visita rendia prata" % TorradaDoBar.PRECO_torrada
	botao_torrada_do_bar.disabled = TorradaDoBar.comprada or Grana.grana < TorradaDoBar.PRECO_torrada
	botao_torrada_do_bar.pressed.connect(func() -> void:
		TorradaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_torrada_do_bar)
	var botao_canteiro_de_pimenta_da_esquina := Button.new()
	botao_canteiro_de_pimenta_da_esquina.text = "Canteiro de pimenta da esquina (R$ %d) — cada visita rende +R$11 o canteiro de pimenta da esquina esquentava o meio-fio da casa da esquina e a vizinha que colhia do canteiro de pimenta da esquina dividia o molho com a rua inteira e cada visita rendia prata" % CanteiroDePimentaDaEsquina.PRECO_canteiropimenta
	botao_canteiro_de_pimenta_da_esquina.disabled = CanteiroDePimentaDaEsquina.comprada or Grana.grana < CanteiroDePimentaDaEsquina.PRECO_canteiropimenta
	botao_canteiro_de_pimenta_da_esquina.pressed.connect(func() -> void:
		CanteiroDePimentaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_canteiro_de_pimenta_da_esquina)
	var botao_figo_da_adega := Button.new()
	botao_figo_da_adega.text = "Figo da adega (R$ %d) — cada visita rende +R$11 o figo da adega chegava em calda no pote do balcão da sobremesa e o fregues que provava o figo da adega pedia a dose do sul pra lavar o doce e cada visita rendia prata" % FigoDaAdega.PRECO_figo
	botao_figo_da_adega.disabled = FigoDaAdega.comprada or Grana.grana < FigoDaAdega.PRECO_figo
	botao_figo_da_adega.pressed.connect(func() -> void:
		FigoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_figo_da_adega)
	var botao_siri_do_quintal := Button.new()
	botao_siri_do_quintal.text = "Siri do quintal (R$ %d) — cada visita rende +R$11 o siri do quintal apareceu na lama da chuva perto da lagoa do fundo e a molecada que achou o siri do quintal soltou na água antes do almoço e cada visita rendia prata" % SiriDoQuintal.PRECO_siri
	botao_siri_do_quintal.disabled = SiriDoQuintal.comprada or Grana.grana < SiriDoQuintal.PRECO_siri
	botao_siri_do_quintal.pressed.connect(func() -> void:
		SiriDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_siri_do_quintal)
	var botao_bicicleta_do_entregador_do_ponto := Button.new()
	botao_bicicleta_do_entregador_do_ponto.text = "Bicicleta do entregador do ponto (R$ %d) — cada visita rende +R$11 a bicicleta do entregador do ponto esperava encostada no toldo com a cestinha cheia de encomendas e a visita que via a bicicleta do entregador do ponto já sabia que a rua rendia corrida e cada visita rendia prata" % BicicletaDoEntregadorDoPonto.PRECO_bicicletaentregador
	botao_bicicleta_do_entregador_do_ponto.disabled = BicicletaDoEntregadorDoPonto.comprada or Grana.grana < BicicletaDoEntregadorDoPonto.PRECO_bicicletaentregador
	botao_bicicleta_do_entregador_do_ponto.pressed.connect(func() -> void:
		BicicletaDoEntregadorDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_bicicleta_do_entregador_do_ponto)
	var botao_chuca_de_trelica_do_bar := Button.new()
	botao_chuca_de_trelica_do_bar.text = "Chuca de treliça do bar (R$ %d) — cada visita rende +R$11 a chuca de treliça do bar mantinha o copo gelado na água corrente da pia e o fregues que bebia do copo da chuca de treliça do bar elogiava o gelo que não faltava e cada visita rendia prata" % ChucaDeTrelicaDoBar.PRECO_chucatrelica
	botao_chuca_de_trelica_do_bar.disabled = ChucaDeTrelicaDoBar.comprada or Grana.grana < ChucaDeTrelicaDoBar.PRECO_chucatrelica
	botao_chuca_de_trelica_do_bar.pressed.connect(func() -> void:
		ChucaDeTrelicaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_chuca_de_trelica_do_bar)
	var botao_pombo_gordo_da_esquina := Button.new()
	botao_pombo_gordo_da_esquina.text = "Pombo gordo da esquina (R$ %d) — cada visita rende +R$11 o pombo gordo da esquina dominava o fio da luz da rua e a molecada que alimentava o pombo gordo da esquina disputava o milho no meio-fio e cada visita rendia prata" % PomboGordoDaEsquina.PRECO_pombogordo
	botao_pombo_gordo_da_esquina.disabled = PomboGordoDaEsquina.comprada or Grana.grana < PomboGordoDaEsquina.PRECO_pombogordo
	botao_pombo_gordo_da_esquina.pressed.connect(func() -> void:
		PomboGordoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_pombo_gordo_da_esquina)
	var botao_rolha_de_cortica_da_adega := Button.new()
	botao_rolha_de_cortica_da_adega.text = "Rolha de cortiça da adega (R$ %d) — cada visita rende +R$11 a rolha de cortiça da adega estalava na abertura da garrafa reserva e o fregues que cheirava a rolha de cortiça da adega aprovava a safra antes do primeiro gole e cada visita rendia prata" % RolhaDeCorticaDaAdega.PRECO_rolhacortica
	botao_rolha_de_cortica_da_adega.disabled = RolhaDeCorticaDaAdega.comprada or Grana.grana < RolhaDeCorticaDaAdega.PRECO_rolhacortica
	botao_rolha_de_cortica_da_adega.pressed.connect(func() -> void:
		RolhaDeCorticaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_rolha_de_cortica_da_adega)
	var botao_varal_de_toalha_do_quintal := Button.new()
	botao_varal_de_toalha_do_quintal.text = "Varal de toalha do quintal (R$ %d) — cada visita rende +R$11 o varal de toalha do quintal estendia o pano branco entre os dois postes e a visita que passava sob o varal de toalha do quintal sentia o cheiro do sol no tecido e cada visita rendia prata" % VaralDeToalhaDoQuintal.PRECO_varaltoalha
	botao_varal_de_toalha_do_quintal.disabled = VaralDeToalhaDoQuintal.comprada or Grana.grana < VaralDeToalhaDoQuintal.PRECO_varaltoalha
	botao_varal_de_toalha_do_quintal.pressed.connect(func() -> void:
		VaralDeToalhaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_varal_de_toalha_do_quintal)
	var botao_bala_de_menta_do_ponto := Button.new()
	botao_bala_de_menta_do_ponto.text = "Bala de menta do ponto (R$ %d) — cada visita rende +R$11 a bala de menta do ponto ficava no vidrinho do caixa pra esperar a fila andar e a visita que recebia a bala de menta do ponto saía com a conversa fresca na boca e cada visita rendia prata" % BalaDeMentaDoPonto.PRECO_balamenta
	botao_bala_de_menta_do_ponto.disabled = BalaDeMentaDoPonto.comprada or Grana.grana < BalaDeMentaDoPonto.PRECO_balamenta
	botao_bala_de_menta_do_ponto.pressed.connect(func() -> void:
		BalaDeMentaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_bala_de_menta_do_ponto)
	var botao_pao_na_chapa_do_bar := Button.new()
	botao_pao_na_chapa_do_bar.text = "Pão na chapa do bar (R$ %d) — cada visita rende +R$11 o pão na chapa do bar estalava na manteiga da chapa quente do balcão e o fregues que pedia o pão na chapa do bar levava o café junto sem esperar e cada visita rendia prata" % PaoNaChapaDoBar.PRECO_paonachapa
	botao_pao_na_chapa_do_bar.disabled = PaoNaChapaDoBar.comprada or Grana.grana < PaoNaChapaDoBar.PRECO_paonachapa
	botao_pao_na_chapa_do_bar.pressed.connect(func() -> void:
		PaoNaChapaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_pao_na_chapa_do_bar)
	var botao_sino_da_bicicleta_da_esquina := Button.new()
	botao_sino_da_bicicleta_da_esquina.text = "Sino da bicicleta da esquina (R$ %d) — cada visita rende +R$11 o sino da bicicleta da esquina anunciava a chegada na curva do mercado e a molecada que ouvia o sino da bicicleta da esquina já corria pra ver a encomenda e cada visita rendia prata" % SinoDaBicicletaDaEsquina.PRECO_sinobicicleta
	botao_sino_da_bicicleta_da_esquina.disabled = SinoDaBicicletaDaEsquina.comprada or Grana.grana < SinoDaBicicletaDaEsquina.PRECO_sinobicicleta
	botao_sino_da_bicicleta_da_esquina.pressed.connect(func() -> void:
		SinoDaBicicletaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_sino_da_bicicleta_da_esquina)
	var botao_taca_de_degustacao_da_adega := Button.new()
	botao_taca_de_degustacao_da_adega.text = "Taça de degustação da adega (R$ %d) — cada visita rende +R$11 a taça de degustação da adega girava o vinho contra a luz da prateleira e o fregues que provava da taça de degustação da adega escolhia a garrafa no olho e cada visita rendia prata" % TacaDeDegustacaoDaAdega.PRECO_tacadegustacao
	botao_taca_de_degustacao_da_adega.disabled = TacaDeDegustacaoDaAdega.comprada or Grana.grana < TacaDeDegustacaoDaAdega.PRECO_tacadegustacao
	botao_taca_de_degustacao_da_adega.pressed.connect(func() -> void:
		TacaDeDegustacaoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_taca_de_degustacao_da_adega)
	var botao_mangueira_do_fundo_do_quintal := Button.new()
	botao_mangueira_do_fundo_do_quintal.text = "Mangueira do fundo do quintal (R$ %d) — cada visita rende +R$11 a mangueira do fundo do quintal dava a sombra pro banho de mangas da molecada e a visita que colhia da mangueira do fundo do quintal voltava com a camisa manchada de felicidade e cada visita rendia prata" % MangueiraDoFundoDoQuintal.PRECO_mangueirafundo
	botao_mangueira_do_fundo_do_quintal.disabled = MangueiraDoFundoDoQuintal.comprada or Grana.grana < MangueiraDoFundoDoQuintal.PRECO_mangueirafundo
	botao_mangueira_do_fundo_do_quintal.pressed.connect(func() -> void:
		MangueiraDoFundoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_mangueira_do_fundo_do_quintal)
	var botao_lampiao_da_porta_do_ponto := Button.new()
	botao_lampiao_da_porta_do_ponto.text = "Lampião da porta do ponto (R$ %d) — cada visita rende +R$11 o lampião da porta do ponto acendia antes da primeira encomenda da manhã e a visita que chegava sob o lampião da porta do ponto já entrava com o recado do bairro e cada visita rendia prata" % LampiaoDaPortaDoPonto.PRECO_lampiaoporta
	botao_lampiao_da_porta_do_ponto.disabled = LampiaoDaPortaDoPonto.comprada or Grana.grana < LampiaoDaPortaDoPonto.PRECO_lampiaoporta
	botao_lampiao_da_porta_do_ponto.pressed.connect(func() -> void:
		LampiaoDaPortaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_lampiao_da_porta_do_ponto)
	var botao_saquinho_de_algodao_do_bar := Button.new()
	botao_saquinho_de_algodao_do_bar.text = "Saquinho de algodão do bar (R$ %d) — cada visita rende +R$11 o saquinho de algodão do bar limpava o copo na dúvida da rodada e o fregues que recebia o saquinho de algodão do bar brindava na confiança da casa e cada visita rendia prata" % SaquinhoDeAlgodaoDoBar.PRECO_saquinhoalgodao
	botao_saquinho_de_algodao_do_bar.disabled = SaquinhoDeAlgodaoDoBar.comprada or Grana.grana < SaquinhoDeAlgodaoDoBar.PRECO_saquinhoalgodao
	botao_saquinho_de_algodao_do_bar.pressed.connect(func() -> void:
		SaquinhoDeAlgodaoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_saquinho_de_algodao_do_bar)
	var botao_pipa_presa_da_esquina := Button.new()
	botao_pipa_presa_da_esquina.text = "Pipa presa da esquina (R$ %d) — cada visita rende +R$11 a pipa presa da esquina ficava empinada no fio da antena da casa vermelha e a molecada que mirava a pipa presa da esquina apostava a linha inteira no vento e cada visita rendia prata" % PipaPresaDaEsquina.PRECO_pipapresa
	botao_pipa_presa_da_esquina.disabled = PipaPresaDaEsquina.comprada or Grana.grana < PipaPresaDaEsquina.PRECO_pipapresa
	botao_pipa_presa_da_esquina.pressed.connect(func() -> void:
		PipaPresaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_pipa_presa_da_esquina)
	var botao_gaveta_de_charutos_da_adega := Button.new()
	botao_gaveta_de_charutos_da_adega.text = "Gaveta de charutos da adega (R$ %d) — cada visita rende +R$11 a gaveta de charutos da adega guardava o fumo do santo do cheiro forte no fundo do balcão e o fregues que abria a gaveta de charutos da adega escolhia o palito com respeito e cada visita rendia prata" % GavetaDeCharutosDaAdega.PRECO_gavetacharutos
	botao_gaveta_de_charutos_da_adega.disabled = GavetaDeCharutosDaAdega.comprada or Grana.grana < GavetaDeCharutosDaAdega.PRECO_gavetacharutos
	botao_gaveta_de_charutos_da_adega.pressed.connect(func() -> void:
		GavetaDeCharutosDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_gaveta_de_charutos_da_adega)
	var botao_banquinho_de_escada_do_quintal := Button.new()
	botao_banquinho_de_escada_do_quintal.text = "Banquinho de escada do quintal (R$ %d) — cada visita rende +R$11 o banquinho de escada do quintal servia de degrau pro telhado da molecada e a visita que subia no banquinho de escada do quintal descia com a história nova da rua e cada visita rendia prata" % BanquinhoDeEscadaDoQuintal.PRECO_banquinhoescada
	botao_banquinho_de_escada_do_quintal.disabled = BanquinhoDeEscadaDoQuintal.comprada or Grana.grana < BanquinhoDeEscadaDoQuintal.PRECO_banquinhoescada
	botao_banquinho_de_escada_do_quintal.pressed.connect(func() -> void:
		BanquinhoDeEscadaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_banquinho_de_escada_do_quintal)
	var botao_vitamina_de_abacate_do_ponto := Button.new()
	botao_vitamina_de_abacate_do_ponto.text = "Vitamina de abacate do ponto (R$ %d) — cada visita rende +R$11 a vitamina de abacate do ponto batia no liquidificador da tarde com açúcar e limão e a visita que provava a vitamina de abacate do ponto pedia a segunda antes da conta e cada visita rendia prata" % VitaminaDeAbacateDoPonto.PRECO_vitaminaabacate
	botao_vitamina_de_abacate_do_ponto.disabled = VitaminaDeAbacateDoPonto.comprada or Grana.grana < VitaminaDeAbacateDoPonto.PRECO_vitaminaabacate
	botao_vitamina_de_abacate_do_ponto.pressed.connect(func() -> void:
		VitaminaDeAbacateDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_vitamina_de_abacate_do_ponto)
	var botao_casquinha_de_siri_do_bar := Button.new()
	botao_casquinha_de_siri_do_bar.text = "Casquinha de siri do bar (R$ %d) — cada visita rende +R$11 a casquinha de siri do bar saía da panela de barro com cheiro de dendê e o fregues que raspa a casquinha de siri do bar no pão pedia a rodada pra celebrar e cada visita rendia prata" % CasquinhaDeSiriDoBar.PRECO_casquinhasiri
	botao_casquinha_de_siri_do_bar.disabled = CasquinhaDeSiriDoBar.comprada or Grana.grana < CasquinhaDeSiriDoBar.PRECO_casquinhasiri
	botao_casquinha_de_siri_do_bar.pressed.connect(func() -> void:
		CasquinhaDeSiriDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_casquinha_de_siri_do_bar)
	var botao_balsa_de_papel_da_esquina := Button.new()
	botao_balsa_de_papel_da_esquina.text = "Balsa de papel da esquina (R$ %d) — cada visita rende +R$11 a balsa de papel da esquina navegava na vala da chuva depois do temporal e a molecada que soltava a balsa de papel da esquina torcia da beira com os pés na lama e cada visita rendia prata" % BalsaDePapelDaEsquina.PRECO_balsapapel
	botao_balsa_de_papel_da_esquina.disabled = BalsaDePapelDaEsquina.comprada or Grana.grana < BalsaDePapelDaEsquina.PRECO_balsapapel
	botao_balsa_de_papel_da_esquina.pressed.connect(func() -> void:
		BalsaDePapelDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_balsa_de_papel_da_esquina)
	var botao_alambique_de_mesa_da_adega := Button.new()
	botao_alambique_de_mesa_da_adega.text = "Alambique de mesa da adega (R$ %d) — cada visita rende +R$11 o alambique de mesa da adega destilava a amostra da cana nova em dose pequena e o fregues que provava do alambique de mesa da adega aprovava o lote com um aceno e cada visita rendia prata" % AlambiqueDeMesaDaAdega.PRECO_alambiquemesa
	botao_alambique_de_mesa_da_adega.disabled = AlambiqueDeMesaDaAdega.comprada or Grana.grana < AlambiqueDeMesaDaAdega.PRECO_alambiquemesa
	botao_alambique_de_mesa_da_adega.pressed.connect(func() -> void:
		AlambiqueDeMesaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_alambique_de_mesa_da_adega)
	var botao_chuveirinho_do_banho_do_quintal := Button.new()
	botao_chuveirinho_do_banho_do_quintal.text = "Chuveirinho do banho do quintal (R$ %d) — cada visita rende +R$11 o chuveirinho do banho do quintal esquentava no sol da garrafa preta e a molecada que tomava o banho do chuveirinho do banho do quintal gritava no primeiro jato frio e cada visita rendia prata" % ChuveirinhoDoBanhoDoQuintal.PRECO_chuveirinhobanho
	botao_chuveirinho_do_banho_do_quintal.disabled = ChuveirinhoDoBanhoDoQuintal.comprada or Grana.grana < ChuveirinhoDoBanhoDoQuintal.PRECO_chuveirinhobanho
	botao_chuveirinho_do_banho_do_quintal.pressed.connect(func() -> void:
		ChuveirinhoDoBanhoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_chuveirinho_do_banho_do_quintal)
	var botao_caixa_de_fricasse_do_ponto := Button.new()
	botao_caixa_de_fricasse_do_ponto.text = "Caixa de fricasse do ponto (R$ %d) — cada visita rende +R$11 a caixa de fricasse do ponto viajava do galinheiro pro balcão da marmita da quinta e a visita que comprava da caixa de fricasse do ponto levava o pão pra molhar em casa e cada visita rendia prata" % CaixaDeFricasseDoPonto.PRECO_fricasse
	botao_caixa_de_fricasse_do_ponto.disabled = CaixaDeFricasseDoPonto.comprada or Grana.grana < CaixaDeFricasseDoPonto.PRECO_fricasse
	botao_caixa_de_fricasse_do_ponto.pressed.connect(func() -> void:
		CaixaDeFricasseDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_de_fricasse_do_ponto)
	var botao_taca_de_suco_do_bar := Button.new()
	botao_taca_de_suco_do_bar.text = "Taça de suco do bar (R$ %d) — cada visita rende +R$11 a taça de suco do bar servia o limonada com casca na borda do copo longo e o fregues que pedia a taça de suco do bar jurava que a casa tinha o limão mais amargo do bairro e cada visita rendia prata" % TacaDeSucoDoBar.PRECO_tacasuco
	botao_taca_de_suco_do_bar.disabled = TacaDeSucoDoBar.comprada or Grana.grana < TacaDeSucoDoBar.PRECO_tacasuco
	botao_taca_de_suco_do_bar.pressed.connect(func() -> void:
		TacaDeSucoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_taca_de_suco_do_bar)
	var botao_bicicleta_do_sorveteiro_da_esquina := Button.new()
	botao_bicicleta_do_sorveteiro_da_esquina.text = "Bicicleta do sorveteiro da esquina (R$ %d) — cada visita rende +R$11 a bicicleta do sorveteiro da esquina chegava tocando o sino na porta gelada da tarde e a molecada que perseguia a bicicleta do sorveteiro da esquina corria com a moeda no punho e cada visita rendia prata" % BicicletaDoSorveteiroDaEsquina.PRECO_sorveteiro
	botao_bicicleta_do_sorveteiro_da_esquina.disabled = BicicletaDoSorveteiroDaEsquina.comprada or Grana.grana < BicicletaDoSorveteiroDaEsquina.PRECO_sorveteiro
	botao_bicicleta_do_sorveteiro_da_esquina.pressed.connect(func() -> void:
		BicicletaDoSorveteiroDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_bicicleta_do_sorveteiro_da_esquina)
	var botao_funil_de_azeite_da_adega := Button.new()
	botao_funil_de_azeite_da_adega.text = "Funil de azeite da adega (R$ %d) — cada visita rende +R$11 o funil de azeite da adega enchia o frasco do fregues da feira da semana e a visita que trazia o funil de azeite da adega garantia o filete sem derramar na prata e cada visita rendia prata" % FunilDeAzeiteDaAdega.PRECO_funilazeite
	botao_funil_de_azeite_da_adega.disabled = FunilDeAzeiteDaAdega.comprada or Grana.grana < FunilDeAzeiteDaAdega.PRECO_funilazeite
	botao_funil_de_azeite_da_adega.pressed.connect(func() -> void:
		FunilDeAzeiteDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_funil_de_azeite_da_adega)
	var botao_trela_do_cachorro_do_quintal := Button.new()
	botao_trela_do_cachorro_do_quintal.text = "Trela do cachorro do quintal (R$ %d) — cada visita rende +R$11 a trela do cachorro do quintal roncava no poleiro da corrente da tarde e a molecada que passava pela trela do cachorro do quintal ganhava o abano do rabo já conhecido e cada visita rendia prata" % TrelaDoCachorroDoQuintal.PRECO_trelacachorro
	botao_trela_do_cachorro_do_quintal.disabled = TrelaDoCachorroDoQuintal.comprada or Grana.grana < TrelaDoCachorroDoQuintal.PRECO_trelacachorro
	botao_trela_do_cachorro_do_quintal.pressed.connect(func() -> void:
		TrelaDoCachorroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_trela_do_cachorro_do_quintal)
	var botao_ficha_do_caixa_do_ponto := Button.new()
	botao_ficha_do_caixa_do_ponto.text = "Ficha do caixa do ponto (R$ %d) — cada visita rende +R$11 a ficha do caixa do ponto circulava de mão em mão fiado dentro do bairro e a visita que entregava a ficha do caixa do ponto liquidava a dívida com aperto de mão e cada visita rendia prata" % FichaDoCaixaDoPonto.PRECO_fichacaixa
	botao_ficha_do_caixa_do_ponto.disabled = FichaDoCaixaDoPonto.comprada or Grana.grana < FichaDoCaixaDoPonto.PRECO_fichacaixa
	botao_ficha_do_caixa_do_ponto.pressed.connect(func() -> void:
		FichaDoCaixaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_ficha_do_caixa_do_ponto)
	var botao_colher_de_pau_do_bar := Button.new()
	botao_colher_de_pau_do_bar.text = "Colher de pau do bar (R$ %d) — cada visita rende +R$11 a colher de pau do bar mexia o feijão da marmita no fogão do fundo e o fregues que provava da colher de pau do bar aprovava o tempero da casa sem farejar e cada visita rendia prata" % ColherDePauDoBar.PRECO_colherpau
	botao_colher_de_pau_do_bar.disabled = ColherDePauDoBar.comprada or Grana.grana < ColherDePauDoBar.PRECO_colherpau
	botao_colher_de_pau_do_bar.pressed.connect(func() -> void:
		ColherDePauDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_colher_de_pau_do_bar)
	var botao_corda_da_roda_da_esquina := Button.new()
	botao_corda_da_roda_da_esquina.text = "Corda da roda da esquina (R$ %d) — cada visita rende +R$11 a corda da roda da esquina estalava no girote da roda gigante do sítio da vovó e a molecada que subia na corda da roda da esquina gritava lá de cima pra rua inteira e cada visita rendia prata" % CordaDaRodaDaEsquina.PRECO_cordaroda
	botao_corda_da_roda_da_esquina.disabled = CordaDaRodaDaEsquina.comprada or Grana.grana < CordaDaRodaDaEsquina.PRECO_cordaroda
	botao_corda_da_roda_da_esquina.pressed.connect(func() -> void:
		CordaDaRodaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_corda_da_roda_da_esquina)
	var botao_caixa_de_rolhas_da_adega := Button.new()
	botao_caixa_de_rolhas_da_adega.text = "Caixa de rolhas da adega (R$ %d) — cada visita rende +R$11 a caixa de rolhas da adega colecionava a lembrança de cada garrafa aberta na mesa e o fregues que achava a da caixa de rolhas da adega celebrava a safra do casamento e cada visita rendia prata" % CaixaDeRolhasDaAdega.PRECO_caixarolhas
	botao_caixa_de_rolhas_da_adega.disabled = CaixaDeRolhasDaAdega.comprada or Grana.grana < CaixaDeRolhasDaAdega.PRECO_caixarolhas
	botao_caixa_de_rolhas_da_adega.pressed.connect(func() -> void:
		CaixaDeRolhasDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_de_rolhas_da_adega)
	var botao_tomada_da_lava_roupa_do_quintal := Button.new()
	botao_tomada_da_lava_roupa_do_quintal.text = "Tomada da lava-roupa do quintal (R$ %d) — cada visita rende +R$11 a tomada da lava-roupa do quintal alimentava o tanquinho de domingo pela manhã e a visita que espremia na tomada da lava-roupa do quintal esperava a vez com o balde no pé e cada visita rendia prata" % TomadaDaLavaRoupaDoQuintal.PRECO_tomadalavaroupa
	botao_tomada_da_lava_roupa_do_quintal.disabled = TomadaDaLavaRoupaDoQuintal.comprada or Grana.grana < TomadaDaLavaRoupaDoQuintal.PRECO_tomadalavaroupa
	botao_tomada_da_lava_roupa_do_quintal.pressed.connect(func() -> void:
		TomadaDaLavaRoupaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_tomada_da_lava_roupa_do_quintal)
	var botao_vendedor_de_gelo_do_ponto := Button.new()
	botao_vendedor_de_gelo_do_ponto.text = "Vendedor de gelo do ponto (R$ %d) — cada visita rende +R$11 o vendedor de gelo do ponto chegava de caminhão antes do sol fechar a caixa e a visita que comprava do vendedor de gelo do ponto levava o saco no ombro contando o caminho e cada visita rendia prata" % VendedorDeGeloDoPonto.PRECO_vendogelo
	botao_vendedor_de_gelo_do_ponto.disabled = VendedorDeGeloDoPonto.comprada or Grana.grana < VendedorDeGeloDoPonto.PRECO_vendogelo
	botao_vendedor_de_gelo_do_ponto.pressed.connect(func() -> void:
		VendedorDeGeloDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_vendedor_de_gelo_do_ponto)
	var botao_espelho_da_porta_do_bar := Button.new()
	botao_espelho_da_porta_do_bar.text = "Espelho da porta do bar (R$ %d) — cada visita rende +R$11 o espelho da porta do bar devolvia o peixe antes de entrar e o fregues que conferia o espelho da porta do bar arrumava a gola da camisa pra rodada da noite e cada visita rendia prata" % EspelhoDaPortaDoBar.PRECO_espelhoporta
	botao_espelho_da_porta_do_bar.disabled = EspelhoDaPortaDoBar.comprada or Grana.grana < EspelhoDaPortaDoBar.PRECO_espelhoporta
	botao_espelho_da_porta_do_bar.pressed.connect(func() -> void:
		EspelhoDaPortaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_espelho_da_porta_do_bar)
	var botao_amarelinha_do_meio_fio_da_esquina := Button.new()
	botao_amarelinha_do_meio_fio_da_esquina.text = "Amarelinha do meio-fio da esquina (R$ %d) — cada visita rende +R$11 a amarelinha do meio-fio da esquina pintava a calçada com o giz da tarde e a molecada que jogava na amarelinha do meio-fio da esquina saltava até o céu da palavra e cada visita rendia prata" % AmarelinhaDoMeioFioDaEsquina.PRECO_amarelinha
	botao_amarelinha_do_meio_fio_da_esquina.disabled = AmarelinhaDoMeioFioDaEsquina.comprada or Grana.grana < AmarelinhaDoMeioFioDaEsquina.PRECO_amarelinha
	botao_amarelinha_do_meio_fio_da_esquina.pressed.connect(func() -> void:
		AmarelinhaDoMeioFioDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_amarelinha_do_meio_fio_da_esquina)
	var botao_bica_de_agua_da_adega := Button.new()
	botao_bica_de_agua_da_adega.text = "Bica de água da adega (R$ %d) — cada visita rende +R$11 a bica de água da adega jorrava o pouso da fonte no copo do viajante e o fregues que bebia da bica de água da adega sentava na caixa pra contar a estrada e cada visita rendia prata" % BicaDeAguaDaAdega.PRECO_bicaagua
	botao_bica_de_agua_da_adega.disabled = BicaDeAguaDaAdega.comprada or Grana.grana < BicaDeAguaDaAdega.PRECO_bicaagua
	botao_bica_de_agua_da_adega.pressed.connect(func() -> void:
		BicaDeAguaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_bica_de_agua_da_adega)
	var botao_caixa_de_areia_do_quintal := Button.new()
	botao_caixa_de_areia_do_quintal.text = "Caixa de areia do quintal (R$ %d) — cada visita rende +R$11 a caixa de areia do quintal guardava o castelo da tarde sob o lençol da chuva e a molecada que cavava na caixa de areia do quintal achava o tesouro da moeda antiga e cada visita rendia prata" % CaixaDeAreiaDoQuintal.PRECO_caixaareia
	botao_caixa_de_areia_do_quintal.disabled = CaixaDeAreiaDoQuintal.comprada or Grana.grana < CaixaDeAreiaDoQuintal.PRECO_caixaareia
	botao_caixa_de_areia_do_quintal.pressed.connect(func() -> void:
		CaixaDeAreiaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_de_areia_do_quintal)
	var botao_sacola_de_compras_do_ponto := Button.new()
	botao_sacola_de_compras_do_ponto.text = "Sacola de compras do ponto (R$ %d) — cada visita rende +R$11 a sacola de compras do ponto carregava o enxoval da semana no cabo trançado e a visita que levava a sacola de compras do ponto voltava com o pão pra fora do braço e cada visita rendia prata" % SacolaDeComprasDoPonto.PRECO_sacolacompras
	botao_sacola_de_compras_do_ponto.disabled = SacolaDeComprasDoPonto.comprada or Grana.grana < SacolaDeComprasDoPonto.PRECO_sacolacompras
	botao_sacola_de_compras_do_ponto.pressed.connect(func() -> void:
		SacolaDeComprasDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_sacola_de_compras_do_ponto)
	var botao_abridor_do_bolso_do_bar := Button.new()
	botao_abridor_do_bolso_do_bar.text = "Abridor do bolso do bar (R$ %d) — cada visita rende +R$11 o abridor do bolso do bar estalava a tampa no caixo do avental do dono e o fregues que ouvia o abridor do bolso do bar já erguia a caneca no meio da conversa e cada visita rendia prata" % AbridorDoBolsoDoBar.PRECO_abridorbolso
	botao_abridor_do_bolso_do_bar.disabled = AbridorDoBolsoDoBar.comprada or Grana.grana < AbridorDoBolsoDoBar.PRECO_abridorbolso
	botao_abridor_do_bolso_do_bar.pressed.connect(func() -> void:
		AbridorDoBolsoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_abridor_do_bolso_do_bar)
	var botao_estilingue_da_molecada_da_esquina := Button.new()
	botao_estilingue_da_molecada_da_esquina.text = "Estilingue da molecada da esquina (R$ %d) — cada visita rende +R$11 o estilingue da molecada da esquina mirava a manga do quintal do vizinho do muro e a molecada que puxava o estilingue da molecada da esquina fugia da bronca no pé de vento e cada visita rendia prata" % EstilingueDaMolecadaDaEsquina.PRECO_estilingue
	botao_estilingue_da_molecada_da_esquina.disabled = EstilingueDaMolecadaDaEsquina.comprada or Grana.grana < EstilingueDaMolecadaDaEsquina.PRECO_estilingue
	botao_estilingue_da_molecada_da_esquina.pressed.connect(func() -> void:
		EstilingueDaMolecadaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_estilingue_da_molecada_da_esquina)
	var botao_taca_de_cafe_da_adega := Button.new()
	botao_taca_de_cafe_da_adega.text = "Taça de café da adega (R$ %d) — cada visita rende +R$11 a taça de café da adega aromava o torrado da fazenda no fundo do balcão e o fregues que sorria a taça de café da adega fechava a compra da semana no cheiro e cada visita rendia prata" % TacaDeCafeDaAdega.PRECO_tacacafe
	botao_taca_de_cafe_da_adega.disabled = TacaDeCafeDaAdega.comprada or Grana.grana < TacaDeCafeDaAdega.PRECO_tacacafe
	botao_taca_de_cafe_da_adega.pressed.connect(func() -> void:
		TacaDeCafeDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_taca_de_cafe_da_adega)
	var botao_cama_de_varal_do_quintal := Button.new()
	botao_cama_de_varal_do_quintal.text = "Cama de varal do quintal (R$ %d) — cada visita rende +R$11 a cama de varal do quintal balançava o colchão de sol na rede do pano esticado e a visita que deitava na cama de varal do quintal acordava com o cheiro do almoço e cada visita rendia prata" % CamaDeVaralDoQuintal.PRECO_camavaral
	botao_cama_de_varal_do_quintal.disabled = CamaDeVaralDoQuintal.comprada or Grana.grana < CamaDeVaralDoQuintal.PRECO_camavaral
	botao_cama_de_varal_do_quintal.pressed.connect(func() -> void:
		CamaDeVaralDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cama_de_varal_do_quintal)
	var botao_jornal_da_manha_do_ponto := Button.new()
	botao_jornal_da_manha_do_ponto.text = "Jornal da manhã do ponto (R$ %d) — cada visita rende +R$11 o jornal da manhã do ponto chegava dobrado com o pão na sacola da banca e a visita que lia o jornal da manhã do ponto comentava a manchete antes do café e cada visita rendia prata" % JornalDaManhaDoPonto.PRECO_jornalmanha
	botao_jornal_da_manha_do_ponto.disabled = JornalDaManhaDoPonto.comprada or Grana.grana < JornalDaManhaDoPonto.PRECO_jornalmanha
	botao_jornal_da_manha_do_ponto.pressed.connect(func() -> void:
		JornalDaManhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_jornal_da_manha_do_ponto)
	var botao_cinzeiro_de_lata_do_bar := Button.new()
	botao_cinzeiro_de_lata_do_bar.text = "Cinzeiro de lata do bar (R$ %d) — cada visita rende +R$11 o cinzeiro de lata do bar colecionava as pontas da rodada da noite no balcão do canto e o fregues que apagava no cinzeiro de lata do bar pedia a última antes de ir e cada visita rendia prata" % CinzeiroDeLataDoBar.PRECO_cinzeirolata
	botao_cinzeiro_de_lata_do_bar.disabled = CinzeiroDeLataDoBar.comprada or Grana.grana < CinzeiroDeLataDoBar.PRECO_cinzeirolata
	botao_cinzeiro_de_lata_do_bar.pressed.connect(func() -> void:
		CinzeiroDeLataDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cinzeiro_de_lata_do_bar)
	var botao_flauta_da_banda_da_esquina := Button.new()
	botao_flauta_da_banda_da_esquina.text = "Flauta da banda da esquina (R$ %d) — cada visita rende +R$11 a flauta da banda da esquina ensaiava o dobrado no banco da praça da tarde e a molecada que ouvia a flauta da banda da esquina assobiava a mesma marcha no caminho e cada visita rendia prata" % FlautaDaBandaDaEsquina.PRECO_flautabanda
	botao_flauta_da_banda_da_esquina.disabled = FlautaDaBandaDaEsquina.comprada or Grana.grana < FlautaDaBandaDaEsquina.PRECO_flautabanda
	botao_flauta_da_banda_da_esquina.pressed.connect(func() -> void:
		FlautaDaBandaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_flauta_da_banda_da_esquina)
	var botao_prateleira_de_ervas_da_adega := Button.new()
	botao_prateleira_de_ervas_da_adega.text = "Prateleira de ervas da adega (R$ %d) — cada visita rende +R$11 a prateleira de ervas da adega pendurava o alecrim da serra de cabeça pra baixo e o fregues que escolhia da prateleira de ervas da adega levava o amargo pro chá da noite e cada visita rendia prata" % PrateleiraDeErvasDaAdega.PRECO_prateleiraervas
	botao_prateleira_de_ervas_da_adega.disabled = PrateleiraDeErvasDaAdega.comprada or Grana.grana < PrateleiraDeErvasDaAdega.PRECO_prateleiraervas
	botao_prateleira_de_ervas_da_adega.pressed.connect(func() -> void:
		PrateleiraDeErvasDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_prateleira_de_ervas_da_adega)
	var botao_galinha_dos_ovos_do_quintal := Button.new()
	botao_galinha_dos_ovos_do_quintal.text = "Galinha dos ovos do quintal (R$ %d) — cada visita rende +R$11 a galinha dos ovos do quintal cacarejava o recado da manhã no poleiro da cerca e a molecada que achava o ovo da galinha dos ovos do quintal corria pro bolso da vó e cada visita rendia prata" % GalinhaDosOvosDoQuintal.PRECO_galinhaovos
	botao_galinha_dos_ovos_do_quintal.disabled = GalinhaDosOvosDoQuintal.comprada or Grana.grana < GalinhaDosOvosDoQuintal.PRECO_galinhaovos
	botao_galinha_dos_ovos_do_quintal.pressed.connect(func() -> void:
		GalinhaDosOvosDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_galinha_dos_ovos_do_quintal)
	var botao_calculadora_do_caixa_do_ponto := Button.new()
	botao_calculadora_do_caixa_do_ponto.text = "Calculadora do caixa do ponto (R$ %d) — cada visita rende +R$11 a calculadora do caixa do ponto estalava os números do fechar da noite no balcão do caixa e a visita que ouvia a calculadora do caixa do ponto esperava o troco sem correria e cada visita rendia prata" % CalculadoraDoCaixaDoPonto.PRECO_calculadoracaixa
	botao_calculadora_do_caixa_do_ponto.disabled = CalculadoraDoCaixaDoPonto.comprada or Grana.grana < CalculadoraDoCaixaDoPonto.PRECO_calculadoracaixa
	botao_calculadora_do_caixa_do_ponto.pressed.connect(func() -> void:
		CalculadoraDoCaixaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_calculadora_do_caixa_do_ponto)
	var botao_toalha_de_pano_do_bar := Button.new()
	botao_toalha_de_pano_do_bar.text = "Toalha de pano do bar (R$ %d) — cada visita rende +R$11 a toalha de pano do bar enxugava o balcão entre as rodadas com o gesto de quem conhece cada mancha e o fregues que via a toalha de pano do bar sabia que o balcão era limpo de verdade e cada visita rendia prata" % ToalhaDePanoDoBar.PRECO_toalhapano
	botao_toalha_de_pano_do_bar.disabled = ToalhaDePanoDoBar.comprada or Grana.grana < ToalhaDePanoDoBar.PRECO_toalhapano
	botao_toalha_de_pano_do_bar.pressed.connect(func() -> void:
		ToalhaDePanoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_toalha_de_pano_do_bar)
	var botao_pipa_de_festa_da_esquina := Button.new()
	botao_pipa_de_festa_da_esquina.text = "Pipa de festa da esquina (R$ %d) — cada visita rende +R$11 a pipa de festa da esquina empinava o papel da quermesse no céu do largo e a molecada que soltava a pipa de festa da esquina disputava o céu inteiro com a linha encerada e cada visita rendia prata" % PipaDeFestaDaEsquina.PRECO_pipafesta
	botao_pipa_de_festa_da_esquina.disabled = PipaDeFestaDaEsquina.comprada or Grana.grana < PipaDeFestaDaEsquina.PRECO_pipafesta
	botao_pipa_de_festa_da_esquina.pressed.connect(func() -> void:
		PipaDeFestaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_pipa_de_festa_da_esquina)
	var botao_barril_de_tinta_da_adega := Button.new()
	botao_barril_de_tinta_da_adega.text = "Barril de tinta da adega (R$ %d) — cada visita rende +R$11 o barril de tinta da adega emprestava a cor da fachada nova pro pintor da rua e o fregues que molhava a brocha no barril de tinta da adega pintava a vitrine de domingo e cada visita rendia prata" % BarrilDeTintaDaAdega.PRECO_barriltinta
	botao_barril_de_tinta_da_adega.disabled = BarrilDeTintaDaAdega.comprada or Grana.grana < BarrilDeTintaDaAdega.PRECO_barriltinta
	botao_barril_de_tinta_da_adega.pressed.connect(func() -> void:
		BarrilDeTintaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_barril_de_tinta_da_adega)
	var botao_ralo_do_tanque_do_quintal := Button.new()
	botao_ralo_do_tanque_do_quintal.text = "Ralo do tanque do quintal (R$ %d) — cada visita rende +R$11 o ralo do tanque do quintal engolia a água da roupa com o borbulhar da tarde e a visita que lavava no ralo do tanque do quintal espremia o sabão na pedra do sempre e cada visita rendia prata" % RaloDoTanqueDoQuintal.PRECO_ralotanque
	botao_ralo_do_tanque_do_quintal.disabled = RaloDoTanqueDoQuintal.comprada or Grana.grana < RaloDoTanqueDoQuintal.PRECO_ralotanque
	botao_ralo_do_tanque_do_quintal.pressed.connect(func() -> void:
		RaloDoTanqueDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_ralo_do_tanque_do_quintal)
	var botao_bandeja_de_moedas_do_ponto := Button.new()
	botao_bandeja_de_moedas_do_ponto.text = "Bandeja de moedas do ponto (R$ %d) — cada visita rende +R$11 a bandeja de moedas do ponto guardava o troco do dia com o tilintar do fim da tarde e o fregues que recebia o troco na bandeja de moedas do ponto contava a prata duas vezes com confianca e cada visita rendia prata" % BandejaDeMoedasDoPonto.PRECO_BANDEJAMOEDAS
	botao_bandeja_de_moedas_do_ponto.disabled = BandejaDeMoedasDoPonto.comprada or Grana.grana < BandejaDeMoedasDoPonto.PRECO_BANDEJAMOEDAS
	botao_bandeja_de_moedas_do_ponto.pressed.connect(func() -> void:
		BandejaDeMoedasDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_bandeja_de_moedas_do_ponto)
	var botao_porta_treco_do_bar := Button.new()
	botao_porta_treco_do_bar.text = "Porta treco do bar (R$ %d) — cada visita rende +R$11 o porta treco do bar juntava os palitos e as fichas do balcao no canto de sempre e o fregues que garfava do porta treco do bar achava um petisco perdido que ainda prestava e cada visita rendia prata" % PortaTrecoDoBar.PRECO_PORTATRECO
	botao_porta_treco_do_bar.disabled = PortaTrecoDoBar.comprada or Grana.grana < PortaTrecoDoBar.PRECO_PORTATRECO
	botao_porta_treco_do_bar.pressed.connect(func() -> void:
		PortaTrecoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_treco_do_bar)
	var botao_piao_de_madeira_da_esquina := Button.new()
	botao_piao_de_madeira_da_esquina.text = "Piao de madeira da esquina (R$ %d) — cada visita rende +R$11 o piao de madeira da esquina rodava no chao de terra com o chiado da linha e a molecada que girava o piao de madeira da esquina apostava o recreio inteiro no tempo de roda e cada visita rendia prata" % PiaoDeMadeiraDaEsquina.PRECO_PIAOMADEIRA
	botao_piao_de_madeira_da_esquina.disabled = PiaoDeMadeiraDaEsquina.comprada or Grana.grana < PiaoDeMadeiraDaEsquina.PRECO_PIAOMADEIRA
	botao_piao_de_madeira_da_esquina.pressed.connect(func() -> void:
		PiaoDeMadeiraDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_piao_de_madeira_da_esquina)
	var botao_caixa_de_laranja_da_adega := Button.new()
	botao_caixa_de_laranja_da_adega.text = "Caixa de laranja da adega (R$ %d) — cada visita rende +R$11 a caixa de laranja da adega cheirava o pomar da feira na entrada da loja e o fregues que levava a caixa de laranja da adega espremia o suco de domingo em casa e cada visita rendia prata" % CaixaDeLaranjaDaAdega.PRECO_CAIXALARANJA
	botao_caixa_de_laranja_da_adega.disabled = CaixaDeLaranjaDaAdega.comprada or Grana.grana < CaixaDeLaranjaDaAdega.PRECO_CAIXALARANJA
	botao_caixa_de_laranja_da_adega.pressed.connect(func() -> void:
		CaixaDeLaranjaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_de_laranja_da_adega)
	var botao_varal_de_pregadores_do_quintal := Button.new()
	botao_varal_de_pregadores_do_quintal.text = "Varal de pregadores do quintal (R$ %d) — cada visita rende +R$11 o varal de pregadores do quintal estendia a roupa lavada ao sol da manha e a visita que pendurava no varal de pregadores do quintal tirava a roupa seca sem espinho e cada visita rendia prata" % VaralDePregadoresDoQuintal.PRECO_VARALPREGADORES
	botao_varal_de_pregadores_do_quintal.disabled = VaralDePregadoresDoQuintal.comprada or Grana.grana < VaralDePregadoresDoQuintal.PRECO_VARALPREGADORES
	botao_varal_de_pregadores_do_quintal.pressed.connect(func() -> void:
		VaralDePregadoresDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_varal_de_pregadores_do_quintal)
	var botao_clipe_de_bilhete_do_ponto := Button.new()
	botao_clipe_de_bilhete_do_ponto.text = "Clipe de bilhete do ponto (R$ %d) — cada visita rende +R$11 o clipe de bilhete do ponto prendia os recados do dia na borda do balcao e a visita que lia o clipe de bilhete do ponto nao esquecia o compromisso da semana e cada visita rendia prata" % ClipeDeBilheteDoPonto.PRECO_CLIPEBILHETE
	botao_clipe_de_bilhete_do_ponto.disabled = ClipeDeBilheteDoPonto.comprada or Grana.grana < ClipeDeBilheteDoPonto.PRECO_CLIPEBILHETE
	botao_clipe_de_bilhete_do_ponto.pressed.connect(func() -> void:
		ClipeDeBilheteDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_clipe_de_bilhete_do_ponto)
	var botao_lampada_do_balcao_do_bar := Button.new()
	botao_lampada_do_balcao_do_bar.text = "Lampada do balcao do bar (R$ %d) — cada visita rende +R$11 a lampada do balcao do bar acendia o vidro do fim de tarde com o brilho amarelo do costume e o fregues que encostava na lampada do balcao do bar pedia mais uma rodada na luz e cada visita rendia prata" % LampadaDoBalcaoDoBar.PRECO_LAMPADABALCAO
	botao_lampada_do_balcao_do_bar.disabled = LampadaDoBalcaoDoBar.comprada or Grana.grana < LampadaDoBalcaoDoBar.PRECO_LAMPADABALCAO
	botao_lampada_do_balcao_do_bar.pressed.connect(func() -> void:
		LampadaDoBalcaoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_lampada_do_balcao_do_bar)
	var botao_bandeja_de_amendoim_da_esquina := Button.new()
	botao_bandeja_de_amendoim_da_esquina.text = "Bandeja de amendoim da esquina (R$ %d) — cada visita rende +R$11 a bandeja de amendoim da esquina circulava entre as mesas do largo com o casquinha de sempre e a turma que beliscava a bandeja de amendoim da esquina ficava na conversa ate o sol cair e cada visita rendia prata" % BandejaDeAmendoimDaEsquina.PRECO_BANDEJAAMENDOIM
	botao_bandeja_de_amendoim_da_esquina.disabled = BandejaDeAmendoimDaEsquina.comprada or Grana.grana < BandejaDeAmendoimDaEsquina.PRECO_BANDEJAAMENDOIM
	botao_bandeja_de_amendoim_da_esquina.pressed.connect(func() -> void:
		BandejaDeAmendoimDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_bandeja_de_amendoim_da_esquina)
	var botao_caderno_de_vendas_da_adega := Button.new()
	botao_caderno_de_vendas_da_adega.text = "Caderno de vendas da adega (R$ %d) — cada visita rende +R$11 o caderno de vendas da adega anotava as fiadas do mes com a letra firme do dono e o fregues que olhava no caderno de vendas da adega pagava a fiado sem atraso e cada visita rendia prata" % CadernoDeVendasDaAdega.PRECO_CADERNOVENDAS
	botao_caderno_de_vendas_da_adega.disabled = CadernoDeVendasDaAdega.comprada or Grana.grana < CadernoDeVendasDaAdega.PRECO_CADERNOVENDAS
	botao_caderno_de_vendas_da_adega.pressed.connect(func() -> void:
		CadernoDeVendasDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_caderno_de_vendas_da_adega)
	var botao_cisterna_de_barro_do_quintal := Button.new()
	botao_cisterna_de_barro_do_quintal.text = "Cisterna de barro do quintal (R$ %d) — cada visita rende +R$11 a cisterna de barro do quintal guardava a chuva da estacao pra rega da horta e a visita que buscava agua na cisterna de barro do quintal regava as mudas no fim da tarde e cada visita rendia prata" % CisternaDeBarroDoQuintal.PRECO_CISTERNABARRO
	botao_cisterna_de_barro_do_quintal.disabled = CisternaDeBarroDoQuintal.comprada or Grana.grana < CisternaDeBarroDoQuintal.PRECO_CISTERNABARRO
	botao_cisterna_de_barro_do_quintal.pressed.connect(func() -> void:
		CisternaDeBarroDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cisterna_de_barro_do_quintal)
	var botao_balcao_de_marmore_do_ponto := Button.new()
	botao_balcao_de_marmore_do_ponto.text = "Balcao de marmore do ponto (R$ %d) — cada visita rende +R$11 o balcao de marmore do ponto refrescava o copo da tarde com a pedra fria de sempre e o fregues que encostava o cotovelo no balcao de marmore do ponto ficava no papo ate o giradisco pedir pausa e cada visita rendia prata" % BalcaoDeMarmoreDoPonto.PRECO_BALCAOMARMORE
	botao_balcao_de_marmore_do_ponto.disabled = BalcaoDeMarmoreDoPonto.comprada or Grana.grana < BalcaoDeMarmoreDoPonto.PRECO_BALCAOMARMORE
	botao_balcao_de_marmore_do_ponto.pressed.connect(func() -> void:
		BalcaoDeMarmoreDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_balcao_de_marmore_do_ponto)
	var botao_prensa_de_alface_do_bar := Button.new()
	botao_prensa_de_alface_do_bar.text = "Prensa de alface do bar (R$ %d) — cada visita rende +R$11 a prensa de alface do bar esmagava o folhas do sanduiche da madrugada com o peso do costume e o fregues que mordeu o sanduiche da prensa de alface do bar almoou o lanche inteiro sem resmungo e cada visita rendia prata" % PrensaDeAlfaceDoBar.PRECO_PRENSAALFACE
	botao_prensa_de_alface_do_bar.disabled = PrensaDeAlfaceDoBar.comprada or Grana.grana < PrensaDeAlfaceDoBar.PRECO_PRENSAALFACE
	botao_prensa_de_alface_do_bar.pressed.connect(func() -> void:
		PrensaDeAlfaceDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_prensa_de_alface_do_bar)
	var botao_corda_de_pular_da_esquina := Button.new()
	botao_corda_de_pular_da_esquina.text = "Corda de pular da esquina (R$ %d) — cada visita rende +R$11 a corda de pular da esquina rodava no ritmo do contar da turma no meio da calada e a molecada que saltava a corda de pular da esquina disputava quem errava primeiro e cada visita rendia prata" % CordaDePularDaEsquina.PRECO_CORDAPULAR
	botao_corda_de_pular_da_esquina.disabled = CordaDePularDaEsquina.comprada or Grana.grana < CordaDePularDaEsquina.PRECO_CORDAPULAR
	botao_corda_de_pular_da_esquina.pressed.connect(func() -> void:
		CordaDePularDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_corda_de_pular_da_esquina)
	var botao_balanca_de_pratos_da_adega := Button.new()
	botao_balanca_de_pratos_da_adega.text = "Balanca de pratos da adega (R$ %d) — cada visita rende +R$11 a balanca de pratos da adega pesava a louça da encomenda com o clique do ferro e o fregues que conferia na balanca de pratos da adega levava a dúzia certa sem reclamar e cada visita rendia prata" % BalancaDePratosDaAdega.PRECO_BALANCAPRATOS
	botao_balanca_de_pratos_da_adega.disabled = BalancaDePratosDaAdega.comprada or Grana.grana < BalancaDePratosDaAdega.PRECO_BALANCAPRATOS
	botao_balanca_de_pratos_da_adega.pressed.connect(func() -> void:
		BalancaDePratosDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_balanca_de_pratos_da_adega)
	var botao_bacia_de_ceramica_do_quintal := Button.new()
	botao_bacia_de_ceramica_do_quintal.text = "Bacia de ceramica do quintal (R$ %d) — cada visita rende +R$11 a bacia de ceramica do quintal juntava a agua da chuva pro feijao de amanha e a visita que lavava na bacia de ceramica do quintal esfregava a meia na borda esmaltada e cada visita rendia prata" % BaciaDeCeramicaDoQuintal.PRECO_BACIACERAMICA
	botao_bacia_de_ceramica_do_quintal.disabled = BaciaDeCeramicaDoQuintal.comprada or Grana.grana < BaciaDeCeramicaDoQuintal.PRECO_BACIACERAMICA
	botao_bacia_de_ceramica_do_quintal.pressed.connect(func() -> void:
		BaciaDeCeramicaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_bacia_de_ceramica_do_quintal)
	var botao_luminaria_do_caixa_do_ponto := Button.new()
	botao_luminaria_do_caixa_do_ponto.text = "Luminaria do caixa do ponto (R$ %d) — cada visita rende +R$11 a luminaria do caixa do ponto iluminava o caderno das contas com a luz quente do abajure e a visita que pagava na luminaria do caixa do ponto via o troco cair direito e cada visita rendia prata" % LuminariaDoCaixaDoPonto.PRECO_LUMINARIACAIXA
	botao_luminaria_do_caixa_do_ponto.disabled = LuminariaDoCaixaDoPonto.comprada or Grana.grana < LuminariaDoCaixaDoPonto.PRECO_LUMINARIACAIXA
	botao_luminaria_do_caixa_do_ponto.pressed.connect(func() -> void:
		LuminariaDoCaixaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_luminaria_do_caixa_do_ponto)
	var botao_biombo_do_bar := Button.new()
	botao_biombo_do_bar.text = "Biombo do bar (R$ %d) — cada visita rende +R$11 o biombo do bar separava a mesa do fundo do corre do balcao com a madeira riscada de sempre e o fregues que sentava no biombo do bar contava a vida sem plateia e cada visita rendia prata" % BiomboDoBar.PRECO_BIOMBO
	botao_biombo_do_bar.disabled = BiomboDoBar.comprada or Grana.grana < BiomboDoBar.PRECO_BIOMBO
	botao_biombo_do_bar.pressed.connect(func() -> void:
		BiomboDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_biombo_do_bar)
	var botao_carrinho_de_coco_da_esquina := Button.new()
	botao_carrinho_de_coco_da_esquina.text = "Carrinho de coco da esquina (R$ %d) — cada visita rende +R$11 o carrinho de coco da esquina tocava o sino do gelado na subida do largo e a molecada que corria atras do carrinho de coco da esquina juntava o troco da merenda e cada visita rendia prata" % CarrinhoDeCocoDaEsquina.PRECO_CARRINHOCOCO
	botao_carrinho_de_coco_da_esquina.disabled = CarrinhoDeCocoDaEsquina.comprada or Grana.grana < CarrinhoDeCocoDaEsquina.PRECO_CARRINHOCOCO
	botao_carrinho_de_coco_da_esquina.pressed.connect(func() -> void:
		CarrinhoDeCocoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_carrinho_de_coco_da_esquina)
	var botao_barrica_do_fundo_da_adega := Button.new()
	botao_barrica_do_fundo_da_adega.text = "Barrica do fundo da adega (R$ %d) — cada visita rende +R$11 a barrica do fundo da adega guardava o vinho da colheita com o cheiro da madeira velha e o fregues que provava da barrica do fundo da adega levava a garrafa embrulhada em jornal e cada visita rendia prata" % BarricaDoFundoDaAdega.PRECO_BARRICAFUNDO
	botao_barrica_do_fundo_da_adega.disabled = BarricaDoFundoDaAdega.comprada or Grana.grana < BarricaDoFundoDaAdega.PRECO_BARRICAFUNDO
	botao_barrica_do_fundo_da_adega.pressed.connect(func() -> void:
		BarricaDoFundoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_barrica_do_fundo_da_adega)
	var botao_varanda_do_fundo_do_quintal := Button.new()
	botao_varanda_do_fundo_do_quintal.text = "Varanda do fundo do quintal (R$ %d) — cada visita rende +R$11 a varanda do fundo do quintal pegava a brisa do fim de tarde com a cadeira de palha de sempre e a visita que sentava na varanda do fundo do quintal via o sol cair sem pressa e cada visita rendia prata" % VarandaDoFundoDoQuintal.PRECO_VARANDAFUNDO
	botao_varanda_do_fundo_do_quintal.disabled = VarandaDoFundoDoQuintal.comprada or Grana.grana < VarandaDoFundoDoQuintal.PRECO_VARANDAFUNDO
	botao_varanda_do_fundo_do_quintal.pressed.connect(func() -> void:
		VarandaDoFundoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_varanda_do_fundo_do_quintal)
	var botao_torneira_da_bancada_do_ponto := Button.new()
	botao_torneira_da_bancada_do_ponto.text = "Torneira da bancada do ponto (R$ %d) — cada visita rende +R$11 a torneira da bancada do ponto vertia a agua limpa no ralo da cozinha com o gotejar de sempre e a visita que lavou a mao na torneira da bancada do ponto voltou pra mesa cheiro de sabao e cada visita rendia prata" % TorneiraDaBancadaDoPonto.PRECO_TORNEIRABANCADA
	botao_torneira_da_bancada_do_ponto.disabled = TorneiraDaBancadaDoPonto.comprada or Grana.grana < TorneiraDaBancadaDoPonto.PRECO_TORNEIRABANCADA
	botao_torneira_da_bancada_do_ponto.pressed.connect(func() -> void:
		TorneiraDaBancadaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_torneira_da_bancada_do_ponto)
	var botao_jogo_de_copos_do_bar := Button.new()
	botao_jogo_de_copos_do_bar.text = "Jogo de copos do bar (R$ %d) — cada visita rende +R$11 o jogo de copos do bar brilhou na prateleira com o toque da garrafa e o fregues que brindou no jogo de copos do bar cantou a rodada inteira com a turma e cada visita rendia prata" % JogoDeCoposDoBar.PRECO_JOGOCOPOS
	botao_jogo_de_copos_do_bar.disabled = JogoDeCoposDoBar.comprada or Grana.grana < JogoDeCoposDoBar.PRECO_JOGOCOPOS
	botao_jogo_de_copos_do_bar.pressed.connect(func() -> void:
		JogoDeCoposDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_jogo_de_copos_do_bar)
	var botao_cata_vento_da_esquina := Button.new()
	botao_cata_vento_da_esquina.text = "Cata vento da esquina (R$ %d) — cada visita rende +R$11 o cata vento da esquina girava no poste do corredor com o vento da ladeira e a molecada que contava o cata vento da esquina apostava o turno do vento no recreio e cada visita rendia prata" % CataVentoDaEsquina.PRECO_CATAVENTO
	botao_cata_vento_da_esquina.disabled = CataVentoDaEsquina.comprada or Grana.grana < CataVentoDaEsquina.PRECO_CATAVENTO
	botao_cata_vento_da_esquina.pressed.connect(func() -> void:
		CataVentoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_cata_vento_da_esquina)
	var botao_prateleira_de_tempero_da_adega := Button.new()
	botao_prateleira_de_tempero_da_adega.text = "Prateleira de tempero da adega (R$ %d) — cada visita rende +R$11 a prateleira de tempero da adega cheirava o alecrim do sache da feira e o fregues que catou na prateleira de tempero da adega levou o tempero do domingo pro fogao e cada visita rendia prata" % PrateleiraDeTemperoDaAdega.PRECO_PRATELEIRATEMPERO
	botao_prateleira_de_tempero_da_adega.disabled = PrateleiraDeTemperoDaAdega.comprada or Grana.grana < PrateleiraDeTemperoDaAdega.PRECO_PRATELEIRATEMPERO
	botao_prateleira_de_tempero_da_adega.pressed.connect(func() -> void:
		PrateleiraDeTemperoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_prateleira_de_tempero_da_adega)
	var botao_escadinha_de_madeira_do_quintal := Button.new()
	botao_escadinha_de_madeira_do_quintal.text = "Escadinha de madeira do quintal (R$ %d) — cada visita rende +R$11 a escadinha de madeira do quintal alcançava a manga da copa com o range do degrau e a visita que subiu na escadinha de madeira do quintal colheu a fruta do ponto alto e cada visita rendia prata" % EscadinhaDeMadeiraDoQuintal.PRECO_ESCADINHAMADEIRA
	botao_escadinha_de_madeira_do_quintal.disabled = EscadinhaDeMadeiraDoQuintal.comprada or Grana.grana < EscadinhaDeMadeiraDoQuintal.PRECO_ESCADINHAMADEIRA
	botao_escadinha_de_madeira_do_quintal.pressed.connect(func() -> void:
		EscadinhaDeMadeiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_escadinha_de_madeira_do_quintal)
	var botao_cadeira_de_palha_do_ponto := Button.new()
	botao_cadeira_de_palha_do_ponto.text = "Cadeira de palha do ponto (R$ %d) — cada visita rende +R$11 a cadeira de palha do ponto cedia o peso do fregues com o estalo trançado de sempre e a visita que sentou na cadeira de palha do ponto ficou pro cafe da sobremesa e cada visita rendia prata" % CadeiraDePalhaDoPonto.PRECO_CADEIRAPALHA
	botao_cadeira_de_palha_do_ponto.disabled = CadeiraDePalhaDoPonto.comprada or Grana.grana < CadeiraDePalhaDoPonto.PRECO_CADEIRAPALHA
	botao_cadeira_de_palha_do_ponto.pressed.connect(func() -> void:
		CadeiraDePalhaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_cadeira_de_palha_do_ponto)
	var botao_pilao_do_bar := Button.new()
	botao_pilao_do_bar.text = "Pilao do bar (R$ %d) — cada visita rende +R$11 o pilao do bar socava o alho do tempero com a batida forte e o fregues que ouviu o pilao do bar sabia que o tempero era feito na hora e cada visita rendia prata" % PilaoDoBar.PRECO_PILAO
	botao_pilao_do_bar.disabled = PilaoDoBar.comprada or Grana.grana < PilaoDoBar.PRECO_PILAO
	botao_pilao_do_bar.pressed.connect(func() -> void:
		PilaoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_pilao_do_bar)
	var botao_tabuleta_da_esquina := Button.new()
	botao_tabuleta_da_esquina.text = "Tabuleta da esquina (R$ %d) — cada visita rende +R$11 a tabuleta da esquina balançava na porta do mercadinho com o anuncio da letra em giz e a turma que leu a tabuleta da esquina juntou o troco da merenda e cada visita rendia prata" % TabuletaDaEsquina.PRECO_TABULETA
	botao_tabuleta_da_esquina.disabled = TabuletaDaEsquina.comprada or Grana.grana < TabuletaDaEsquina.PRECO_TABULETA
	botao_tabuleta_da_esquina.pressed.connect(func() -> void:
		TabuletaDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_tabuleta_da_esquina)
	var botao_barril_de_azeite_da_adega := Button.new()
	botao_barril_de_azeite_da_adega.text = "Barril de azeite da adega (R$ %d) — cada visita rende +R$11 o barril de azeite da adega vertia o ouro da colheita na lata da encomenda e o fregues que encheu no barril de azeite da adega levou o tempero da salada da semana e cada visita rendia prata" % BarrilDeAzeiteDaAdega.PRECO_BARRILAZEITE
	botao_barril_de_azeite_da_adega.disabled = BarrilDeAzeiteDaAdega.comprada or Grana.grana < BarrilDeAzeiteDaAdega.PRECO_BARRILAZEITE
	botao_barril_de_azeite_da_adega.pressed.connect(func() -> void:
		BarrilDeAzeiteDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_barril_de_azeite_da_adega)
	var botao_jarra_de_agua_do_quintal := Button.new()
	botao_jarra_de_agua_do_quintal.text = "Jarra de agua do quintal (R$ %d) — cada visita rende +R$11 a jarra de agua do quintal esperava na mesa da cozinha com a frescura do pote de barro e a visita que bebeu da jarra de agua do quintal pediu a receita da limonada e cada visita rendia prata" % JarraDeAguaDoQuintal.PRECO_JARRAAGUA
	botao_jarra_de_agua_do_quintal.disabled = JarraDeAguaDoQuintal.comprada or Grana.grana < JarraDeAguaDoQuintal.PRECO_JARRAAGUA
	botao_jarra_de_agua_do_quintal.pressed.connect(func() -> void:
		JarraDeAguaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_jarra_de_agua_do_quintal)
	var botao_lixeira_do_corredor_do_ponto := Button.new()
	botao_lixeira_do_corredor_do_ponto.text = "Lixeira do corredor do ponto (R$ %d) — cada visita rende +R$11 a lixeira do corredor do ponto recebia o guardanapo do balcão com a tampa que fazia o claque e o fregues que acertou a lixeira do corredor do ponto ganhou o elogio do caixa e cada visita rendia prata" % LixeiraDoCorredorDoPonto.PRECO_LIXEIRACORREDOR
	botao_lixeira_do_corredor_do_ponto.disabled = LixeiraDoCorredorDoPonto.comprada or Grana.grana < LixeiraDoCorredorDoPonto.PRECO_LIXEIRACORREDOR
	botao_lixeira_do_corredor_do_ponto.pressed.connect(func() -> void:
		LixeiraDoCorredorDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_lixeira_do_corredor_do_ponto)
	var botao_tampe_de_baralho_do_bar := Button.new()
	botao_tampe_de_baralho_do_bar.text = "Tampe de baralho do bar (R$ %d) — cada visita rende +R$11 o tampe de baralho do bar estalava na mesa do canto com a caixa gasta de sempre e a dupla que jogou no tampe de baralho do bar levou a madrugada no truque e cada visita rendia prata" % TampeDeBaralhoDoBar.PRECO_TAMPEBARALHO
	botao_tampe_de_baralho_do_bar.disabled = TampeDeBaralhoDoBar.comprada or Grana.grana < TampeDeBaralhoDoBar.PRECO_TAMPEBARALHO
	botao_tampe_de_baralho_do_bar.pressed.connect(func() -> void:
		TampeDeBaralhoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_tampe_de_baralho_do_bar)
	var botao_boneca_de_pano_da_esquina := Button.new()
	botao_boneca_de_pano_da_esquina.text = "Boneca de pano da esquina (R$ %d) — cada visita rende +R$11 a boneca de pano da esquina ficava na vitrine da costureira com o vestido de retalho e a menina que ganhou a boneca de pano da esquina carregou o brinquedo até a escola e cada visita rendia prata" % BonecaDePanoDaEsquina.PRECO_BONECAPANO
	botao_boneca_de_pano_da_esquina.disabled = BonecaDePanoDaEsquina.comprada or Grana.grana < BonecaDePanoDaEsquina.PRECO_BONECAPANO
	botao_boneca_de_pano_da_esquina.pressed.connect(func() -> void:
		BonecaDePanoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_boneca_de_pano_da_esquina)
	var botao_cabaca_da_adega := Button.new()
	botao_cabaca_da_adega.text = "Cabaca da adega (R$ %d) — cada visita rende +R$11 a cabaca da adega servia o caldo da feijoada com a concha de madeira e o fregues que repetiu a cabaca da adega limpou o prato com o pedaço do pão e cada visita rendia prata" % CabacaDaAdega.PRECO_CABACA
	botao_cabaca_da_adega.disabled = CabacaDaAdega.comprada or Grana.grana < CabacaDaAdega.PRECO_CABACA
	botao_cabaca_da_adega.pressed.connect(func() -> void:
		CabacaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_cabaca_da_adega)
	var botao_foice_do_pe_do_quintal := Button.new()
	botao_foice_do_pe_do_quintal.text = "Foice do pe do quintal (R$ %d) — cada visita rende +R$11 a foice do pe do quintal roçava o mato da cerca com o fio amolado da pedra e a visita que ouviu a foice do pe do quintal sentiu o cheiro do mato cortado e cada visita rendia prata" % FoiceDoPeDoQuintal.PRECO_FOICEPE
	botao_foice_do_pe_do_quintal.disabled = FoiceDoPeDoQuintal.comprada or Grana.grana < FoiceDoPeDoQuintal.PRECO_FOICEPE
	botao_foice_do_pe_do_quintal.pressed.connect(func() -> void:
		FoiceDoPeDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_foice_do_pe_do_quintal)
	var botao_porta_chaves_do_ponto := Button.new()
	botao_porta_chaves_do_ponto.text = "Porta chaves do ponto (R$ %d) — cada visita rende +R$11 o porta chaves do ponto pendurava o molho do fundo com o gancho de cortiça e a visita que devolveu o molde no porta chaves do ponto ganhou a confiança do dono e cada visita rendia prata" % PortaChavesDoPonto.PRECO_PORTACHAVES
	botao_porta_chaves_do_ponto.disabled = PortaChavesDoPonto.comprada or Grana.grana < PortaChavesDoPonto.PRECO_PORTACHAVES
	botao_porta_chaves_do_ponto.pressed.connect(func() -> void:
		PortaChavesDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_porta_chaves_do_ponto)
	var botao_geladeira_de_cerveja_do_bar := Button.new()
	botao_geladeira_de_cerveja_do_bar.text = "Geladeira de cerveja do bar (R$ %d) — cada visita rende +R$11 a geladeira de cerveja do bar zumbia no canto do balcão com o vidro embaçado de sempre e o fregues que abriu a geladeira de cerveja do bar achou a última garrafa gelada e cada visita rendia prata" % GeladeiraDeCervejaDoBar.PRECO_GELADEIRACERVEJA
	botao_geladeira_de_cerveja_do_bar.disabled = GeladeiraDeCervejaDoBar.comprada or Grana.grana < GeladeiraDeCervejaDoBar.PRECO_GELADEIRACERVEJA
	botao_geladeira_de_cerveja_do_bar.pressed.connect(func() -> void:
		GeladeiraDeCervejaDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_geladeira_de_cerveja_do_bar)
	var botao_boleador_da_esquina := Button.new()
	botao_boleador_da_esquina.text = "Boleador da esquina (R$ %d) — cada visita rende +R$11 o boleador da esquina rodava na jogada do meio fio com o giro cego da tarde e a molecada que laçou no boleador da esquina trocou a bola emprestada do jogo e cada visita rendia prata" % BoleadorDaEsquina.PRECO_BOLEADOR
	botao_boleador_da_esquina.disabled = BoleadorDaEsquina.comprada or Grana.grana < BoleadorDaEsquina.PRECO_BOLEADOR
	botao_boleador_da_esquina.pressed.connect(func() -> void:
		BoleadorDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_boleador_da_esquina)
	var botao_fardo_de_palha_da_adega := Button.new()
	botao_fardo_de_palha_da_adega.text = "Fardo de palha da adega (R$ %d) — cada visita rende +R$11 o fardo de palha da adega embrulhava a vidraria da entrega com o fio de estopa e o fregues que recebeu o fardo de palha da adega abriu o pacote sem um estalo e cada visita rendia prata" % FardoDePalhaDaAdega.PRECO_FARDOPALHA
	botao_fardo_de_palha_da_adega.disabled = FardoDePalhaDaAdega.comprada or Grana.grana < FardoDePalhaDaAdega.PRECO_FARDOPALHA
	botao_fardo_de_palha_da_adega.pressed.connect(func() -> void:
		FardoDePalhaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_fardo_de_palha_da_adega)
	var botao_curral_das_galinhas_do_quintal := Button.new()
	botao_curral_das_galinhas_do_quintal.text = "Curral das galinhas do quintal (R$ %d) — cada visita rende +R$11 o curral das galinhas do quintal cacarejava no sol da manhã com a porta do poleiro aberta e a visita que alimentou no curral das galinhas do quintal achou o ovo quente do ninho e cada visita rendia prata" % CurralDasGalinhasDoQuintal.PRECO_CURRALGALINHAS
	botao_curral_das_galinhas_do_quintal.disabled = CurralDasGalinhasDoQuintal.comprada or Grana.grana < CurralDasGalinhasDoQuintal.PRECO_CURRALGALINHAS
	botao_curral_das_galinhas_do_quintal.pressed.connect(func() -> void:
		CurralDasGalinhasDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_curral_das_galinhas_do_quintal)
	var botao_campainha_da_porta_do_ponto := Button.new()
	botao_campainha_da_porta_do_ponto.text = "Campainha da porta do ponto (R$ %d) — cada visita rende +R$11 a campainha da porta do ponto tocava o timbre do vidro quando a sineta girava e a visita que entrou pela campainha da porta do ponto foi recebida com o bom dia do dono e cada visita rendia prata" % CampainhaDaPortaDoPonto.PRECO_CAMPAINHAPORTA
	botao_campainha_da_porta_do_ponto.disabled = CampainhaDaPortaDoPonto.comprada or Grana.grana < CampainhaDaPortaDoPonto.PRECO_CAMPAINHAPORTA
	botao_campainha_da_porta_do_ponto.pressed.connect(func() -> void:
		CampainhaDaPortaDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_campainha_da_porta_do_ponto)
	var botao_toalha_de_retalho_do_bar := Button.new()
	botao_toalha_de_retalho_do_bar.text = "Toalha de retalho do bar (R$ %d) — cada visita rende +R$11 a toalha de retalho do bar cobria a mesa do domingo com o remendo colorido da costureira e a turma que almoçou sobre a toalha de retalho do bar fez a festa do almoço em casa e cada visita rendia prata" % ToalhaDeRetalhoDoBar.PRECO_TOALHARETALHO
	botao_toalha_de_retalho_do_bar.disabled = ToalhaDeRetalhoDoBar.comprada or Grana.grana < ToalhaDeRetalhoDoBar.PRECO_TOALHARETALHO
	botao_toalha_de_retalho_do_bar.pressed.connect(func() -> void:
		ToalhaDeRetalhoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_toalha_de_retalho_do_bar)
	var botao_cascalho_da_esquina := Button.new()
	botao_cascalho_da_esquina.text = "Cascalho da esquina (R$ %d) — cada visita rende +R$11 o cascalho da esquina rangeu no degrau da ladeira com o farfalhar da bota e a molecada que brincou no cascalho da esquina juntou a pedrinha lisa da sorte e cada visita rendia prata" % CascalhoDaEsquina.PRECO_CASCALHO
	botao_cascalho_da_esquina.disabled = CascalhoDaEsquina.comprada or Grana.grana < CascalhoDaEsquina.PRECO_CASCALHO
	botao_cascalho_da_esquina.pressed.connect(func() -> void:
		CascalhoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_cascalho_da_esquina)
	var botao_engradado_de_cerveja_vazia_da_adega := Button.new()
	botao_engradado_de_cerveja_vazia_da_adega.text = "Engradado de cerveja vazia da adega (R$ %d) — cada visita rende +R$11 o engradado de cerveja vazia da adega empilhava o retorno da semana com o tilintar do vidro e o fregues que devolveu o engradado de cerveja vazia da adega ganhou o desconto da dúzia e cada visita rendia prata" % EngradadoDeCervejaVaziaDaAdega.PRECO_ENGRADADOVAZIA
	botao_engradado_de_cerveja_vazia_da_adega.disabled = EngradadoDeCervejaVaziaDaAdega.comprada or Grana.grana < EngradadoDeCervejaVaziaDaAdega.PRECO_ENGRADADOVAZIA
	botao_engradado_de_cerveja_vazia_da_adega.pressed.connect(func() -> void:
		EngradadoDeCervejaVaziaDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_engradado_de_cerveja_vazia_da_adega)
	var botao_xique_xique_do_vaso_do_quintal := Button.new()
	botao_xique_xique_do_vaso_do_quintal.text = "Xique xique do vaso do quintal (R$ %d) — cada visita rende +R$11 o xique xique do vaso do quintal aguentava o sol de janeiro com o espinho teimoso de sempre e a visita que regou o xique xique do vaso do quintal cuidou da planta da seca e cada visita rendia prata" % XiqueXiqueDoVasoDoQuintal.PRECO_XIQUEXIQUE
	botao_xique_xique_do_vaso_do_quintal.disabled = XiqueXiqueDoVasoDoQuintal.comprada or Grana.grana < XiqueXiqueDoVasoDoQuintal.PRECO_XIQUEXIQUE
	botao_xique_xique_do_vaso_do_quintal.pressed.connect(func() -> void:
		XiqueXiqueDoVasoDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_xique_xique_do_vaso_do_quintal)
	var botao_calendario_da_parede_do_ponto := Button.new()
	botao_calendario_da_parede_do_ponto.text = "Calendario da parede do ponto (R$ %d) — cada visita rende +R$11 o calendario da parede do ponto marcava a data das contas com o risco da caneta esferográfica e a visita que olhou o calendario da parede do ponto lembrou o vencimento do mês e cada visita rendia prata" % CalendarioDaParedeDoPonto.PRECO_CALENDARIOPAREDE
	botao_calendario_da_parede_do_ponto.disabled = CalendarioDaParedeDoPonto.comprada or Grana.grana < CalendarioDaParedeDoPonto.PRECO_CALENDARIOPAREDE
	botao_calendario_da_parede_do_ponto.pressed.connect(func() -> void:
		CalendarioDaParedeDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_calendario_da_parede_do_ponto)
	var botao_bandeja_de_domingo_do_bar := Button.new()
	botao_bandeja_de_domingo_do_bar.text = "Bandeja de domingo do bar (R$ %d) — cada visita rende +R$11 a bandeja de domingo do bar circulou entre as mesas da feira com o petisco da casa e o fregues que pegou na bandeja de domingo do bar provou o torresmo crocante e cada visita rendia prata" % BandejaDeDomingoDoBar.PRECO_BANDEJADOMINGO
	botao_bandeja_de_domingo_do_bar.disabled = BandejaDeDomingoDoBar.comprada or Grana.grana < BandejaDeDomingoDoBar.PRECO_BANDEJADOMINGO
	botao_bandeja_de_domingo_do_bar.pressed.connect(func() -> void:
		BandejaDeDomingoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_bandeja_de_domingo_do_bar)
	var botao_estilingue_da_esquina := Button.new()
	botao_estilingue_da_esquina.text = "Estilingue da esquina (R$ %d) — cada visita rende +R$11 o estilingue da esquina alvejou a manga do pé do vizinho com o estalo do elástico e a molecada que mirou o estilingue da esquina dividiu a fruta da sorte no meio e cada visita rendia prata" % EstilingueDaEsquina.PRECO_ESTILINGUE
	botao_estilingue_da_esquina.disabled = EstilingueDaEsquina.comprada or Grana.grana < EstilingueDaEsquina.PRECO_ESTILINGUE
	botao_estilingue_da_esquina.pressed.connect(func() -> void:
		EstilingueDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_estilingue_da_esquina)
	var botao_balde_de_gelo_da_adega := Button.new()
	botao_balde_de_gelo_da_adega.text = "Balde de gelo da adega (R$ %d) — cada visita rende +R$11 o balde de gelo da adega resfriou a garrafa da comemoração com o zunido do gelo picado e o fregues que tirou do balde de gelo da adega brindou a conquista da semana e cada visita rendia prata" % BaldeDeGeloDaAdega.PRECO_BALDEGELO
	botao_balde_de_gelo_da_adega.disabled = BaldeDeGeloDaAdega.comprada or Grana.grana < BaldeDeGeloDaAdega.PRECO_BALDEGELO
	botao_balde_de_gelo_da_adega.pressed.connect(func() -> void:
		BaldeDeGeloDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_balde_de_gelo_da_adega)
	var botao_gamela_de_farinha_do_quintal := Button.new()
	botao_gamela_de_farinha_do_quintal.text = "Gamela de farinha do quintal (R$ %d) — cada visita rende +R$11 a gamela de farinha do quintal recebeu a colheita da mandioca com o perfume da casa de farinha e a visita que mexeu na gamela de farinha do quintal sentiu a farinha fresca do dia e cada visita rendia prata" % GamelaDeFarinhaDoQuintal.PRECO_GAMELAFARINHA
	botao_gamela_de_farinha_do_quintal.disabled = GamelaDeFarinhaDoQuintal.comprada or Grana.grana < GamelaDeFarinhaDoQuintal.PRECO_GAMELAFARINHA
	botao_gamela_de_farinha_do_quintal.pressed.connect(func() -> void:
		GamelaDeFarinhaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_gamela_de_farinha_do_quintal)
	var botao_cabide_do_fundo_do_ponto := Button.new()
	botao_cabide_do_fundo_do_ponto.text = "Cabide do fundo do ponto (R$ %d) — cada visita rende +R$11 o cabide do fundo do ponto guardou o paletó do fregues apressado com o gancho de cortiça e a visita que pendurou no cabide do fundo do ponto comeu tranquilo sem segurar o casaco e cada visita rendia prata" % CabideDoFundoDoPonto.PRECO_CABIDEFUNDO
	botao_cabide_do_fundo_do_ponto.disabled = CabideDoFundoDoPonto.comprada or Grana.grana < CabideDoFundoDoPonto.PRECO_CABIDEFUNDO
	botao_cabide_do_fundo_do_ponto.pressed.connect(func() -> void:
		CabideDoFundoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_cabide_do_fundo_do_ponto)
	var botao_coador_de_pano_do_bar := Button.new()
	botao_coador_de_pano_do_bar.text = "Coador de pano do bar (R$ %d) — cada visita rende +R$11 o coador de pano do bar peneirou o café da tarde com o gotejar devagar de sempre e o fregues que esperou o coador de pano do bar bebeu o cafezinho na temperatura certa e cada visita rendia prata" % CoadorDePanoDoBar.PRECO_COADORPANO
	botao_coador_de_pano_do_bar.disabled = CoadorDePanoDoBar.comprada or Grana.grana < CoadorDePanoDoBar.PRECO_COADORPANO
	botao_coador_de_pano_do_bar.pressed.connect(func() -> void:
		CoadorDePanoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_coador_de_pano_do_bar)
	var botao_curva_da_ladeira_da_esquina := Button.new()
	botao_curva_da_ladeira_da_esquina.text = "Curva da ladeira da esquina (R$ %d) — cada visita rende +R$11 a curva da ladeira da esquina ensinou o pedal da descida para os que desafiam o freio e a molecada que gritou na curva da ladeira da esquina viu o ciclista passar voando e cada visita rendia prata" % CurvaDaLadeiraDaEsquina.PRECO_CURVALADEIRA
	botao_curva_da_ladeira_da_esquina.disabled = CurvaDaLadeiraDaEsquina.comprada or Grana.grana < CurvaDaLadeiraDaEsquina.PRECO_CURVALADEIRA
	botao_curva_da_ladeira_da_esquina.pressed.connect(func() -> void:
		CurvaDaLadeiraDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_curva_da_ladeira_da_esquina)
	var botao_caixa_de_fosforo_da_adega := Button.new()
	botao_caixa_de_fosforo_da_adega.text = "Caixa de fosforo da adega (R$ %d) — cada visita rende +R$11 a caixa de fosforo da adega acendeu o lampião do fundo com o riscar do palito e o fregues que comprou a caixa de fosforo da adega acendeu o fogão da janta e cada visita rendia prata" % CaixaDeFosforoDaAdega.PRECO_CAIXAFOSFORO
	botao_caixa_de_fosforo_da_adega.disabled = CaixaDeFosforoDaAdega.comprada or Grana.grana < CaixaDeFosforoDaAdega.PRECO_CAIXAFOSFORO
	botao_caixa_de_fosforo_da_adega.pressed.connect(func() -> void:
		CaixaDeFosforoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_caixa_de_fosforo_da_adega)
	var botao_cipo_do_varal_do_quintal := Button.new()
	botao_cipo_do_varal_do_quintal.text = "Cipo do varal do quintal (R$ %d) — cada visita rende +R$11 o cipo do varal do quintal segurou a roupa da semana com a fibra trançada da mata e a visita que pendurou no cipo do varal do quintal estendeu o uniforme sem prego e cada visita rendia prata" % CipoDoVaralDoQuintal.PRECO_CIPOVARAL
	botao_cipo_do_varal_do_quintal.disabled = CipoDoVaralDoQuintal.comprada or Grana.grana < CipoDoVaralDoQuintal.PRECO_CIPOVARAL
	botao_cipo_do_varal_do_quintal.pressed.connect(func() -> void:
		CipoDoVaralDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cipo_do_varal_do_quintal)
	var botao_armario_de_fundo_do_ponto := Button.new()
	botao_armario_de_fundo_do_ponto.text = "Armario de fundo do ponto (R$ %d) — cada visita rende +R$11 o armario de fundo do ponto guardou a louça da festa com o trinco que range de sempre e a visita que abriu o armario de fundo do ponto achou a xícara pintada da vovó e cada visita rendia prata" % ArmarioDeFundoDoPonto.PRECO_ARMARIOFUNDO
	botao_armario_de_fundo_do_ponto.disabled = ArmarioDeFundoDoPonto.comprada or Grana.grana < ArmarioDeFundoDoPonto.PRECO_ARMARIOFUNDO
	botao_armario_de_fundo_do_ponto.pressed.connect(func() -> void:
		ArmarioDeFundoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_armario_de_fundo_do_ponto)
	var botao_cinzeiro_de_chao_do_bar := Button.new()
	botao_cinzeiro_de_chao_do_bar.text = "Cinzeiro de chao do bar (R$ %d) — cada visita rende +R$11 o cinzeiro de chao do bar recebeu a ponta da conversa demorada com o calor da lata e o fregues que apagou no cinzeiro de chao do bar voltou pra mesa da prosa e cada visita rendia prata" % CinzeiroDeChaoDoBar.PRECO_CINZEIROCHAO
	botao_cinzeiro_de_chao_do_bar.disabled = CinzeiroDeChaoDoBar.comprada or Grana.grana < CinzeiroDeChaoDoBar.PRECO_CINZEIROCHAO
	botao_cinzeiro_de_chao_do_bar.pressed.connect(func() -> void:
		CinzeiroDeChaoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cinzeiro_de_chao_do_bar)
	var botao_poeira_da_esquina := Button.new()
	botao_poeira_da_esquina.text = "Poeira da esquina (R$ %d) — cada visita rende +R$11 a poeira da esquina levantou no rodar da bola com o rastro do time da rua e a molecada que jogou na poeira da esquina marcou o gol do empate no fim e cada visita rendia prata" % PoeiraDaEsquina.PRECO_POEIRA
	botao_poeira_da_esquina.disabled = PoeiraDaEsquina.comprada or Grana.grana < PoeiraDaEsquina.PRECO_POEIRA
	botao_poeira_da_esquina.pressed.connect(func() -> void:
		PoeiraDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_poeira_da_esquina)
	var botao_rolha_de_vidro_da_adega := Button.new()
	botao_rolha_de_vidro_da_adega.text = "Rolha de vidro da adega (R$ %d) — cada visita rende +R$11 a rolha de vidro da adega fechou o vinho da guarda com o estalo de vidro lapidado e o fregues que guardou a rolha de vidro da adega colecionou a data da colheita e cada visita rendia prata" % RolhaDeVidroDaAdega.PRECO_ROLHAVIDRO
	botao_rolha_de_vidro_da_adega.disabled = RolhaDeVidroDaAdega.comprada or Grana.grana < RolhaDeVidroDaAdega.PRECO_ROLHAVIDRO
	botao_rolha_de_vidro_da_adega.pressed.connect(func() -> void:
		RolhaDeVidroDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_rolha_de_vidro_da_adega)
	var botao_cerca_de_estaca_do_quintal := Button.new()
	botao_cerca_de_estaca_do_quintal.text = "Cerca de estaca do quintal (R$ %d) — cada visita rende +R$11 a cerca de estaca do quintal marcou o limite do pomar com a madeira encardida de sempre e a visita que apoiou na cerca de estaca do quintal olhou a horta do vizinho e cada visita rendia prata" % CercaDeEstacaDoQuintal.PRECO_CERCAESTACA
	botao_cerca_de_estaca_do_quintal.disabled = CercaDeEstacaDoQuintal.comprada or Grana.grana < CercaDeEstacaDoQuintal.PRECO_CERCAESTACA
	botao_cerca_de_estaca_do_quintal.pressed.connect(func() -> void:
		CercaDeEstacaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_cerca_de_estaca_do_quintal)
	var botao_prateleira_de_especias_do_ponto := Button.new()
	botao_prateleira_de_especias_do_ponto.text = "Prateleira de especiarias do ponto (R$ %d) — cada visita rende +R$11 a prateleira de especiarias do ponto guardou o cheiro da cozinha com os potinhos etiquetados de sempre e a visita que farejou a prateleira de especiarias do ponto e cada visita rendia prata" % PrateleiraDeEspeciasDoPonto.PRECO_PRATELEIRAESPECIAS
	botao_prateleira_de_especias_do_ponto.disabled = PrateleiraDeEspeciasDoPonto.comprada or Grana.grana < PrateleiraDeEspeciasDoPonto.PRECO_PRATELEIRAESPECIAS
	botao_prateleira_de_especias_do_ponto.pressed.connect(func() -> void:
		PrateleiraDeEspeciasDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_prateleira_de_especias_do_ponto)
	var botao_cardapio_a_mao_do_bar := Button.new()
	botao_cardapio_a_mao_do_bar.text = "Cardapio a mao do bar (R$ %d) — cada visita rende +R$11 o cardapio a mao do bar circulou entre as mesas com as paginas amassadas de sempre e o fregues que escolheu no cardapio a mao do bar e cada visita rendia prata" % CardapioAMaoDoBar.PRECO_CARDAPIOAMAO
	botao_cardapio_a_mao_do_bar.disabled = CardapioAMaoDoBar.comprada or Grana.grana < CardapioAMaoDoBar.PRECO_CARDAPIOAMAO
	botao_cardapio_a_mao_do_bar.pressed.connect(func() -> void:
		CardapioAMaoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_cardapio_a_mao_do_bar)
	var botao_muro_pintado_da_esquina := Button.new()
	botao_muro_pintado_da_esquina.text = "Muro pintado da esquina (R$ %d) — cada visita rende +R$11 o muro pintado da esquina ganhou um grafite novo no domingo com as latas espalhadas de sempre e a molecada que desenhou no muro pintado da esquina e cada visita rendia prata" % MuroPintadoDaEsquina.PRECO_MUROPINTADO
	botao_muro_pintado_da_esquina.disabled = MuroPintadoDaEsquina.comprada or Grana.grana < MuroPintadoDaEsquina.PRECO_MUROPINTADO
	botao_muro_pintado_da_esquina.pressed.connect(func() -> void:
		MuroPintadoDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_muro_pintado_da_esquina)
	var botao_pipa_de_vinho_da_adega := Button.new()
	botao_pipa_de_vinho_da_adega.text = "Pipa de vinho da adega (R$ %d) — cada visita rende +R$11 a pipa de vinho da adega descansou na sombra da casa com as argolas firmes de sempre e o fregues que provou da pipa de vinho da adega e cada visita rendia prata" % PipaDeVinhoDaAdega.PRECO_PIPAVINHO
	botao_pipa_de_vinho_da_adega.disabled = PipaDeVinhoDaAdega.comprada or Grana.grana < PipaDeVinhoDaAdega.PRECO_PIPAVINHO
	botao_pipa_de_vinho_da_adega.pressed.connect(func() -> void:
		PipaDeVinhoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_pipa_de_vinho_da_adega)
	var botao_gangorra_de_tabela_do_quintal := Button.new()
	botao_gangorra_de_tabela_do_quintal.text = "Gangorra de tabela do quintal (R$ %d) — cada visita rende +R$11 a gangorra de tabela do quintal balancou na brincadeira das criancas com a tábua remendada de sempre e a visita que sentou na gangorra de tabela do quintal e cada visita rendia prata" % GangorraDeTabelaDoQuintal.PRECO_GANGORRATABELA
	botao_gangorra_de_tabela_do_quintal.disabled = GangorraDeTabelaDoQuintal.comprada or Grana.grana < GangorraDeTabelaDoQuintal.PRECO_GANGORRATABELA
	botao_gangorra_de_tabela_do_quintal.pressed.connect(func() -> void:
		GangorraDeTabelaDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_gangorra_de_tabela_do_quintal)
	var botao_sineta_do_balcao_do_ponto := Button.new()
	botao_sineta_do_balcao_do_ponto.text = "Sineta do balcao do ponto (R$ %d) — cada visita rende +R$11 a sineta do balcao do ponto tocou na entrada do fregues com o badalo limpo de sempre e a visita que chamou a sineta do balcao do ponto e cada visita rendia prata" % SinetaDoBalcaoDoPonto.PRECO_SINETABALCAO
	botao_sineta_do_balcao_do_ponto.disabled = SinetaDoBalcaoDoPonto.comprada or Grana.grana < SinetaDoBalcaoDoPonto.PRECO_SINETABALCAO
	botao_sineta_do_balcao_do_ponto.pressed.connect(func() -> void:
		SinetaDoBalcaoDoPonto.comprar()
		_atualizar())
	_acoes.add_child(botao_sineta_do_balcao_do_ponto)
	var botao_petisco_de_palito_do_bar := Button.new()
	botao_petisco_de_palito_do_bar.text = "Petisco de palito do bar (R$ %d) — cada visita rende +R$11 o petisco de palito do bar rodou na mesa da rodada com o palito atravesado de sempre e o fregues que beliscou o petisco de palito do bar e cada visita rendia prata" % PetiscoDePalitoDoBar.PRECO_PETISCOPALITO
	botao_petisco_de_palito_do_bar.disabled = PetiscoDePalitoDoBar.comprada or Grana.grana < PetiscoDePalitoDoBar.PRECO_PETISCOPALITO
	botao_petisco_de_palito_do_bar.pressed.connect(func() -> void:
		PetiscoDePalitoDoBar.comprar()
		_atualizar())
	_acoes.add_child(botao_petisco_de_palito_do_bar)
	var botao_banco_de_pedra_da_esquina := Button.new()
	botao_banco_de_pedra_da_esquina.text = "Banco de pedra da esquina (R$ %d) — cada visita rende +R$11 o banco de pedra da esquina esfriou no fim da tarde com a pedra lisa de sempre e a turma que conversou no banco de pedra da esquina e cada visita rendia prata" % BancoDePedraDaEsquina.PRECO_BANCOPEDRA
	botao_banco_de_pedra_da_esquina.disabled = BancoDePedraDaEsquina.comprada or Grana.grana < BancoDePedraDaEsquina.PRECO_BANCOPEDRA
	botao_banco_de_pedra_da_esquina.pressed.connect(func() -> void:
		BancoDePedraDaEsquina.comprar()
		_atualizar())
	_acoes.add_child(botao_banco_de_pedra_da_esquina)
	var botao_alambique_de_vo_da_adega := Button.new()
	botao_alambique_de_vo_da_adega.text = "Alambique da vo da adega (R$ %d) — cada visita rende +R$11 o alambique da vo da adega borbulhou na cozinha do fundo com o cobre enegrecido de sempre e o fregues que provou o destilado do alambique da vo da adega e cada visita rendia prata" % AlambiqueDeVoDaAdega.PRECO_ALAMBIQUEVO
	botao_alambique_de_vo_da_adega.disabled = AlambiqueDeVoDaAdega.comprada or Grana.grana < AlambiqueDeVoDaAdega.PRECO_ALAMBIQUEVO
	botao_alambique_de_vo_da_adega.pressed.connect(func() -> void:
		AlambiqueDeVoDaAdega.comprar()
		_atualizar())
	_acoes.add_child(botao_alambique_de_vo_da_adega)
	var botao_chiqueiro_de_madeira_do_quintal := Button.new()
	botao_chiqueiro_de_madeira_do_quintal.text = "Chiqueiro de madeira do quintal (R$ %d) — cada visita rende +R$11 o chiqueiro de madeira do quintal abrigou a cria da vovo com as tábuas largas de sempre e a visita que alimentou o chiqueiro de madeira do quintal e cada visita rendia prata" % ChiqueiroDeMadeiraDoQuintal.PRECO_CHIQUEIROMADEIRA
	botao_chiqueiro_de_madeira_do_quintal.disabled = ChiqueiroDeMadeiraDoQuintal.comprada or Grana.grana < ChiqueiroDeMadeiraDoQuintal.PRECO_CHIQUEIROMADEIRA
	botao_chiqueiro_de_madeira_do_quintal.pressed.connect(func() -> void:
		ChiqueiroDeMadeiraDoQuintal.comprar()
		_atualizar())
	_acoes.add_child(botao_chiqueiro_de_madeira_do_quintal)
	var aviso := Button.new()
	aviso.text = "SOLTAR O AVISO (R$ %d) — o Calor congela 60s" % 80
	aviso.disabled = AvisoDaBrisa.congelado() or Grana.grana < 80
	aviso.pressed.connect(func() -> void:
		if Grana.gastar(80):
			AvisoDaBrisa.soltar()
		_atualizar())
	_acoes.add_child(aviso)
	var cartaz := Button.new()
	cartaz.text = "CARTAZ DO SET (R$ %d) — venda paga +15%% por 2 min" % CartazDoSet.PRECO_CARTAZ
	cartaz.disabled = CartazDoSet.ativo() or Grana.grana < CartazDoSet.PRECO_CARTAZ
	cartaz.pressed.connect(func() -> void:
		CartazDoSet.pendurar()
		_atualizar())
	_acoes.add_child(cartaz)
	var tenis := Button.new()
	tenis.text = "TENIS NOVO (R$ %d) — +20%% de velocidade" % TenisNovo.PRECO_TENIS
	tenis.disabled = TenisNovo.no_pe or Grana.grana < TenisNovo.PRECO_TENIS
	tenis.pressed.connect(func() -> void:
		TenisNovo.comprar()
		_atualizar())
	_acoes.add_child(tenis)

func _tela_inicio() -> void:
	_titulo.text = "NINO D SCOTT"
	var texto := "Grana: %s\n%s\nBrisa: %d\nSementes: %d\n%s\nEquipe: %s\nTemporada: %d\n\nRespeito e historia se constroem no rhitmo da brisa." % [
		Grana.formatar(), Grana.formatar_suja(), Grana.brisa, Grana.sementes,
		Calor.rotulo(), Gangue.equipe_texto(), Temporadas.numero]
	if Bicos.nivel > 0:
		texto += "\nBicos: nivel %d" % Bicos.nivel
	if Grana.brisa >= LoteDoAtacado.LOTE_MINIMO:
		texto += "\n\nLOTE DO ATACADO: o grande cliente leva %d de brisa por R$ %d." % [
			Grana.brisa, LoteDoAtacado.preco_do_lote(Grana.brisa)]
		texto += "\nMenos que na esquina, mas na hora. E a Da Mare sente o movimento."
		var lote := Button.new()
		lote.text = "vender o lote todo (R$ %d)" % LoteDoAtacado.preco_do_lote(Grana.brisa)
		lote.pressed.connect(func() -> void:
			LoteDoAtacado.vender(Grana.brisa)
			_atualizar())
		_acoes.add_child(lote)
	if PontoFumeway.fundou_algum and Gangue.contratados.size() >= FazendaDoPonto.MEMBROS_MINIMO:
		texto += "\nFazenda do ponto: %d ciclos colhidos" % FazendaDoPonto.ciclos
	texto += "\nPrecinho da rua: %d%%" % int(PrecoDaRua.fator_preco() * 100.0)
	texto += "\nTurno: %s" % TurnosDaCidade.rotulo()
	texto += "\n\nOLEO DO SET: 3 de brisa viram 1 oleo. Oleo so vende no Baile (R$ %d).\nBrisa: %d | Oleo no bolso: %d" % [
		OleoDoSet.PRECO_OLEO, Grana.brisa, OleoDoSet.oleo]
	if Grana.brisa >= PeneiraDeTela.brisa_por_oleo():
		var refinar := Button.new()
		refinar.text = "refinar %d brisa em 1 oleo" % PeneiraDeTela.brisa_por_oleo()
		refinar.pressed.connect(func() -> void:
			OleoDoSet.converter()
			_atualizar())
		_acoes.add_child(refinar)
	_corpo.text = texto

func _tela_banco() -> void:
	_titulo.text = "BANCO DA BRISA"
	var taxa := TAXA_LAVAGEM_CELULAR + TurbinaDaLavagem.ganho_taxa()
	var quem := "na corridorsinho (70%)"
	if Bicos.nivel >= NIVEL_BICOS_PARA_COMENDADOR:
		taxa = TAXA_LAVAGEM_COMENDADOR + TurbinaDaLavagem.ganho_taxa()
		quem = "no Comendador (85%)"
	_corpo.text = "Suja: %s\n\nLavando pelo celular (%s) vira %s limpos.\nNo lugar certo do bico rende mais: vale a pena ir pessoalmente.\n\n[Botao] Lavar tudo pelo celular" % [
		Grana.formatar_suja(), quem, "R$ %d" % int(Grana.grana_suja * taxa)]
	var lavar := Button.new()
	lavar.text = "lavar pelo celular (%d%%)" % int(taxa * 100.0)
	lavar.pressed.connect(_lavar.bind(taxa))
	_acoes.add_child(lavar)
	_corpo.text += "\n\nQuem manda no bico sabe: lavar no lugar certo rende mais."
	_corpo.text += "\n\nCOFRE DO PONTO: %d/%d\nO que ta no cofre a policia nao apreende. So que cofre parado nao fecha negocio." % [
		CofreDoPonto.valor, CofreDoPonto.teto()]
	var metade := maxi(Grana.grana / 2, 1)
	var guardar := Button.new()
	guardar.text = "guardar metade da carteira (R$ %d)" % mini(metade, CofreDoPonto.teto() - CofreDoPonto.valor)
	guardar.pressed.connect(_guardar_no_cofre)
	_acoes.add_child(guardar)
	var sacar := Button.new()
	sacar.text = "sacar tudo do cofre (R$ %d)" % CofreDoPonto.valor
	sacar.disabled = CofreDoPonto.valor <= 0
	sacar.pressed.connect(_sacar_do_cofre)
	_acoes.add_child(sacar)
	if not CofreDoPonto.ampliado:
		var ampliar := Button.new()
		ampliar.text = "ampliar o cofre (R$ %d) — teto %d" % [CofreDoPonto.PRECO_AMPLIACAO, CofreDoPonto.TETO_AMPLIADO]
		ampliar.disabled = Grana.grana < CofreDoPonto.PRECO_AMPLIACAO
		ampliar.pressed.connect(func() -> void:
			CofreDoPonto.ampliar()
			_atualizar())
		_acoes.add_child(ampliar)
	var fiado := Button.new()
	fiado.text = "pedir fiado do Corredor (R$ %d)" % FiadoDoCorredor.disponivel()
	fiado.disabled = FiadoDoCorredor.principal > 0 or FiadoDoCorredor.disponivel() <= 0
	fiado.pressed.connect(func() -> void:
		FiadoDoCorredor.pedir(FiadoDoCorredor.disponivel())
		_atualizar())
	_acoes.add_child(fiado)
	if FiadoDoCorredor.divida > 0:
		var estado := "EM DIA" if not FiadoDoCorredor.em_atraso() else "ATRASADO — cobranca vem"
		_corpo.text += "\n\nFIADO DO CORREDOR: %s em divida (%s)" % [
			"R$ %d" % FiadoDoCorredor.divida, estado]
		var quitar := Button.new()
		quitar.text = "pagar a divida (R$ %d)" % FiadoDoCorredor.divida
		quitar.disabled = Grana.grana < FiadoDoCorredor.divida
		quitar.pressed.connect(func() -> void:
			FiadoDoCorredor.pagar()
			_atualizar())
		_acoes.add_child(quitar)
		if not BocaDoCorredor.fechada:
			var boca := Button.new()
			boca.text = "fechar a boca do Corredor (R$ %d) — divida para de crescer" % BocaDoCorredor.PRECO_BOCA
			boca.disabled = Grana.grana < BocaDoCorredor.PRECO_BOCA
			boca.pressed.connect(func() -> void:
				BocaDoCorredor.fechar()
				_atualizar())
			_acoes.add_child(boca)
	var seguro_txt := "coberta" if SeguroDoSet.cobertura else "sem cobertura"
	_corpo.text += "\n\nSEGURO DO SET (R$ %d): a proxima zefa devolve metade da perda. Cobre uma apreensao so (%s)." % [SeguroDoSet.PRECO_APOLICE, seguro_txt]
	var seguro := Button.new()
	seguro.text = "comprar a apolice (R$ %d)" % SeguroDoSet.PRECO_APOLICE
	seguro.disabled = SeguroDoSet.cobertura or Grana.grana < SeguroDoSet.PRECO_APOLICE
	seguro.pressed.connect(func() -> void:
		SeguroDoSet.comprar()
		_atualizar())
	_acoes.add_child(seguro)

func _guardar_no_cofre() -> void:
	var metade := maxi(Grana.grana / 2, 1)
	CofreDoPonto.guardar(metade)
	_atualizar()

func _sacar_do_cofre() -> void:
	CofreDoPonto.sacar(CofreDoPonto.valor)
	_atualizar()

func _lavar(taxa: float) -> void:
	if Grana.grana_suja <= 0:
		return
	var limpos := int(Grana.grana_suja * taxa)
	Grana.grana += limpos
	Grana.grana_suja = 0
	_atualizar()

func _tela_casa() -> void:
	_titulo.text = "MORADIA"
	_corpo.text = "Atual: %s\n%s\n\nMoradia melhor gera menos Calor e o quintal rende mais.\n\"Vai mudando de casa em casa, mas vai ter mais ganho.\"" % [
		Moradias.atual, Moradias.FICHAS[Moradias.atual]]
	var proxima := Moradias.seguinte()
	if proxima.is_empty():
		var topo := Button.new()
		topo.text = "ja mora no topo"
		topo.disabled = true
		_acoes.add_child(topo)
		return
	var mudar := Button.new()
	mudar.text = "mudar pra %s (R$ %d)" % [proxima, Moradias.preco_seguinte()]
	mudar.pressed.connect(func() -> void:
		Moradias.mudar()
		_atualizar())
	_acoes.add_child(mudar)

func _tela_contatos() -> void:
	_titulo.text = "CONTATOS"
	var texto := ""
	for c in CONTATOS:
		texto += c + "\n\n"
	texto += "Ninguem atende estranho. So fala do que ta feito."
	var equipe := ""
	for nome in Gangue.ORDEM:
		if Gangue.contratados.has(nome):
			equipe += "\n%s (vinculo %d/%d): \"%s\"" % [
				nome, Vinculos.nivel(nome), Vinculos.NIVEL_MAXIMO, Vinculos.fala(nome)]
	if not equipe.is_empty():
		texto += "\n\nEQUIPE SMOKE WAY:" + equipe
		texto += "\n\nENCOMENDA DA EQUIPE: manda %d de brisa na rua, volta %s em grana. Calor alto pode virar blitz." % [
			EncomendaDaEquipe.LOTE, "R$ %d" % EncomendaDaEquipe.preco_prometido()]
		if EncomendaDaEquipe.em_andamento:
			texto += "\nEncomenda na rua (faltam %ds)..." % EncomendaDaEquipe.segundos_restantes()
		elif not EncomendaDaEquipe.resultado.is_empty():
			texto += "\n%s" % EncomendaDaEquipe.resultado
		var mandar := Button.new()
		mandar.text = "mandar a equipe vender %d" % EncomendaDaEquipe.LOTE
		mandar.disabled = EncomendaDaEquipe.em_andamento or Grana.brisa < EncomendaDaEquipe.LOTE or Gangue.contratados.is_empty()
		mandar.pressed.connect(func() -> void:
			EncomendaDaEquipe.mandar()
			_atualizar())
		_acoes.add_child(mandar)
	if Calor.nivel > 0.0:
		texto += "\n\nPALMADA DO SOLDADO: a ronda fecha o olho hoje por R$ %d." % PalmadaDoSoldado.preco()
		var palmada := Button.new()
		palmada.text = "pagar a palmada (R$ %d)" % PalmadaDoSoldado.preco()
		palmada.disabled = Grana.grana < PalmadaDoSoldado.preco()
		palmada.pressed.connect(func() -> void:
			PalmadaDoSoldado.pagar()
			_atualizar())
		_acoes.add_child(palmada)
	if not Gangue.contratados.is_empty():
		texto += "\n\nBANQUETE DO SET: churrasco pra equipe inteira, R$ %d a cabeca. Cada servidor sobe de vinculo." % BanqueteDoSet.CUSTO_POR_CABECA
		var banquete := Button.new()
		banquete.text = "servir o banquete (R$ %d)" % BanqueteDoSet.custo()
		banquete.disabled = Grana.grana < BanqueteDoSet.custo()
		banquete.pressed.connect(func() -> void:
			BanqueteDoSet.servir()
			_atualizar())
		_acoes.add_child(banquete)
		texto += "\n\nMUTIRAO DA FAXINA: a equipe lava o ponto inteiro por R$ %d — %d de Calor fora de uma vez. Descanso de %d min depois." % [
			MutiraoDaFaxina.CUSTO_MUTIRAO, int(MutiraoDaFaxina.CALOR_REMOVIDO), int(MutiraoDaFaxina.COOLDOWN_MS / 60000)]
		if not MutiraoDaFaxina.pode_chamar():
			texto += "\nEquipe pequena demais, Calor zerado ou galera descansando (faltam %ds)..." % MutiraoDaFaxina.segundos_restantes()
		var mutirao := Button.new()
		mutirao.text = "chamar o mutirao (R$ %d)" % MutiraoDaFaxina.CUSTO_MUTIRAO
		mutirao.disabled = not MutiraoDaFaxina.pode_chamar() or Grana.grana < MutiraoDaFaxina.CUSTO_MUTIRAO
		mutirao.pressed.connect(func() -> void:
			MutiraoDaFaxina.chamar()
			_atualizar())
		_acoes.add_child(mutirao)
	_corpo.text = texto

func _tela_midia() -> void:
	_titulo.text = "MIDIA"
	var radio := get_node_or_null("../RadioDoNino")
	if radio == null:
		_corpo.text = "Radio sumiu. Tua sorte que o silencio tambem e brisa."
		return
	_corpo.text = "Radio da Brisa no controle remoto."
	var trocar := Button.new()
	trocar.text = "trocar estacao"
	trocar.pressed.connect(func() -> void:
		radio._trocar_estacao()
		_atualizar())
	_acoes.add_child(trocar)
	var play := Button.new()
	play.text = "play / pausa"
	play.pressed.connect(func() -> void:
		radio._alternar_play()
		_atualizar())
	_acoes.add_child(play)
	var proxima := Button.new()
	proxima.text = "proxima faixa"
	proxima.pressed.connect(func() -> void:
		radio._proxima_faixa()
		_atualizar())
	_acoes.add_child(proxima)

func _tela_chefao() -> void:
	_titulo.text = "CONTRATOS DO COMENDADOR"
	if not Comendador.alianca:
		_corpo.text = "Sem alianca com o Comendador Baiao, sem contrato. Faz teu nome primeiro."
		return
	if ContratosDoChefao.ativos.is_empty():
		_corpo.text = "Nenhum contrato na mesa. O Comendador abre outros quando der."
		return
	var linhas := ""
	for id in ContratosDoChefao.ativos.keys():
		var c: Dictionary = ContratosDoChefao.ativos[id]
		var sobra := maxi(0, int(c["fim"]) - Time.get_ticks_msec()) / 1000
		linhas += "%s: %d/%d (faltam %ds) — paga %s\n" % [
			c["tipo"], c["progresso"], c["objetivo"], sobra,
			"R$ %d" % ContratosDoChefao.pagamento(c["tipo"])]
	_corpo.text = linhas
	for id in ContratosDoChefao.ativos.keys():
		var pronto := ContratosDoChefao.completou(id)
		var entregar := Button.new()
		entregar.text = "entregar contrato %s%s" % [id, " (PRONTO)" if pronto else ""]
		entregar.disabled = not pronto
		entregar.pressed.connect(func() -> void:
			ContratosDoChefao.cumprir(id)
			_atualizar())
		_acoes.add_child(entregar)

func _tela_ajustes() -> void:
	_titulo.text = "AJUSTES"
	var volume := HSlider.new()
	volume.min_value = 0.0
	volume.max_value = 1.0
	volume.step = 0.05
	volume.value = GlobalSettings.master_volume
	volume.value_changed.connect(func(v: float) -> void:
		GlobalSettings.master_volume = v
		GlobalSettings.save_settings())
	_corpo.text = "Volume geral:"
	_acoes.add_child(volume)
	var sombra := Button.new()
	sombra.text = "sombras: " + ("ligadas" if GlobalSettings.shadows_enabled else "desligadas")
	sombra.pressed.connect(func() -> void:
		GlobalSettings.shadows_enabled = not GlobalSettings.shadows_enabled
		GlobalSettings.save_settings()
		_atualizar())
	_acoes.add_child(sombra)
