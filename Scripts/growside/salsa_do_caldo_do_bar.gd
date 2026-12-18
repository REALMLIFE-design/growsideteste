class_name SalsaDoCaldoDoBar
extends RefCounted

## Fatia 3318: Galhinho de salsa picada por cima do caldo do bar, verde que dá cor de prato feito.

const PRECO_SALSACALDO := 8803
const GORJETA_SALSACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SALSACALDO)
	comprada = true

static func gorjeta_salsacaldo() -> int:
	return GORJETA_SALSACALDO if comprada else 0
