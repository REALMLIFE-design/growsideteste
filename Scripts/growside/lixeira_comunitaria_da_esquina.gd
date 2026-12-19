class_name LixeiraComunitariaDaEsquina
extends RefCounted

## Fatia 1394: a lixeira comunitária pintada de verde na esquina ensinava a vila a não jogar no chão e a visita que jogava o papel certo recebia o agradecimento da calçada e cada visita rendia prata

const PRECO_LIXEIRA := 3031
const GORJETA_LIXEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIXEIRA)
	comprada = true

static func gorjeta_lixeira() -> int:
	return GORJETA_LIXEIRA if comprada else 0
