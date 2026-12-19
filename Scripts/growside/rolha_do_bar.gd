class_name RolhaDoBar
extends RefCounted

## Fatia 1518: a rolha de cortiça no balcão do bar guardava a garrafa aberta da casa e a visita que pedia um dedo de vinho elogiava a rolha que conservava e cada visita rendia prata

const PRECO_rolha := 3403
const GORJETA_rolha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_rolha)
	comprada = true

static func gorjeta_rolha() -> int:
	return GORJETA_rolha if comprada else 0
