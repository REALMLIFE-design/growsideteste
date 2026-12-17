class_name TulhaDaAdega
extends RefCounted

const PRECO_TULHA := 2455
const GORJETA_TULHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TULHA)
	comprada = true

static func gorjeta_adega() -> int:
	return GORJETA_TULHA if comprada else 0
