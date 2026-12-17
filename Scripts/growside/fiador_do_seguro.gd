class_name FiadorDoSeguro
extends RefCounted

const PRECO_FIADOR := 2062
const GORJETA_FIADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FIADOR)
	comprada = true

static func gorjeta_fiador() -> int:
	return GORJETA_FIADOR if comprada else 0
