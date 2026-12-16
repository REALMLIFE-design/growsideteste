extends RefCounted
class_name TrenaDaPlaca

## Fatia 714: cada visita rende +R$11
## a trena que media a placa certa na primeira vez

const PRECO_TRENA := 1000
const GORJETA_TRENA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TRENA):
		return false
	comprada = true
	return true

static func gorjeta_trena() -> int:
	if comprada:
		return GORJETA_TRENA
	return 0
