class_name PortaCanudosDoBar
extends RefCounted

## Fatia 1323: o porta-canudos de latinha no balcão do bar tinha canudo pra toda gelada e a visita que pedia dois levava pro colega da mesa do fundo e cada visita rendia prata

const PRECO_CANUDOS := 2818
const GORJETA_CANUDOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANUDOS)
	comprada = true

static func gorjeta_canudos() -> int:
	return GORJETA_CANUDOS if comprada else 0
