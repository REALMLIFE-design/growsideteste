extends Node3D
class_name BaileDoSet

## O Baile do Set. De minuto em minuto a quebrada se junta no set:
## enquanto o baile rola, o Levi vende premium (quem ta na danca paga
## mais), marca respeito com o Comendador e sente o Calor subir —
## baile cheio tem olho de policial tambem. Entre um baile e outro,
## o set fica quieto.

const CICLO_BAILE := 300.0
const DURACAO_BAILE := 90.0
const ENTRADA := 50
const PRECO_PREMIUM := 1.5
const CUSTO_MARCAR := 100
const RESPEITO_POR_MARCA := 1
const CALOR_VENDA_BAILE := 5.0

static var visitas := 0

var _tempo_ciclo := 0.0
var _segundo_aviso := -1
var _pago := false
var _player_perto := false
var _ocupado := false
var _cliente := ""
var _totem: Label3D
var _hud: CanvasLayer
var _aviso: Label
var _prompt: Label
var _botao_entrada: Button
var _botao_vender: Button
var _botao_oleo: Button
var _botao_marcar: Button
var _botao_repor: Button
var _botao_gelada: Button
var _botao_rifa: Button

func _ready() -> void:
	var piso := MeshInstance3D.new()
	var chao := BoxMesh.new()
	chao.size = Vector3(10.0, 0.2, 10.0)
	piso.mesh = chao
	piso.position.y = 0.1
	add_child(piso)

	for offset in [Vector3(-5.5, 1.0, -5.5), Vector3(5.5, 1.0, 5.5)]:
		var caixa_som := MeshInstance3D.new()
		var corpo := BoxMesh.new()
		corpo.size = Vector3(1.2, 2.0, 1.2)
		caixa_som.mesh = corpo
		caixa_som.position = offset
		add_child(caixa_som)

	_totem = Label3D.new()
	_totem.text = "O SET"
	_totem.font_size = 96
	_totem.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	_totem.position.y = 4.0
	add_child(_totem)

	var area := Area3D.new()
	area.monitoring = true
	var forma := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(12.0, 3.0, 12.0)
	forma.shape = shape
	area.add_child(forma)
	area.body_entered.connect(_entrou)
	area.body_exited.connect(_saiu)
	add_child(area)

	_montar_hud()
	_cliente = Clientela.proximo_cliente()
	_atualizar_aviso()

func _montar_hud() -> void:
	_hud = CanvasLayer.new()
	_hud.layer = 44
	add_child(_hud)

	_aviso = Label.new()
	_aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_aviso.add_theme_font_size_override("font_size", 24)
	_aviso.set_anchors_preset(Control.PRESET_CENTER_TOP)
	_aviso.offset_top = 40.0
	_aviso.offset_bottom = 80.0
	_hud.add_child(_aviso)

	_prompt = Label.new()
	_prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_prompt.add_theme_font_size_override("font_size", 24)
	_prompt.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	_prompt.offset_top = -160.0
	_prompt.offset_bottom = -120.0
	_prompt.visible = false
	_hud.add_child(_prompt)

	_botao_entrada = _botao("PAGAR ENTRADA", _pagar_entrada)
	_botao_vender = _botao("VENDER NO BAILE", _vender)
	_botao_oleo = _botao("VENDER OLEO", _vender_oleo)
	_botao_marcar = _botao("MARCAR RESPEITO", _marcar)
	_botao_repor = _botao("REPOR A ADEGA", _repor)
	_botao_gelada = _botao("VENDER GELADA", _vender_gelada)
	_botao_rifa = _botao("COMPRAR BILHETE DA RIFA", _comprar_rifa)

func _botao(texto: String, acao: Callable) -> Button:
	var b := Button.new()
	b.text = texto
	b.add_theme_font_size_override("font_size", 26)
	b.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	b.offset_top = -110.0
	b.offset_bottom = -50.0
	b.visible = false
	b.pressed.connect(acao)
	_hud.add_child(b)
	return b

