extends RefCounted
class_name EspatulaDoOleo

## Fatia 767: cada visita rende +R$11
## a espatula que tirava o oleo velho da vareta sem sujar nada

const PRECO_ESPATULA := 1159
const GORJETA_ESPATULA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESPATULA):
		return false
	comprada = true
	return true

static func gorjeta_espatula() -> int:
	if comprada:
		return GORJETA_ESPATULA
	return 0
