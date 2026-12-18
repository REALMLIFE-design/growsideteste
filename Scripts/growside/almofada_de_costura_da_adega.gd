class_name AlmofadaDeCosturaDaAdega
extends RefCounted

## Fatia 1340: a almofada de agulhas no balcão da adega remendava a camisa do fregues apressado e quem saia remendado com carinho voltava agradecendo com uma gelada e cada visita rendia prata

const PRECO_ALMOFADA := 2869
const GORJETA_ALMOFADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ALMOFADA)
	comprada = true

static func gorjeta_almofada() -> int:
	return GORJETA_ALMOFADA if comprada else 0
