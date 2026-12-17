extends RefCounted
class_name FiguinhaDaSorte

## Fatia 809: cada visita rende +R$11
## a figuinha que vira a sorte do avesso

const PRECO_FIGUINHA := 1285
const GORJETA_FIGUINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FIGUINHA):
		return false
	comprada = true
	return true

static func gorjeta_figuinha() -> int:
	if comprada:
		return GORJETA_FIGUINHA
	return 0
