class_name RedeDeDormirDoQuintal
extends RefCounted

## Fatia 2261: rede de dormir que balancava a sesta e cada visita rendia prata

const PRECO_REDEDOM := 5632
const GORJETA_REDEDOM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REDEDOM)
	comprada = true

static func gorjeta_rededom() -> int:
	return GORJETA_REDEDOM if comprada else 0
