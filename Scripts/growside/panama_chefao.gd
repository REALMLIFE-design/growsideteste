extends RefCounted
class_name PanamaDoChefao

## Fatia 747: cada visita rende +R$11
## o chapéu panamá que o chefe so tirava pra cumprimentar

const PRECO_PANAMA := 1099
const GORJETA_PANAMA := 11

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_PANAMA):
        return false
    comprada = true
    return true

static func gorjeta_panama() -> int:
    if comprada:
        return GORJETA_PANAMA
    return 0
