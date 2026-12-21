extends CanvasLayer

## HUD Cristal do GROWSIDE: Levi D Scott + R$ + brisa.
## Semi-transparente por padrao (configuravel no Cellular > Ajustes),
## fica opaco por 1.5s quando o valor muda e vira fantasma quando o
## jogador para, se o modo fantasia estiver ligado.
## Texto abaixo do botao Quit: canto superior esquerdo sem sobreposicao.

var _texto: Label
var _ultimo_texto := ""
var _tempo_mudanca := 99.0
var _tempo_sem_entrada := 99.0


func _ready() -> void:
	layer = 45
	_texto = Label.new()
	_texto.add_theme_font_size_override("font_size", 26)
	_texto.add_theme_color_override("font_color", Color(1.0, 0.95, 0.85, 1.0))
	_texto.add_theme_color_override("font_shadow_color", Color(0.0, 0.0, 0.0, 0.7))
	_texto.add_theme_constant_override("shadow_offset_x", 2)
	_texto.add_theme_constant_override("shadow_offset_y", 2)
	_texto.set_anchors_preset(Control.PRESET_TOP_LEFT)
	_texto.offset_left = 24.0
	_texto.offset_top = 76.0
	_texto.offset_right = 600.0
	_texto.offset_bottom = 116.0
	add_child(_texto)


func _input(_event: InputEvent) -> void:
	_tempo_sem_entrada = 0.0


func _process(delta: float) -> void:
	var texto := "Levi D Scott   |   %s   |   brisa: %d" % [Grana.formatar(), Grana.brisa]
	if texto != _ultimo_texto:
		_ultimo_texto = texto
		_tempo_mudanca = 0.0
	_tempo_mudanca += delta
	_tempo_sem_entrada += delta
	_texto.text = texto
	_texto.add_theme_font_size_override("font_size", int(26.0 * GlobalSettings.hud_tamanho))
	var alpha: float = GlobalSettings.hud_transparencia
	if _tempo_mudanca < 1.5:
		alpha = 1.0
	elif GlobalSettings.hud_auto_esconder and _tempo_sem_entrada > 4.0:
		alpha = 0.15
	_texto.modulate = Color(1.0, 1.0, 1.0, alpha)
