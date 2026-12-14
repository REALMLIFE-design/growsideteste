extends CanvasLayer

## HUD da carteira: Nino D Scott + R$ + brisa. Atualiza sozinha.

var _texto: Label

func _ready() -> void:
    layer = 45
    _texto = Label.new()
    _texto.add_theme_font_size_override("font_size", 26)
    _texto.set_anchors_preset(Control.PRESET_TOP_LEFT)
    _texto.offset_left = 24.0
    _texto.offset_top = 24.0
    _texto.offset_right = 500.0
    _texto.offset_bottom = 70.0
    add_child(_texto)

func _process(_delta: float) -> void:
    _texto.text = "Nino D Scott   |   %s   |   brisa: %d" % [Grana.formatar(), Grana.brisa]
