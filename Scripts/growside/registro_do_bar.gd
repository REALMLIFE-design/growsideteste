class_name RegistroDoBar
extends RefCounted

## Fatia 1508: o registro de bronze no chão do bar virava o valvula da história e a visita que girava o registro ouvia o cano da casa responder num baque seco e cada visita rendia prata

const PRECO_registro := 3373
const GORJETA_registro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_registro)
	comprada = true

static func gorjeta_registro() -> int:
	return GORJETA_registro if comprada else 0
