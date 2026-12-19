class_name PrateleiraDeCachacaDoBar
extends RefCounted

## Fatia 2193: a prateleira de cachaca do bar alinhava a marca da casa e cada visita rendia prata

const PRECO_PRATCACHACA := 5428
const GORJETA_PRATCACHACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATCACHACA)
	comprada = true

static func gorjeta_pratcachaca() -> int:
	return GORJETA_PRATCACHACA if comprada else 0
