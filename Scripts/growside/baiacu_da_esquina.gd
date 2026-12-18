class_name BaiacuDaEsquina
extends RefCounted

## Fatia 2329: baiacu de barbante girava no vento e cada visita rendia prata

const PRECO_BAIACU := 5836
const GORJETA_BAIACU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BAIACU)
	comprada = true

static func gorjeta_baiacu() -> int:
	return GORJETA_BAIACU if comprada else 0
