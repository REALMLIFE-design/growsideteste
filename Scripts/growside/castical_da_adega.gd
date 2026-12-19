class_name CasticalDaAdega
extends RefCounted

## Fatia 1305: o castical de lata na mesa da adega segurava a vela firme no vento da porta e a luz parada deixava o papo comprido e cada visita rendia prata

const PRECO_CASTICAL := 2764
const GORJETA_CASTICAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CASTICAL)
	comprada = true

static func gorjeta_castical() -> int:
	return GORJETA_CASTICAL if comprada else 0
