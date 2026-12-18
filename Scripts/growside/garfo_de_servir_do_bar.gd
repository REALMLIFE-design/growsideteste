class_name GarfoDeServirDoBar
extends RefCounted

## Fatia 2383: Garfo de servir de duo no bar e cada visita rendia prata

const PRECO_garfoservir := 5998
const GORJETA_garfoservir := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_garfoservir)
	comprada = true

static func gorjeta_garfoservir() -> int:
	return GORJETA_garfoservir if comprada else 0
