class_name RodaDeCarrocaDoQuintal
extends RefCounted

## Fatia 2126: a roda de carroca do quintal guardou a lembrança do frete com o aro enferrujado de sempre e a visita que girou a roda de carroca do quintal e cada visita rendia prata

const PRECO_RODACARR := 5227
const GORJETA_RODACARR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RODACARR)
	comprada = true

static func gorjeta_rodacarr() -> int:
	return GORJETA_RODACARR if comprada else 0
