extends RefCounted
class_name TurbinaDaLavagem

## Fatia 231: a turbina da lavagem, comprada na Loja por R$250.
## O esquema do celular fica redondo: a lavagem pelo celular
## devolve +5 pontos por cento a mais da grana suja, no
## corridorsinho ou no Comendador.

const PRECO_TURBINA := 250
const GANHO_TAXA := 0.05

static var comprada := false

static func comprar() -> bool:
    if comprada:
        return false
    if not Grana.gastar(PRECO_TURBINA):
        return false
    comprada = true
    return true

static func ganho_taxa() -> float:
    if comprada:
        return GANHO_TAXA
    return 0.0
