class_name SmaltoDoBoletim
extends RefCounted

const PRECO_SMALTO := 2125
const GORJETA_SMALTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SMALTO)
	comprada = true

static func gorjeta_smalto() -> int:
	return GORJETA_SMALTO if comprada else 0
