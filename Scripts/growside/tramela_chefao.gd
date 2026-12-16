extends RefCounted
class_name TramelaDoChefao

## Fatia 734: cada contrato rende +R$11
## a tramela que abria a porta fechada da mesa grande

const PRECO_TRAMELA := 1060
const GORJETA_TRAMELA := 11

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_TRAMELA):
        return false
    comprada = true
    return true

static func gorjeta_tramela() -> int:
    if comprada:
        return GORJETA_TRAMELA
    return 0
