extends RefCounted
class_name BorrifadorDoQuintal

## Fatia 723: cada colheita rende +R$11
## o borrifador que acordava a planta antes do sol

const PRECO_BORRIFADOR := 1027
const GORJETA_BORRIFADOR := 11

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_BORRIFADOR):
        return false
    comprada = true
    return true

static func gorjeta_borrifador() -> int:
    if comprada:
        return GORJETA_BORRIFADOR
    return 0
