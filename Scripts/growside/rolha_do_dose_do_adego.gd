class_name RolhaDoDoseDoAdego
extends RefCounted

## Fatia 3090: a rolha do dose do adego de cortiça nova fechava a garrafa da casa entre uma rodada e outra e a visita que rolou a rolha do dose de novo provou a bebida do dia fresquinha e cada visita rendia prata

const PRECO_ROLHADOSE := 8119
const GORJETA_ROLHADOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLHADOSE)
	comprada = true

static func gorjeta_rolhadose() -> int:
	return GORJETA_ROLHADOSE if comprada else 0
