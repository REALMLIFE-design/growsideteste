class_name CopoAmericanoDoBar
extends RefCounted

## Fatia 1588: o copo americano do bar media a rodada da mesa de baralho e a visita que brinda no copo americano pedia a segunda rodada da casa e cada visita rendia prata

const PRECO_copo := 3613
const GORJETA_copo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_copo)
	comprada = true

static func gorjeta_copo() -> int:
	return GORJETA_copo if comprada else 0
