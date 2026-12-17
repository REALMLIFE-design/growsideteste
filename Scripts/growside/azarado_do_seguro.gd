class_name AzaradoDoSeguro
extends RefCounted

const PRECO_AZARADO := 2503
const GORJETA_AZARADO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AZARADO)
	comprada = true

static func gorjeta_seguro() -> int:
	return GORJETA_AZARADO if comprada else 0
