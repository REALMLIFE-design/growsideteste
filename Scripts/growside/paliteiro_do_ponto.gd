class_name PaliteiroDoPonto
extends RefCounted

## Fatia 2587: paliteiros de madeira numa lata enfeitada no balcao

const PRECO_PALITEIRO := 6610
const GORJETA_PALITEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALITEIRO)
	comprada = true

static func gorjeta_paliteiro() -> int:
	return GORJETA_PALITEIRO if comprada else 0
