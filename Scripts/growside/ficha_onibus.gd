extends RefCounted
class_name FichaDoOnibus

## Fatia 237: a ficha do ônibus, comprada na Loja por R$250.
## Cobrador que fecha a madrugada ganha ficha com o motorista:
## o cobrador feito na madrugada paga +R$15 de gorjeta dos
## passageiros do último bonde.

const PRECO_FICHA := 250
const GORJETA_NOITE := 15

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_FICHA):
        return false
    comprada = true
    return true

static func gorjeta_noite() -> int:
    if comprada and TurnosDaCidade.noite:
        return GORJETA_NOITE
    return 0
