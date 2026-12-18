class_name AlcaDaCuiaDoAdego
extends RefCounted

## Fatia 3185: alca de couro novo que remendou a cuia rachada

const PRECO_ALCACUIA := 8404
const GORJETA_ALCACUIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ALCACUIA)
	comprada = true

static func gorjeta_alcacuia() -> int:
	return GORJETA_ALCACUIA if comprada else 0
