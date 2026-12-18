class_name LampiaoDeQueroseneDaAdega
extends RefCounted

## Fatia 2300: lampiao de querosene que iluminava o porao e cada visita rendia prata

const PRECO_LAMPQERO := 5749
const GORJETA_LAMPQERO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAMPQERO)
	comprada = true

static func gorjeta_lampqero() -> int:
	return GORJETA_LAMPQERO if comprada else 0
