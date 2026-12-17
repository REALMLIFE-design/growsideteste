extends RefCounted
class_name PapelaoDoLote

## Fatia 526: a chapa de papelão duplo que forra o fundo de
## cada lote, comprada por R$436: cada lote do atacado embalado
## no papelão rende +R$11 da gorjeta do fundo que não furou.

const PRECO_PAPELAO := 436
const GORJETA_PAPELAO := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_PAPELAO):
		return false
	comprado = true
	return true

static func gorjeta_papelao() -> int:
	if comprado:
		return GORJETA_PAPELAO
	return 0
