extends Node
class_name Calor

## O Calor: a atencao que a cidade (e a policia) deixa em cima do Levi.
## Sobe com venda na rua (esquina +3, ponto +6), esfria devagar sozinho.
## A partir de 40, a viatura spawna e vai atras. Se encostar, apreende
## metade da grana. Fugir e possivel: o policial corre menos que o Levi.

const LIMITE_POLICIA := 40.0
const LIMITE_MAXIMO := 100.0
const ESFRIAMENTO_POR_SEGUNDO := 0.6
const MULTA_APREENSAO := 0.5

static var nivel := 0.0

var _policial: Node3D

static func adicionar(quantidade: float) -> void:
    if AvisoDaBrisa.congelado():
        return
    quantidade *= CidadeViva.fator_calor()
    if VigiaDoTelhado.contratado:
        # Fatia 110 (Apito do Vigia): com o apito na laje, o vigia avisa
        # mais cedo e corta 65% do Calor em vez de 50%.
        var fator_vigia := ApitoDoVigia.fator_vigia()
        VigiaDoTelhado.calor_evitado += quantidade * (1.0 - fator_vigia)
        quantidade *= fator_vigia
    nivel = minf(nivel + quantidade * Moradias.fator_calor_gerado(), LIMITE_MAXIMO)

static func zerar() -> void:
    nivel = 0.0

static func rotulo() -> String:
    if nivel >= LIMITE_POLICIA:
        if Comendador.cidade_sabidamente_dele:
            return "CALOR: POLICIA NA AREA!\nMas a patrulha pensa duas vezes antes de encostar."
        return "CALOR: POLICIA NA AREA!"
    if nivel >= LIMITE_POLICIA * 0.5:
        return "CALOR: os vizinho ta reparando..."
    if nivel > 0.0:
        return "CALOR: tranquilo"
    return ""

func _ready() -> void:
    _montar_hud()

func _montar_hud() -> void:
    var hud := CanvasLayer.new()
    hud.layer = 42
    add_child(hud)
    var rotulo := Label.new()
    rotulo.name = "RotuloCalor"
    rotulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    rotulo.add_theme_font_size_override("font_size", 22)
    rotulo.set_anchors_preset(Control.PRESET_CENTER_TOP)
    rotulo.offset_top = 20.0
    rotulo.offset_bottom = 60.0
    rotulo.offset_left = -400.0
    rotulo.offset_right = 400.0
    hud.add_child(rotulo)

func _process(delta: float) -> void:
    # Fatia 104 (Termometro do Corredor): passado a metade do limite,
    # o termometro do Levi acelera o esfriamento em 20%.
    var fator := Eventos.fator_esfriamento() * CidadeViva.fator_esfriamento()
    fator = TermometroDoCorredor.acelerar_esfriamento(fator, nivel, LIMITE_POLICIA)
    nivel = maxf(0.0, nivel - delta * ESFRIAMENTO_POR_SEGUNDO * fator)
    var rotulo: Label = get_tree().get_root().find_child("RotuloCalor", true, false)
    if rotulo:
        rotulo.text = rotulo_calor()
    if nivel >= LIMITE_POLICIA and _policial == null:
        _policial = Policial.novo(self)
    elif nivel <= 0.0 and _policial != null:
        _policial.queue_free()
        _policial = null

func rotulo_calor() -> String:
    return rotulo()
