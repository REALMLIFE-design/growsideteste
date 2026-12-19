class_name GanchoDeDuasDoPonto
extends RefCounted

## Fatia 2037: o gancho de duas do ponto segurou o casaco do fregues apressado com o ferro retocado de sempre e a visita que pendurou o casaco no gancho de duas do ponto e cada visita rendia prata

const PRECO_GANCHODUAS := 4960
const GORJETA_GANCHODUAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GANCHODUAS)
	comprada = true

static func gorjeta_ganchoduas() -> int:
	return GORJETA_GANCHODUAS if comprada else 0
