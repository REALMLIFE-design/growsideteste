class_name IsqueiroDeMesaDoPonto
extends RefCounted

## Fatia 2357: isqueiro de mesa acendia o cigarro alheio e cada visita rendia prata

const PRECO_ISQMESA := 5920
const GORJETA_ISQMESA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ISQMESA)
	comprada = true

static func gorjeta_isqmesa() -> int:
	return GORJETA_ISQMESA if comprada else 0
