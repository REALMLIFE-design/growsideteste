class_name CortinaDaAdega
extends RefCounted

## Fatia 2340: cortina de retalho separava a cozinha e cada visita rendia prata

const PRECO_CORTINAAD := 5869
const GORJETA_CORTINAAD := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORTINAAD)
	comprada = true

static func gorjeta_cortinaad() -> int:
	return GORJETA_CORTINAAD if comprada else 0
