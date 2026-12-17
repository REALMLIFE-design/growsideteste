extends RefCounted
class_name LequeDoPonto

## Fatia 722: cada venda rende +R$11
## o leque que refrescava a fila no sol do meio-dia

const PRECO_LEQUE := 1024
const GORJETA_LEQUE := 11

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_LEQUE):
        return false
    comprada = true
    return true

static func gorjeta_leque() -> int:
    if comprada:
        return GORJETA_LEQUE
    return 0
