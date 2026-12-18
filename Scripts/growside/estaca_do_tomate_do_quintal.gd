class_name EstacaDoTomateDoQuintal
extends RefCounted

## Fatia 2866: a estaca do tomate do quintal amparava o pé pesado de fruto na cova e a visita que amarrava o pé do tomate na estaca levava a receita do molho da colheita e cada visita rendia prata

const PRECO_ESTACATOMATE := 7447
const GORJETA_ESTACATOMATE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTACATOMATE)
	comprada = true

static func gorjeta_estacatomate() -> int:
	return GORJETA_ESTACATOMATE if comprada else 0
