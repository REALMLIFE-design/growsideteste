class_name TiraRolhasDoBar
extends RefCounted

## Fatia 3837: Tira Rolhas do Bar, O tira rolhas do bar abria a garrafa da visita com desenvoltura..

const PRECO_ROLHA := 9500
const GORJETA_ROLHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLHA)
	comprada = true

static func gorjeta_rolha() -> int:
	return GORJETA_ROLHA if comprada else 0
