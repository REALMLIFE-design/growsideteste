extends RefCounted
class_name LousaDoBoletim

## Fatia 712: cada visita rende +R$11
## a lousa onde a nota aparecia antes de virar papel

const PRECO_LOUSA := 994
const GORJETA_LOUSA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LOUSA):
		return false
	comprada = true
	return true

static func gorjeta_lousa() -> int:
	if comprada:
		return GORJETA_LOUSA
	return 0
