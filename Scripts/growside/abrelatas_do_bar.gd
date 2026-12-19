class_name AbrelatasDoBar
extends RefCounted

## Fatia 3677: Abrelatas do Bar, O abrelatas do bar abria a lata do petisco da visita na hora..

const PRECO_LATA := 9340
const GORJETA_LATA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LATA)
	comprada = true

static func gorjeta_lata() -> int:
	return GORJETA_LATA if comprada else 0
