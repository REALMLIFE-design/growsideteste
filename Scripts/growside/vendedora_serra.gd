extends Node
class_name VendedoraDaSerra

const PRECO := 300
const INTERVALO := 30.0
const GANHO := 15

static var comprada := false

var _tick := 0.0

static func comprar() -> bool:
    if comprada or not Grana.gastar(PRECO):
        return false
    comprada = true
    return true

static func rotulo() -> String:
    if comprada:
        return "VENDEDORA DA SERRA ativa: +R$ 15 a cada 30s"
    return "VENDEDORA DA SERRA: R$ 300"

func _process(delta: float) -> void:
    if not comprada:
        return
    _tick += delta
    if _tick >= INTERVALO:
        _tick = 0.0
        Grana.adicionar(GANHO)
