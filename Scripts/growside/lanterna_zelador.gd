extends RefCounted
class_name LanternaDoZelador

## Fatia 238: a lanterna do zelador, comprada na Loja por R$230.
## Ronda de madrugada com lanterna nova rende mais: o prédio
## inteiro dorme tranquilo e o síndico paga a diferença — o
## zelador feito na madrugada soma +R$20.

const PRECO_LANTERNA := 230
const GORJETA_NOITE := 20

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_LANTERNA):
        return false
    comprada = true
    return true

static func gorjeta_noite() -> int:
    if comprada and TurnosDaCidade.noite:
        return GORJETA_NOITE
    return 0
