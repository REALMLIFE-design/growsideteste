extends RefCounted
class_name BoneDaMadrugada

## Fatia 234: o boné da madrugada, comprado na Loja por R$240.
## Bico de madrugada rende mais: com a rua vazia, o Dedé paga o
## risco — o laranja feito na madrugada soma +R$20 sujo.

const PRECO_BONE := 240
const PAGAMENTO_NOITE := 20

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_BONE):
        return false
    comprada = true
    return true

static func pagamento_noite() -> int:
    if comprada and TurnosDaCidade.noite:
        return PAGAMENTO_NOITE
    return 0
