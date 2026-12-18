class_name PortaGuardanapoDoBar
extends RefCounted

## Fatia 1318: o porta-guardanapo de lata no balcão do bar segurava o guardanapo contra o vento da porta e a visita anotava o recado da rodada nele e cada visita rendia prata

const PRECO_GUARDANAPO := 2803
const GORJETA_GUARDANAPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUARDANAPO)
	comprada = true

static func gorjeta_guardanapo() -> int:
	return GORJETA_GUARDANAPO if comprada else 0
