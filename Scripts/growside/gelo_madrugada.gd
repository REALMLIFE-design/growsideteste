extends RefCounted
class_name GeloDaMadrugada

## Fatia 244: o gelo da madrugada, comprado na Loja por R$220.
## Gelada vendida de madrugada rende mais: a festa acaba tarde
## e ninguem encontra gelo na esquina — a gelada vendida na
## madrugada soma +R$10.

const PRECO_GELO := 220
const GORJETA_NOITE := 10

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_GELO):
        return false
    comprada = true
    return true

static func gorjeta_noite() -> int:
    if comprada and TurnosDaCidade.noite:
        return GORJETA_NOITE
    return 0
