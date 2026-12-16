extends RefCounted
class_name BanquetaDoPonto

## Fatia 735: cada venda rende +R$11
## a banqueta que descansava a perna do fregues fiel

const PRECO_BANQUETA := 1063
const GORJETA_BANQUETA := 11

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_BANQUETA):
        return false
    comprada = true
    return true

static func gorjeta_banqueta() -> int:
    if comprada:
        return GORJETA_BANQUETA
    return 0
