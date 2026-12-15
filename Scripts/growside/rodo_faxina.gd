extends RefCounted
class_name RodoDaFaxina

## Fatia 355: o rodo de borracha que o zelador aposentado deixou
## no depósito do prédio, comprado no celular por R$250: a água sai
## de uma vez e cada faxina aprovada rende o gorjeta do piso seco.

const PRECO_RODO := 250
const GORJETA_POR_FAXINA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_RODO):
		return false
	comprada = true
	return true

static func piso_seco() -> int:
	if comprada:
		return GORJETA_POR_FAXINA
	return 0
