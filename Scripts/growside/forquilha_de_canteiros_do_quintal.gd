class_name ForquilhaDeCanteirosDoQuintal
extends RefCounted

## Fatia 3913: Forquilha de Canteiros do Quintal, A forquilha de canteiros do quintal revolvia a terra da dona..

const PRECO_CANTEIROS_QUINTAL := 9576
const GORJETA_CANTEIROS_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANTEIROS_QUINTAL)
	comprada = true

static func gorjeta_canteiros_quintal() -> int:
	return GORJETA_CANTEIROS_QUINTAL if comprada else 0
