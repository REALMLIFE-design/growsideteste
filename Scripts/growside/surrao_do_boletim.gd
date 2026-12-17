class_name SurraoDoBoletim
extends RefCounted

const PRECO_SURRAO := 1858
const GORJETA_SURRAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SURRAO)
	comprada = true

static func gorjeta_surrao() -> int:
	return GORJETA_SURRAO if comprada else 0
