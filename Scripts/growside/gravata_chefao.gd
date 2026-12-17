extends RefCounted
class_name GravataDoChefao

## Fatia 721: cada contrato rende +R$11
## a gravata que fechava o acordo antes da palavra

const PRECO_GRAVATA := 1021
const GORJETA_GRAVATA := 11

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_GRAVATA):
        return false
    comprada = true
    return true

static func gorjeta_gravata() -> int:
    if comprada:
        return GORJETA_GRAVATA
    return 0
