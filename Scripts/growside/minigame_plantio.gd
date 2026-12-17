extends CanvasLayer
class_name MinigamePlantio

## Minigame de timing estilo arcade: a barra corre, o jogador aperta
## quando o marcador entra na zona verde. 3 rodadas.
## Uso: var ok: bool = await MinigamePlantio.novo(self).iniciar("escavar")

signal finalizado(aprovado: bool)

const RODADAS := 3
const ZONA := 0.14

var _tipo := ""
var _acertos := 0
var _t := 0.0
var _ativo := false
var _marker: ColorRect
var _label: Label
var _botao: Button
var _rodadas_restantes := RODADAS

static func novo(pai: Node) -> MinigamePlantio:
    var m := MinigamePlantio.new()
    pai.add_child(m)
    return m

func iniciar(tipo: String) -> bool:
    _tipo = tipo
    _acertos = 0
    _montar_ui()
    _ativo = true
    var aprovado: bool = await finalizado
    return aprovado

func _montar_ui() -> void:
    layer = 50
    var fundo := ColorRect.new()
    fundo.color = Color(0.05, 0.03, 0.08, 0.85)
    fundo.set_anchors_preset(Control.PRESET_FULL_RECT)
    add_child(fundo)

    var centro := VBoxContainer.new()
    centro.set_anchors_preset(Control.PRESET_CENTER)
    centro.custom_minimum_size = Vector2(560, 220)
    centro.position -= Vector2(280, 110)
    add_child(centro)

    _label = Label.new()
    _label.text = _frase(_tipo)
    _label.add_theme_font_size_override("font_size", 28)
    _label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    centro.add_child(_label)

    var barra := ColorRect.new()
    barra.color = Color(0.2, 0.15, 0.25)
    barra.custom_minimum_size = Vector2(560, 46)
    centro.add_child(barra)

    var zona := ColorRect.new()
    zona.color = Color(0.3, 0.7, 0.4, 0.5)
    zona.anchor_left = 0.5 - ZONA
    zona.anchor_right = 0.5 + ZONA
    zona.anchor_bottom = 1.0
    zona.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
    zona.anchor_top = 0.0
    barra.add_child(zona)

    _marker = ColorRect.new()
    _marker.color = Color(0.95, 0.9, 0.5)
    _marker.custom_minimum_size = Vector2(14, 46)
    _marker.anchor_bottom = 1.0
    _marker.anchor_top = 0.0
    barra.add_child(_marker)

    _botao = Button.new()
    _botao.text = "APERTA!"
    _botao.add_theme_font_size_override("font_size", 34)
    _botao.custom_minimum_size = Vector2(0, 90)
    _botao.pressed.connect(_apertar)
    centro.add_child(_botao)

func _frase(tipo: String) -> String:
    match tipo:
        "escavar": return "ESCAVA A TERRA DO VO!"
        "plantar": return "PLANTA A MUDA NO BURACO!"
        "regar": return "REGA AS MENINA, CHEFE!"
        "vender": return "FECHA O NEGOCIO SEM ENCANAR, CHEFE!"
        "bico": return "FAZ O BICO SEM VISTO, CHEFE!"
        _: return "COLHE O FRUTO DO TEU ROLE!"
    return ""

func _process(delta: float) -> void:
    if not _ativo or _marker == null:
        return
    _t += delta * 1.8
    var pos := 0.5 + 0.5 * sin(_t)
    _marker.anchor_left = pos - 0.012
    _marker.anchor_right = pos + 0.012

func _apertar() -> void:
    if not _ativo:
        return
    var pos := 0.5 + 0.5 * sin(_t)
    if absf(pos - 0.5) <= ZONA:
        _acertos += 1
        _label.text = "PERFECT! (%d/%d)" % [_acertos, RODADAS]
    else:
        _label.text = "quase... (%d/%d)" % [_acertos, RODADAS]
    if _acertos >= RODADAS:
        _encerrar(true)
        return
    _rodadas_restantes -= 1
    if _rodadas_restantes <= 0:
        _encerrar(_acertos >= 2)

func _encerrar(aprovado: bool) -> void:
    _ativo = false
    queue_free()
    finalizado.emit(aprovado)

func _unhandled_input(event: InputEvent) -> void:
    if event.is_action_pressed("ui_accept"):
        _apertar()
