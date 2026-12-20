extends RefCounted
class_name FarolDaSerra

const PRECO := 220
const BONUS_ENTREGA := 25

static var comprado := false

static func comprar() -> bool:
    if comprado or not Grana.gastar(PRECO):
        return false
    comprado = true
    return true

static func bonus_entrega() -> int:
    if not comprado:
        return 0
    return BONUS_ENTREGA
