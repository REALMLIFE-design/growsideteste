extends RefCounted
class_name QuiosqueDoPonto

## Fatia 748: cada visita rende +R$11
## o quiosque que dava sombra e clientela pro ponto inteiro

const PRECO_QUIOSQUE := 1102
const GORJETA_QUIOSQUE := 11

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_QUIOSQUE):
        return false
    comprada = true
    return true

static func gorjeta_quiosque() -> int:
    if comprada:
        return GORJETA_QUIOSQUE
    return 0
