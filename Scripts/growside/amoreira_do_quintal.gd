class_name AmoreiraDoQuintal
extends RefCounted

## Fatia 1711: a amoreira do quintal manchava a calçada de roxo no tempo da fruta e a visita que colhia a amoreira do quintal voltava pra casa lambendo os dedos e cada visita rendia prata

const PRECO_amoreira := 3982
const GORJETA_amoreira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_amoreira)
	comprada = true

static func gorjeta_amoreira() -> int:
	return GORJETA_amoreira if comprada else 0
