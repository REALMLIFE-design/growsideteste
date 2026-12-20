extends Node
class_name DaMare

## A faccao rival: DA MARE. Quando o ponto do Levi cresce, a Mare cobra
## o "pedagio" da quadra. O Levi escolhe: pagar tributo, brigar, ou
## manter a gangue na rua pra segurar o rojao. Zerar a pressao uma vez
## = quadra dominada. Quadra dominada + respeito 10 do Comendador =
## fim da Temporada 1: a cidade e do Smoke Way.

const INTERVALO_COBRANCA := 120.0
const TRIBUTO := 100.0
const TRIBUTO_REDUZ := 25.0
const BRIGA_GANHA_REDUZ := 40.0
const BRIGA_PERDIDA_CUSTO := 0.5

static var pressao := 0.0
static var dominada := false
static var temporada_fechada := false

var _tick_cobranca := 0.0
var _hud: CanvasLayer

static func ativa() -> bool:
    return PontoFumeway.fundou_algum or Comendador.alianca

var _botao_tributo: Button
var _botao_briga: Button

func _ready() -> void:
    _hud = CanvasLayer.new()
    _hud.layer = 55
    add_child(_hud)

    _botao_tributo = Button.new()
    _botao_tributo.text = "FECHAR COM A MARE (R$ %d)" % int(TRIBUTO)
    _botao_tributo.add_theme_font_size_override("font_size", 20)
    _botao_tributo.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
    _botao_tributo.offset_left = 24.0
    _botao_tributo.offset_right = 330.0
    _botao_tributo.offset_top = -150.0
    _botao_tributo.offset_bottom = -100.0
    _botao_tributo.visible = false
    _botao_tributo.pressed.connect(DaMare.pagar_tributo)
    _hud.add_child(_botao_tributo)

    _botao_briga = Button.new()
    _botao_briga.text = "BRIGAR PELA QUADRA"
    _botao_briga.add_theme_font_size_override("font_size", 20)
    _botao_briga.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
    _botao_briga.offset_left = 24.0
    _botao_briga.offset_right = 330.0
    _botao_briga.offset_top = -94.0
    _botao_briga.offset_bottom = -44.0
    _botao_briga.visible = false
    _botao_briga.pressed.connect(_brigar)
    _hud.add_child(_botao_briga)

func _brigar() -> void:
    var aprovado: bool = await MinigamePlantio.novo(self).iniciar("bico")
    DaMare.brigar(aprovado)

func _process(delta: float) -> void:
    if not ativa() or dominada:
        _checar_vitoria()
        return
    pressao = minf(pressao + delta * 0.5 * Temporadas.fator_calor(), 100.0)
    _botao_tributo.visible = pressao >= 50.0 and not dominada
    _botao_briga.visible = pressao >= 50.0 and not dominada
    _tick_cobranca += delta
    if _tick_cobranca >= INTERVALO_COBRANCA:
        _tick_cobranca = 0.0
        _cobranca()
    _checar_vitoria()

func _cobranca() -> void:
    if Gangue.quantidade_papel("vendedor") > 0:
        _aviso("O PILAO SEGUROU O ROJAO DA MARE NA PORTA DO PONTO.")
        pressao = maxf(pressao - 10.0, 0.0)
        return
    if AcordoDaMare.firmado and Grana.gastar(int(TRIBUTO)):
        pressao = maxf(pressao - TRIBUTO_REDUZ, 0.0)
        _aviso("ACORDO DA MARE: o tributo caiu automatico. Pedagio pago sem dor.")
        return
    var suja_levada := Grana.grana_suja / 2
    Grana.grana_suja -= int(suja_levada)
    if Grana.brisa > 0:
        Grana.brisa -= 1
    _aviso("A MARE COLOU O PEDAGIO: levou %s sujo e 1 brisa.\nFechar com eles ou brigar e com voce." % _formatar(suja_levada))

func _formatar(valor: float) -> String:
    return "R$ %d" % int(valor)

static func pagar_tributo() -> void:
    if Grana.gastar(int(TRIBUTO)):
        pressao = maxf(pressao - TRIBUTO_REDUZ, 0.0)

static func brigar(ganhou: bool) -> void:
    if ganhou:
        pressao = maxf(pressao - BRIGA_GANHA_REDUZ, 0.0)
        # Fatia 177 (Tambor do Bloco): o tambor chama a quadra pra zoar a Maré.
        pressao = maxf(pressao - TamborDoBloco.pressao_extra(), 0.0)
    else:
        Grana.grana = int(Grana.grana * (1.0 - BRIGA_PERDIDA_CUSTO))
        pressao = minf(pressao + 10.0, 100.0)
    if pressao <= 0.0:
        dominada = true

func _aviso(texto: String) -> void:
    var aviso := Label.new()
    aviso.text = texto
    aviso.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    aviso.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    aviso.add_theme_font_size_override("font_size", 26)
    aviso.set_anchors_preset(Control.PRESET_CENTER_TOP)
    aviso.offset_top = 110.0
    aviso.offset_bottom = 220.0
    aviso.offset_left = -450.0
    aviso.offset_right = 450.0
    _hud.add_child(aviso)
    var timer := get_tree().create_timer(5.0)
    await timer.timeout
    if is_instance_valid(aviso):
        aviso.queue_free()

func _checar_vitoria() -> void:
    if temporada_fechada or dominada == false or Comendador.cidade_sabidamente_dele == false:
        return
    temporada_fechada = true
    _tela_de_vitoria()

func _tela_de_vitoria() -> void:
    var capa := ColorRect.new()
    capa.color = Color(0.03, 0.02, 0.05, 0.94)
    capa.set_anchors_preset(Control.PRESET_FULL_RECT)
    _hud.add_child(capa)
    var texto := Label.new()
    texto.text = "TEMPORADA 1 COMPLETA\n\nA cidade e do %s.\n\nVendas: %d\nGrana no bolso: %s\nRespeito do Comendador: %d/10\nEquipe: %s\n\n\"Eu vou viver do gosto que eu gosto.\" - Levi D Scott" % [
        "SMOKE WAY", Clientela.total_vendas, Grana.formatar(),
        Comendador.respeito, Gangue.equipe_texto()]
    texto.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    texto.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    texto.add_theme_font_size_override("font_size", 26)
    texto.set_anchors_preset(Control.PRESET_FULL_RECT)
    texto.offset_left = 60.0
    texto.offset_right = -60.0
    texto.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
    capa.add_child(texto)
    var b := Button.new()
    b.text = "SEGUIR NA BRISA (Temporada 2)"
    b.add_theme_font_size_override("font_size", 26)
    b.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
    b.offset_top = -120.0
    b.offset_bottom = -50.0
    b.offset_left = -220.0
    b.offset_right = 220.0
    capa.add_child(b)
    await b.pressed
    Temporadas.avancar()
    capa.queue_free()
