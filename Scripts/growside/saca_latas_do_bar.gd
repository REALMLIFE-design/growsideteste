class_name SacaLatasDoBar
extends RefCounted

## Fatia 3827: Saca Latas do Bar, O saca latas do bar abria a lata do petisco da visita com facilidade..

const PRECO_LATA := 9490
const GORJETA_LATA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LATA)
	comprada = true

static func gorjeta_lata() -> int:
	return GORJETA_LATA if comprada else 0
