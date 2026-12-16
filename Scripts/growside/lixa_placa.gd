extends RefCounted
class_name LixaDaPlaca

## Fatia 779: cada visita rende +R$11
## a lixa que deixava a placa lisa e pronta pro verniz novo

const PRECO_LIXA := 1195
const GORJETA_LIXA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LIXA):
		return false
	comprada = true
	return true

static func gorjeta_lixa() -> int:
	if comprada:
		return GORJETA_LIXA
	return 0
