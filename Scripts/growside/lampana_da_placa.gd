extends RefCounted
class_name LampanaDaPlaca

## Fatia 807: cada visita rende +R$11
## a lampana que ilumina a placa de noite

const PRECO_LAMPANA := 1279
const GORJETA_LAMPANA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LAMPANA):
		return false
	comprada = true
	return true

static func gorjeta_lampana() -> int:
	if comprada:
		return GORJETA_LAMPANA
	return 0
