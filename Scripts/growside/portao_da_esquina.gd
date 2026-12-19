class_name PortaoDaEsquina
extends RefCounted

## Fatia 2699: o portao de ferro na esquina rangia de manha e a visita que esperava o portao abrir contava o novidade do dia e cada visita rendia prata

const PRECO_PORTAO := 6946
const GORJETA_PORTAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTAO)
	comprada = true

static func gorjeta_portao() -> int:
	return GORJETA_PORTAO if comprada else 0
