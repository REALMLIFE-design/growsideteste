class_name BancoDeBalancoDoQuintal
extends RefCounted

## Fatia 2161: o banco de balanço do quintal embalava a sesta no varal de sempre e cada visita rendia prata

const PRECO_BANCOBALAN := 5332
const GORJETA_BANCOBALAN := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCOBALAN)
	comprada = true

static func gorjeta_bancobalan() -> int:
	return GORJETA_BANCOBALAN if comprada else 0
