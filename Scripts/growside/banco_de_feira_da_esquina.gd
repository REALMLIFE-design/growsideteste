class_name BancoDeFeiraDaEsquina
extends RefCounted

## Fatia 2289: banco de feira que descansava a sacola e cada visita rendia prata

const PRECO_BFEIRA := 5716
const GORJETA_BFEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BFEIRA)
	comprada = true

static func gorjeta_bfeira() -> int:
	return GORJETA_BFEIRA if comprada else 0
