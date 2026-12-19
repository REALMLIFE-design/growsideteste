extends CanvasLayer

## HUD da carteira do GROWSIDE: Nino D Scott + R$ + brisa.
## Visual limpo, sem fundo colorido, com sombra no texto.

var _texto: Label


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
	_texto.offset_top = 20.0
	_texto.offset_right = 600.0
	_texto.offset_bottom = 60.0
	add_child(_texto)


func _process(_delta: float) -> void:
	_texto.text = "Nino D Scott   |   %s   |   brisa: %d" % [Grana.formatar(), Grana.brisa]
