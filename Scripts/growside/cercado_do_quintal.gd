class_name CercadoDoQuintal
extends RefCounted

## Fatia 1706: o cercado do quintal protegia a horta do bicho da noite e a visita que olhava o cercado do quintal elogiava o alface da casa e cada visita rendia prata

const PRECO_cercado := 3967
const GORJETA_cercado := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cercado)
	comprada = true

static func gorjeta_cercado() -> int:
	return GORJETA_cercado if comprada else 0
