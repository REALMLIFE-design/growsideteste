class_name TrucoDaSorte
extends RefCounted

const PRECO_TRUCO := 1873
const GORJETA_TRUCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRUCO)
	comprada = true

static func gorjeta_truco() -> int:
	return GORJETA_TRUCO if comprada else 0
