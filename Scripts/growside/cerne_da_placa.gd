class_name CerneDaPlaca
extends RefCounted

const PRECO_CERNE := 1981
const GORJETA_CERNE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CERNE)
	comprada = true

static func gorjeta_cerne() -> int:
	return GORJETA_CERNE if comprada else 0
