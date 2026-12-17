class_name AbanoDoBoletim
extends RefCounted

const PRECO_ABANO := 1819
const GORJETA_ABANO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ABANO)
	comprada = true

static func gorjeta_abano() -> int:
	return GORJETA_ABANO if comprada else 0
