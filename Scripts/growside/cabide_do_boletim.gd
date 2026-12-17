class_name CabideDoBoletim
extends RefCounted

const PRECO_CABIDE := 2413
const GORJETA_CABIDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CABIDE)
	comprada = true

static func gorjeta_boletim() -> int:
	return GORJETA_CABIDE if comprada else 0
