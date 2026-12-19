class_name CarvaoDaAdega
extends RefCounted

## Fatia 2315: carvao da adega que brasava o espetinho e cada visita rendia prata

const PRECO_CARVAO := 5794
const GORJETA_CARVAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARVAO)
	comprada = true

static func gorjeta_carvao() -> int:
	return GORJETA_CARVAO if comprada else 0
