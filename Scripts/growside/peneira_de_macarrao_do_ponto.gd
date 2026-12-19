class_name PeneiraDeMacarraoDoPonto
extends RefCounted

## Fatia 2592: peneira plastica escorrendo macarrao na mercearia

const PRECO_PENEIRAMAC := 6625
const GORJETA_PENEIRAMAC := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRAMAC)
	comprada = true

static func gorjeta_peneiramac() -> int:
	return GORJETA_PENEIRAMAC if comprada else 0
