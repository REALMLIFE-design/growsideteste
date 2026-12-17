class_name CaciqueDoChefao
extends RefCounted

const PRECO_CACIQUE := 1729
const GORJETA_CACIQUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CACIQUE)
	comprada = true

static func gorjeta_cacique() -> int:
	return GORJETA_CACIQUE if comprada else 0
