extends Node3D
class_name BarDoPixoteNode

## O Bar do Pixote: um boteco de porta aberta na outra ponta do set.
## Compra oleo fora do baile, por menos (R$55 contra R$75 do baile).
## Pra quem tem oleo parado e o baile longe, e o aperto de mao que salva.

var _player_perto := false
var _hud: CanvasLayer
var _prompt: Label
var _botao: Button

func _ready() -> void:
	var fachada := MeshInstance3D.new()
	var caixa := BoxMesh.new()
	caixa.size = Vector3(4.0, 2.6, 3.0)
	fachada.mesh = caixa
	fachada.position.y = 1.3
	add_child(fachada)

	var area := Area3D.new()
	area.monitoring = true
	var forma := CollisionShape3D.new()
	var shape := BoxShape3D.new()
	shape.size = Vector3(6.0, 3.0, 5.0)
	forma.shape = shape
	area.add_child(forma)
	area.body_entered.connect(_entrou)
	area.body_exited.connect(_saiu)
	add_child(area)

	var totem := Label3D.new()
	totem.text = "BAR DO PIXOTE"
	totem.font_size = 56
	totem.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	totem.position.y = 3.2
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
	_botao.add_theme_font_size_override("font_size", 28)
	_botao.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_botao.offset_top = -110.0
	_botao.offset_bottom = -50.0
	_botao.visible = false
	_botao.pressed.connect(_vender_oleo)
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
	if OleoDoSet.oleo <= 0:
		_prompt.text = "O Pixote so compra oleo: %s a unidade, qualquer hora.\nRefina 3 de brisa em 1 oleo pelo celular." % ("R$ %d" % BarDoPixote.PRECO_OLEO_DO_BAR)
		_botao.disabled = true
		return
	_prompt.text = "O Pixote paga %s por oleo, fora do baile (o baile paga R$ %d).\nOleo no bolso: %d" % [
		"R$ %d" % BarDoPixote.PRECO_OLEO_DO_BAR, OleoDoSet.PRECO_OLEO, OleoDoSet.oleo]
	_botao.text = "VENDER OLEO AO PIXOTE"
	_botao.disabled = false

func _vender_oleo() -> void:
	if not _player_perto or OleoDoSet.oleo <= 0:
		return
	var pago := BarDoPixote.comprar_oleo()
	if pago < 0:
		return
	_prompt.text = "Aperto de mao, oleo entregue. +%s na carteira." % Grana.formatar()
	_atualizar_prompt()
