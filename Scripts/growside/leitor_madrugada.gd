extends RefCounted
class_name LeitorDaMadrugada

## Fatia 235: o leitor da madrugada, comprado na Loja por R$260.
## Cartão clonado de madrugada rende mais: sistema dorme, fraude
## passa — o cartão feito na madrugada soma +R$30 sujo.

const PRECO_LEITOR := 260
const PAGAMENTO_NOITE := 30

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_LEITOR):
        return false
    comprada = true
    return true

static func pagamento_noite() -> int:
    if comprada and TurnosDaCidade.noite:
        return PAGAMENTO_NOITE
    return 0
