extends Node3D
class_name PontoDeTaxi

## O Ponto de Taxi: a cidade e grande e o pe cansa. Fila de taxi na
## esquina — paga a corrida e o taxista te deixa no ponto combinado.
## Cidade de jogo, regra de jogo: so embarca a pe (dirigindo, o carro
## ja e o teu taxi).

const PRECO_CORRIDA := 20

const PARADAS := {
	"Centro": Vector3(0, 0, -20),
	"Praca Da Mare": Vector3(-40, 0, 40),
	"O Set": Vector3(14, 0, 24),
}

const NOMES_FALAS := {
	"Centro": "Centro, chefe. Nao durma no ponto.",
	"Praca Da Mare": "Praca Da Mare? Ta certo que e la?",
	"O Set": "O Set, ne? Hoje ta animado por la.",
}

static var corridas := 0

var _player_perto := false
var _painel: PanelContainer
var _prompt: Label
var _botao: Button

func _ready() -> void:
	var area := Area3D.new()
	area.monitoring = true
	var forma := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(5.0, 3.0, 5.0)
	forma.shape = shape
	area.add_child(forma)
	area.body_entered.connect(_entrou)
	area.body_exited.connect(_saiu)
	add_child(area)

	var placa := Label3D.new()
	placa.text = "TAXI"
	placa.font_size = 96
	placa.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	placa.position.y = 2.6
	add_child(placa)

	var banco := MeshInstance3D.new()
	var assento := BoxMesh.new()
	assento.size = Vector3(2.0, 0.5, 0.6)
	banco.mesh = assento
	banco.position.y = 0.25
	add_child(banco)

	_montar_hud()

func _montar_hud() -> void:
	var hud := CanvasLayer.new()
	hud.layer = 48
	add_child(hud)

	_prompt = Label.new()
	_prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_prompt.add_theme_font_size_override("font_size", 24)
	_prompt.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	_prompt.offset_top = -160.0
	_prompt.offset_bottom = -120.0
	_prompt.visible = false
	hud.add_child(_prompt)

	_botao = Button.new()
	_botao.text = "TAXI"
	_botao.add_theme_font_size_override("font_size", 28)
	_botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao.offset_top = -110.0
	_botao.offset_bottom = -50.0
	_botao.visible = false
	_botao.pressed.connect(_alternar_painel)
	hud.add_child(_botao)

	_painel = PanelContainer.new()
	_painel.set_anchors_preset(Control.PRESET_CENTER)
	_painel.visible = false
	hud.add_child(_painel)
	var caixa := VBoxContainer.new()
	_painel.add_child(caixa)
	var titulo := Label.new()
	titulo.text = "PRA ONDE, CHEFE?"
	caixa.add_child(titulo)
	for nome in PARADAS:
		var b := Button.new()
		b.text = "%s (R$ %d)" % [nome, CartaoDoTaxi.preco_corrida()]
		b.pressed.connect(_viajar.bind(nome))
		caixa.add_child(b)
	var fechar := Button.new()
	fechar.text = "fechar"
	fechar.pressed.connect(_alternar_painel)
	caixa.add_child(fechar)

func _entrou(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = true
		_prompt.text = "Fila de taxi. R$ %d a corrida pra qualquer ponto." % CartaoDoTaxi.preco_corrida()
		_prompt.visible = true
		_botao.visible = true

func _saiu(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = false
		_prompt.visible = false
		_botao.visible = false
		_painel.visible = false

func _alternar_painel() -> void:
	var player := get_tree().get_first_node_in_group("Player")
	if player != null and "driving_car" in player and player.driving_car != null:
		_prompt.text = "Sai do carro, chefe. Taxi e pra quem ta a pe."
		return
	_painel.visible = not _painel.visible and _player_perto

func _viajar(destino: String) -> void:
	# Fatia 112 (Cartao do Taxi): o cartao furadinho deixa a corrida a R$12.
	if not _player_perto or not Grana.gastar(CartaoDoTaxi.preco_corrida()):
		return
	var player := get_tree().get_first_node_in_group("Player")
	if player == null or not player is Node3D:
		return
	player.position = PARADAS[destino]
	corridas += 1
	Grana.adicionar(CupomDaCorrida.troco()) # Fatia 255: o cupom de corrida devolve o troco fiado
	Grana.adicionar(BandeiraDoTaxi.desconto()) # Fatia 261: de madrugada o taxista devolve o desconto
	Grana.adicionar(ViseiraDoTaxista.gorjeta()) # Fatia 286: a viseira verde colhe a gorjeta do passageiro
	Grana.adicionar(MapaDoTaxista.atalho()) # Fatia 303: o mapa da quebrada rende +R$9 de atalho
	Grana.adicionar(AntenaDoTaxi.gorjeta_som()) # Fatia 312: a antena de bolinha rende a gorjeta do som
	Grana.adicionar(PedidosDaRadio.gorjeta_pedido()) # Fatia 324: o radinho do painel rende a gorjeta do pedidinho
	Grana.adicionar(EncostoDeGel.gorjeta_assento()) # Fatia 336: o encosto de gel rende a gorjeta do assento
	Grana.adicionar(PenduraDoRetrovisor.gorjeta_protecao()) # Fatia 346: a pendura do retrovisor rende a gorjeta da proteção
	Grana.adicionar(TaximetroDoPainel.conta_honesta()) # Fatia 376: o taxímetro do painel rende a gorjeta da conta honesta
	Grana.adicionar(AromaDoTaxi.gorjeta_aroma()) # Fatia 398: o aromatizador de pinho rende a gorjeta do aroma
	Grana.adicionar(BandejaMoedas.gorjeta_troco()) # Fatia 420: a bandeja de moedas rende a gorjeta do troquinho
	Grana.adicionar(CintoDoPassageiro.gorjeta_cinto()) # Fatia 445: o cinto sem torção rende a gorjeta da corrida segura
	Grana.adicionar(FarolDeNeblina.gorjeta_farol()) # Fatia 468: o farol de neblina rende a gorjeta da viagem clara
	Grana.adicionar(AromatizanteDoTaxi.gorjeta_aroma()) # Fatia 492: o pinheirinho rende a gorjeta da corrida cheirosa
	Grana.adicionar(PendriveDaPlaylist.gorjeta_playlist()) # Fatia 518: o pendrive da playlist rende a gorjeta do som
	Grana.adicionar(EncostoDoBanco.gorjeta_encosto()) # Fatia 532: o encosto do banco rende a gorjeta do passageiro confortavel
	Grana.adicionar(TecidoDoTetoDoTaxi.gorjeta_tecido()) # Fatia 545: o tecido do teto rende a gorjeta de quem olha pra cima e aprova
	if CartelaDoMotorista.corrida_gratis(corridas): # Fatia 276: a cartela fidelidade cobre a corrida
		Grana.adicionar(CartaoDoTaxi.preco_corrida())
	_painel.visible = false
	_prompt.text = NOMES_FALAS[destino]
