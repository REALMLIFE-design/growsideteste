extends RefCounted
class_name GalinheiroDoQuintal

## Fatia 736: cada colheita rende +R$11
## o galinheiro que acordava o quintal com o ovo do dia

const PRECO_GALINHEIRO := 1066
const GORJETA_GALINHEIRO := 11

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_GALINHEIRO):
        return false
    comprada = true
    return true

static func gorjeta_galinheiro() -> int:
    if comprada:
        return GORJETA_GALINHEIRO
    return 0
