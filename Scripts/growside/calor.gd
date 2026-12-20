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
const VELOCIDADE_VIATURA := 18.0

static var nivel := 0.0

var _policial: Node3D
var _viaturas: Array[Node3D] = []
var _pursuit_id := 0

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
    _atualizar_pursuit(delta)

func _atualizar_pursuit(delta: float) -> void:
    var carro := Veiculos.carro_ativo as Node3D
    if nivel < LIMITE_POLICIA or not is_instance_valid(carro):
        _limpar_viaturas()
        return
    if _viaturas.is_empty():
        _spawn_viaturas(carro)
    var categoria := Veiculos.categoria_modelo(str(carro.get("model_hash")))
    var handling := Veiculos.handling_pursuit(categoria)
    for viatura in _viaturas:
        if not is_instance_valid(viatura):
            continue
        var direcao: Vector3 = carro.global_position - viatura.global_position
        var distancia := direcao.length()
        if distancia > 4.0:
            var velocidade := VELOCIDADE_VIATURA * float(handling["velocidade"])
            if distancia < 12.0:
                velocidade /= maxf(float(handling["frenagem"]), 0.1)
            viatura.global_position += direcao.normalized() * velocidade * delta * float(handling["estabilidade"])
        if distancia <= 4.0:
            Calor.zerar()
            _limpar_viaturas()
            return

func _spawn_viaturas(carro: Node) -> void:
    var categoria := Veiculos.categoria_modelo(str(carro.get("model_hash")))
    var quantidade := Veiculos.viaturas_por_carro(categoria)
    var cena: PackedScene = load("res://scenes/PoliceCar.tscn")
    if cena == null:
        return
    for indice in quantidade:
        _pursuit_id += 1
        var viatura: Node3D = cena.instantiate()
        viatura.set("model_hash", "police")
        viatura.set("is_npc", true)
        viatura.set("estado_id", "pursuit_%d" % _pursuit_id)
        viatura.position = carro.global_position + Vector3(18.0 + indice * 4.0, 1.0, 18.0)
        get_tree().current_scene.add_child(viatura)
        _viaturas.append(viatura)

func _limpar_viaturas() -> void:
    for viatura in _viaturas:
        if is_instance_valid(viatura):
            viatura.queue_free()
    _viaturas.clear()

func rotulo_calor() -> String:
    return rotulo()
