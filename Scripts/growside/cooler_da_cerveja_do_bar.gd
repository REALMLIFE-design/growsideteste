class_name CoolerDaCervejaDoBar
extends RefCounted

## Fatia 1438: o cooler branco atrás do balcão do bar guardava a gelada de trás e a visita que pedia a de trás sabia que era a mais gelada do dia e cada visita rendia prata

const PRECO_cooler := 3163
const GORJETA_cooler := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cooler)
	comprada = true

static func gorjeta_cooler() -> int:
	return GORJETA_cooler if comprada else 0
