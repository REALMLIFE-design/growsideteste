class_name MatracaDoEventos
extends RefCounted

const PRECO_MATRACA := 2185
const GORJETA_MATRACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MATRACA)
	comprada = true

static func gorjeta_matraca() -> int:
	return GORJETA_MATRACA if comprada else 0
