class_name CadeiraDePlasticoDoBar
extends RefCounted

## Fatia 2578: A cadeira de plastico do bar, azul e craqueada de sol, que ja foi pra praia, pra festa e voltou pra calçada.

const PRECO_cadplast := 6583
const GORJETA_cadplast := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cadplast)
	comprada = true

static func gorjeta_cadplast() -> int:
	return GORJETA_cadplast if comprada else 0
