class_name UrnaDaRifa
extends RefCounted

const PRECO_URNA := 1921
const GORJETA_URNA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_URNA)
	comprada = true

static func gorjeta_urna() -> int:
	return GORJETA_URNA if comprada else 0
