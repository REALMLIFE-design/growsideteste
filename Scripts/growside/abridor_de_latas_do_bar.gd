class_name AbridorDeLatasDoBar
extends RefCounted

## Fatia 3817: Abridor de Latas do Bar, O abridor de latas do bar abria a lata do petisco da visita na hora..

const PRECO_LATA := 9480
const GORJETA_LATA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LATA)
	comprada = true

static func gorjeta_lata() -> int:
	return GORJETA_LATA if comprada else 0
