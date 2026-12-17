class_name JamboDoQuintal
extends RefCounted

const PRECO_JAMBO := 2119
const GORJETA_JAMBO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JAMBO)
	comprada = true

static func gorjeta_jambo() -> int:
	return GORJETA_JAMBO if comprada else 0
