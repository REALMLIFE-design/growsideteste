class_name RolhaDaGarrafaDoBar
extends RefCounted

## Fatia 2763: a rolha da garrafa do bar guardava o vinho da garrafa aberta de domingo e a visita que pedia a dose da rolha levava o brinde do dono do bar e cada visita rendia prata

const PRECO_ROLHA := 7138
const GORJETA_ROLHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLHA)
	comprada = true

static func gorjeta_rolha() -> int:
	return GORJETA_ROLHA if comprada else 0
