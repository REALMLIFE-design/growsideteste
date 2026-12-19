class_name SacaRolhasDoBar
extends RefCounted

## Fatia 3667: Saca Rolhas do Bar, O saca rolhas do bar abria a garrafa da visita com desenvoltura..

const PRECO_ROLHA := 9330
const GORJETA_ROLHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLHA)
	comprada = true

static func gorjeta_rolha() -> int:
	return GORJETA_ROLHA if comprada else 0
