class_name AmendoimDoBar
extends RefCounted

const PRECO_AMENDOIM := 2545
const GORJETA_AMENDOIM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AMENDOIM)
	comprada = true

static func gorjeta_amendoim() -> int:
	return GORJETA_AMENDOIM if comprada else 0
