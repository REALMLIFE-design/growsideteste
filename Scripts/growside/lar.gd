extends Node3D
class_name LarDoNino

## O Lar do Levi D Scott: o trailer deixa de ser so abrigo e vira quartel
## general. Cada upgrade comprado em casa muda o jogo de verdade:
## colchao novo regenera vida em dobro, a estufa rende brisa extra na
## colheita e a placa SMOKE WAY anuncia quem manda — venda na rua paga
## mais. O resto do jogo pergunta via LarDoNino.tem("chave").

const PRECOS := {
	"colchao": 150,
	"rede": 220,
	"estufa": 300,
	"placa": 500,
	"cameras": 450,
	"trave": 380,
}

const ORDEM := ["colchao", "rede", "estufa", "placa", "cameras", "trave"]

const FICHAS := {
	"colchao": "Colchao novo: o corpo descansa. Vida regenera em dobro (2.0 -> 4.0/s).",
	"rede": "Rede na varanda: o cochilo da tarde cura de verdade. Vida regenera a 6.0/s (precisa do colchao).",
	"estufa": "Estufa no backyard: cada colheita rende 1 brisa extra.",
	"placa": "Placa SMOKE WAY na frente: venda na rua paga +10%. Quem tem nome nao vende barato.",
	"cameras": "Cameras no ponto: a Da Mare pensa duas vezes antes de partir pra cima (gatilho de pressao sobe pra 95).",
	"trave": "Trave no portao do ponto: expulsar a Da Mare derruba 30 de pressao em vez de 20.",
}

static var upgrades := {}

var _player_perto := false
var _prompt: Label
var _botao: Button
var _painel: PanelContainer
var _rotulo: Label
var _botoes := {}

static func tem(chave: String) -> bool:
	return upgrades.get(chave, false)

static func preco_com_bonus(preco: int) -> int:
	if PlacasDeBrisa.selo_ativo():
		return int(preco * PlacasDeBrisa.SELO_VENDA)
	if tem("placa"):
		return int(preco * 1.1)
	return preco

func _ready() -> void:
	var area := Area3D.new()
	area.monitoring = true
	var forma := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(8.0, 3.0, 8.0)
	forma.shape = shape
	area.add_child(forma)
	area.body_entered.connect(_entrou)
	area.body_exited.connect(_saiu)
	add_child(area)

	var totem := Label3D.new()
	totem.text = "LAR DO LEVI"
	totem.font_size = 72
	totem.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	totem.position.y = 3.0
	add_child(totem)

	_montar_hud()
	_aplicar_colchao()

func _montar_hud() -> void:
	var hud := CanvasLayer.new()
	hud.layer = 46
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
	_botao.text = "CASA"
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
	_rotulo = Label.new()
	_rotulo.text = "O LAR"
	caixa.add_child(_rotulo)
	for chave in ORDEM:
		var b := Button.new()
		b.pressed.connect(_comprar.bind(chave))
		caixa.add_child(b)
		_botoes[chave] = b
	var fechar := Button.new()
	fechar.text = "fechar"
	fechar.pressed.connect(_alternar_painel)
	caixa.add_child(fechar)

func _entrou(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = true
		_prompt.text = "Casa do Levi. Aqui ninguem cobra tributo, nem pergunta nada."
		_prompt.visible = true
		_botao.visible = true

func _saiu(body: Node3D) -> void:
	if body.is_in_group("Player"):
		_player_perto = false
		_prompt.visible = false
		_botao.visible = false
		_painel.visible = false

func _alternar_painel() -> void:
	_painel.visible = not _painel.visible and _player_perto
	if _painel.visible:
		_atualizar_painel()

func _atualizar_painel() -> void:
	_rotulo.text = "O LAR — carteira: %s" % Grana.formatar()
	for chave in ORDEM:
		var b: Button = _botoes[chave]
		if tem(chave):
			b.text = "FECHADO: " + chave
			b.disabled = true
		else:
			b.text = "%s (R$ %d)" % [chave, PRECOS[chave]]
			b.disabled = Grana.grana < PRECOS[chave]

func _comprar(chave: String) -> void:
	if tem(chave) or not Grana.gastar(PRECOS[chave]):
		return
	upgrades[chave] = true
	if chave == "colchao" or chave == "rede":
		_aplicar_colchao()
	_atualizar_painel()

func _aplicar_colchao() -> void:
	if not tem("colchao"):
		return
	var player := get_tree().get_first_node_in_group("Player")
	if player != null and "regen_rate" in player:
		player.regen_rate = 6.0 if tem("rede") else 4.0
