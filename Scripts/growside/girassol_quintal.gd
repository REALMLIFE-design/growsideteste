extends RefCounted
class_name GirassolDoQuintal

## Fatia 749: cada visita rende +R$11
## o girassol que virava pro sol e alegrava o quintal todo

const PRECO_GIRASSOL := 1105
const GORJETA_GIRASSOL := 11

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_GIRASSOL):
        return false
    comprada = true
    return true

static func gorjeta_girassol() -> int:
    if comprada:
        return GORJETA_GIRASSOL
    return 0
