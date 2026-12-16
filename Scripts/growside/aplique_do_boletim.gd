class_name ApliqueDoBoletim
extends RefCounted

const PRECO_APLIQUE := 1702
const GORJETA_APLIQUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_APLIQUE)
	comprada = true

static func gorjeta_aplique() -> int:
	return GORJETA_APLIQUE if comprada else 0
