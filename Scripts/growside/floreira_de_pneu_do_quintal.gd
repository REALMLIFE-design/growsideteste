class_name FloreiraDePneuDoQuintal
extends RefCounted

## Fatia 2571: A floreira de pneu do quintal, pintada de verde clara, que cria begonia e recicla rodagem velha.

const PRECO_florepneu := 6562
const GORJETA_florepneu := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_florepneu)
	comprada = true

static func gorjeta_florepneu() -> int:
	return GORJETA_florepneu if comprada else 0
