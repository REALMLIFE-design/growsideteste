extends RefCounted
class_name ChaveiroDaApolice

## Fatia 461: o chaveiro de latão que o despachante
## pendura na apólice, comprado por R$241: cada indenização
## paga pelo seguro rende +R$10 da caixinha do despachante.

const PRECO_CHAVEIRO := 241
const CAIXINHA_CHAVEIRO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHAVEIRO):
		return false
	comprada = true
	return true

static func caixinha_chaveiro() -> int:
	if comprada:
		return CAIXINHA_CHAVEIRO
	return 0