func _entrou(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = true
		_atualizar_prompt()

func _saiu(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = false
		_pago = false
		_atualizar_prompt()

func _process(delta: float) -> void:
	_tempo_ciclo += delta
	if _tempo_ciclo >= CICLO_BAILE:
		_tempo_ciclo = 0.0
		_pago = false
		_totem.text = "O SET"
		if RifaDoSet.tem_bilhete() and RifaDoSet.sortear():
			_prompt.text = "A RIFA CAIU! +%s na carteira." % Grana.formatar()
			_prompt.visible = _player_perto
		_atualizar_prompt()
	var segundo := int(CICLO_BAILE - _tempo_ciclo)
	if segundo != _segundo_aviso:
		_segundo_aviso = segundo
		_atualizar_aviso()
		if baile_aberto() or segundo == int(CICLO_BAILE - CaixaDeSomDoSetDoBaile.duracao_baile()) + 1:
			_atualizar_prompt()

func baile_aberto() -> bool:
	# Fatia 148: a caixa de som segura a danca por 135s em vez de 90s.
	return _tempo_ciclo >= CICLO_BAILE - CaixaDeSomDoSetDoBaile.duracao_baile()

func _atualizar_aviso() -> void:
	var restam := CICLO_BAILE - _tempo_ciclo
	if baile_aberto():
		_aviso.text = "BAILE AGORA NO SET! (%ds)" % int(restam)
	else:
		_aviso.text = "Baile no set em %d:%02d" % [int(restam) / 60, int(restam) % 60]

func _atualizar_prompt() -> void:
	if not _player_perto:
		_botao_entrada.visible = false
		_botao_vender.visible = false
		_botao_marcar.visible = false
		_botao_repor.visible = false
		_botao_gelada.visible = false
		_botao_rifa.visible = false
		return
	if not baile_aberto():
		_prompt.text = "O set ta quieto. So o vento e a brisa.\nVolta na hora do baile."
		_prompt.visible = true
		_botao_entrada.visible = false
		_botao_vender.visible = false
		_botao_marcar.visible = false
		_botao_repor.visible = false
		_botao_gelada.visible = false
		_botao_rifa.visible = false
		return
	_prompt.visible = true
	if not _pago:
		_prompt.text = "BAILE DO SET\nEntrada R$ %d. Quem e conhecido entra rapido." % ENTRADA
		_botao_entrada.visible = true
		_botao_entrada.disabled = Grana.grana < ENTRADA
		_botao_vender.visible = false
		_botao_marcar.visible = false
		return
	_prompt.text = "Ta dentro. O beat e teu."
	_botao_entrada.visible = false
	_botao_vender.visible = Grana.brisa > 0
	_botao_vender.text = "VENDER NO BAILE (R$ %d)" % _preco_baile()
	_botao_oleo.visible = OleoDoSet.oleo > 0
	_botao_oleo.text = "VENDER OLEO (R$ %d)" % PanelaDePressao.preco_oleo()
	_botao_marcar.visible = Comendador.alianca
	_botao_marcar.text = "MARCAR RESPEITO (R$ %d)" % CUSTO_MARCAR
	_botao_repor.visible = not _pago
	_botao_repor.text = "REPOR A ADEGA (5 por R$ %d) — estoque: %d" % [AdegaDoSet.PRECO_PACOTE, AdegaDoSet.estoque]
	_botao_repor.disabled = Grana.grana < AdegaDoSet.PRECO_PACOTE
	_botao_gelada.visible = _pago and AdegaDoSet.estoque > 0
	_botao_gelada.text = "VENDER GELADA (R$ %d) — estoque: %d" % [GeloSecoDaFesta.preco_gelada(), AdegaDoSet.estoque]
	_botao_rifa.visible = _pago and not RifaDoSet.tem_bilhete()
	_botao_rifa.text = "BILHETE DA RIFA (R$ %d) — 25%% de levar R$ %d no fim do baile" % [RifaDoSet.PRECO_BILHETE, RifaDoSet.PREMIO]
	_botao_rifa.disabled = Grana.grana < RifaDoSet.PRECO_BILHETE

func _comprar_rifa() -> void:
	if not _player_perto or not _pago or RifaDoSet.tem_bilhete():
		return
	RifaDoSet.comprar_bilhete()
	_prompt.text = "Bilhete na mao. Se a rifa cair, cai gordo."
	_atualizar_prompt()

func _preco_baile() -> int:
	# Fatia 108 (Copo do Pandao): o copo lotado puxa os amigos e paga 20% a mais.
	# Fatia 153: a taça de cristal muda a conversa e o premium paga +20% (porcentagens empilham).
	return int(int(Clientela.preco_para(_cliente) * PRECO_PREMIUM * CopoDoPandao.fator_baile()) * TacaDoCristal.fator_premium())

func _pagar_entrada() -> void:
	if not _player_perto or _pago or not baile_aberto():
		return
	if not Grana.gastar(ENTRADA):
		_prompt.text = "Sem grana pra entrada, parceiro."
		return
	_pago = true
	visitas += 1
	Clientela.reputacao += CamisaDoBaile.fama_extra() # Fatia 240: camisa nova sobe o nome na rua
	_atualizar_prompt()

func _vender() -> void:
	if not _player_perto or not _pago or _ocupado or Grana.brisa <= 0:
		return
	_ocupado = true
	var aprovado: bool = await MinigamePlantio.novo(self).iniciar("vender")
	var preco := _preco_baile()
	if aprovado:
		Grana.adicionar(preco)
		Grana.adicionar(PulseiraDoSet.cortesia()) # Fatia 252: a pulseira do set rende a cortesia do balcão
		Grana.adicionar(TacaDoEncore.encore()) # Fatia 260: a taça do encore paga o bis da galera
		Grana.adicionar(PulseiraDoAniversario.cortejo()) # Fatia 293: a pulseira piscante rende o cortejo do baile
		Grana.adicionar(CorrenteDoBaile.gorjeta_coro()) # Fatia 309: a corrente brilhando rende a gorjeta dos coro
		Grana.adicionar(BalancaDoBaile.troco_honesto()) # Fatia 323: a balanca do balcao rende o troco honesto
		Grana.adicionar(LampiaoDoBaile.gorjeta_pista()) # Fatia 383: o lampião da pista rende a gorjeta da luz quente
		Grana.adicionar(PurpurinaDoBaile.brilho_pista()) # Fatia 395: a purpurina rende o brilho da pista cintilando
		Grana.adicionar(ViolaDoBaile.gorjeta_palhada()) # Fatia 413: a viola de dez cordas rende a gorjeta da palhada
		Grana.adicionar(SapatoDoBaile.gorjeta_sapato()) # Fatia 421: o sapato vernizado rende a gorjeta do elogio
		Grana.adicionar(BrocheDaCamisa.gorjeta_broche()) # Fatia 455: o broche de estrelinha rende a gorjeta do lampejo do baile
		Grana.adicionar(ApitoDoMestre.gorjeta_mestre()) # Fatia 476: o apito do mestre rende a gorjeta do grito do baile
		Clientela.registrar(_cliente, true)
		for _extra in range(ComandaDoBalcao.vinculo_extra()):
			for nome in Gangue.contratados:
				Vinculos.subir(str(nome))
		_prompt.text = "Baile fechou com \"%s\". +%s." % [Clientela.fala_de(_cliente), Grana.formatar()]
	else:
		Grana.adicionar(preco / 2)
		Grana.adicionar(ChineloDoBaile.resenha_extra())
		Grana.adicionar(IsqueiroDoBaile.caixinha()) # Fatia 275: o isqueiro paga a caixinha da resenha
		Grana.adicionar(IsqueiroDePrata.gorjeta_consolo()) # Fatia 335: o isqueiro de prata paga a gorjeta do consolo
		Grana.adicionar(PerfumeDoBolso.consolo_perfume()) # Fatia 436: o perfume de bolso paga o consolo do borrifão
		Clientela.registrar(_cliente, false)
		_prompt.text = "Errou o beat na venda. Pagou menos."
	Grana.brisa -= 1
	Calor.adicionar(CALOR_VENDA_BAILE * Gangue.fator_calor() * Temporadas.fator_calor())
	_cliente = Clientela.proximo_cliente()
	_ocupado = false
	_atualizar_prompt()

func _vender_oleo() -> void:
	if not _player_perto or not _pago or OleoDoSet.oleo <= 0:
		return
	OleoDoSet.vender_no_baile()
	_prompt.text = "Oleo passou de mao em mao. +%s na carteira." % Grana.formatar()
	_atualizar_prompt()

func _marcar() -> void:
	if not _player_perto or not _pago or not Comendador.alianca:
		return
	if not Grana.gastar(CUSTO_MARCAR):
		_prompt.text = "Respeito se marca com presenca e grana. Tua falta a segunda."
		return
	var marcas := RESPEITO_POR_MARCA
	# Fatia 149: o terno do Levi faz a marca valer 2 em vez de 1.
	marcas *= TernoDoNino.fator_respeito()
	if EstatuaDoSet.construida:
		marcas *= EstatuaDoSet.FATOR_DE_RESPEITO
	marcas += RetratoDoComendador.marcas_extra()
	Comendador.respeito = mini(Comendador.respeito + marcas, Comendador.RESPEITO_MAXIMO)
	_prompt.text = "A palavra correu: o Levi D Scott marcou respeito no baile."
	_atualizar_prompt()

func _repor() -> void:
	if not _player_perto or baile_aberto():
		return
	if not AdegaDoSet.repor():
		_prompt.text = "Sem grana pro pacote fechado, parceiro."
		return
	_prompt.text = "Isopor cheio de geladas. Agora e so esperar o baile abrir."
	_atualizar_prompt()

func _vender_gelada() -> void:
	if not _player_perto or not _pago or AdegaDoSet.estoque <= 0:
		return
	AdegaDoSet.vender_gelada()
	Grana.adicionar(FitaDeLuzDoBaile.gorjeta_fita()) # Fatia 508: a fita de luz rende a gorjeta do freguês que dança comprando
	Grana.adicionar(GloboDaPista.gorjeta_globo()) # Fatia 523: o globo da pista rende a gorjeta de quem dança olhando o teto
	Grana.adicionar(CortinaDoBaile.gorjeta_cortina()) # Fatia 536: a cortina do baile rende a gorjeta de quem pos na foto
	Grana.adicionar(EstroboscopioDoBaile.gorjeta_estroboscopio()) # Fatia 549: o estroboscopio rende a gorjeta de quem danca dentro do flash
	_prompt.text = "Gelada passou de mao em mao. +%s na carteira." % Grana.formatar()
	_atualizar_prompt()
