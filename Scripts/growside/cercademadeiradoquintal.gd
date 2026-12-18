class_name CercaDeMadeiraDoQuintal
extends RefCounted

## Fatia 1233: a cerca de madeira clara em volta do quintal emendava com os campos de trigo da vila e a visita chegava e tirava foto da cerca com o dourado atras e cada visita rendia prata

const PRECO_CERCA := 2560
const GORJETA_CERCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CERCA)
	comprada = true

static func gorjeta_cerca() -> int:
	return GORJETA_CERCA if comprada else 0
