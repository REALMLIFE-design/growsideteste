extends Node
class_name Temporadas

## O loop macro do GROWSIDE: fechou a temporada (quadra dominada +
## respeito 10), o jogador aperta SEGUIR NA BRISA e a cidade reseta as
## engrenagens mais pesadas: preco melhor, Calor mais rapido, a Mare
## volta pra cobrar, o Comendador exige respeito de novo.

const ESCALA_PRECO_POR_TEMPORADA := 0.1
const ESCALA_CALOR_POR_TEMPORADA := 0.25

static var numero := 1

var _rotulo: Label

static func fator_preco() -> float:
    return 1.0 + ESCALA_PRECO_POR_TEMPORADA * float(numero - 1)

static func fator_calor() -> float:
    return 1.0 + ESCALA_CALOR_POR_TEMPORADA * float(numero - 1)

static func avancar() -> void:
    BoletimDoSet.fechar()
    numero += 1
    Clientela.vendas_na_rua = 0
    for nome in Gangue.contratados:
        Vinculos.subir(str(nome))
    DaMare.pressao = 0.0
    DaMare.dominada = false
    DaMare.temporada_fechada = false
    BattleFive.reiniciar_territorio()
    Comendador.respeito = 0
    Comendador.cidade_sabidamente_dele = false
    Comendador.encomenda_atual = ""
    Grana.adicionar(PremioDaTemporada.premio_extra()) # Fatia 242: a quebrada junta a vaquinha do troféu
    Grana.adicionar(BandeirolaVizinho.caixinha_vizinho()) # Fatia 332: a bandeirola do vizinho rende caixinha na virada
    Grana.adicionar(FogueteDaTemporada.estrondo()) # Fatia 357: o foguete da virada rende o gorjeta do estrondo
    Grana.adicionar(ConfeteDaVirada.caixinha_confete()) # Fatia 469: o confete da virada rende a caixinha do papel picado
    Grana.adicionar(VentinhoDaVirada.gorjeta_ventinho()) # Fatia 501: a serpentina rende a gorjeta da porta enfeitada
    Grana.adicionar(FitaDaVirada.gorjeta_fita()) # Fatia 567: a fita rende a gorjeta do vizinho que elogiou o laço

func _ready() -> void:
    var hud := CanvasLayer.new()
    hud.layer = 41
    add_child(hud)
    _rotulo = Label.new()
    _rotulo.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
    _rotulo.add_theme_font_size_override("font_size", 20)
    _rotulo.set_anchors_preset(Control.PRESET_TOP_RIGHT)
    _rotulo.offset_left = -300.0
    _rotulo.offset_right = -24.0
    _rotulo.offset_top = 20.0
    _rotulo.offset_bottom = 56.0
    hud.add_child(_rotulo)

func _process(_delta: float) -> void:
    _rotulo.text = "TEMPORADA %d" % numero
