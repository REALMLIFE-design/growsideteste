extends RefCounted
class_name MapaMiranteSerra

const PRECO := 200
const BONUS_TEMPO := 10.0

static var comprado := false

static func comprar() -> bool:
    if comprado or not Grana.gastar(PRECO):
        return false
    comprado = true
    return true

static func bonus_tempo() -> float:
    if not comprado:
        return 0.0
    return BONUS_TEMPO
