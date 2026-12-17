class_name AmortecedorDaSede
extends RefCounted

const PRECO_AMORTECEDOR := 2410
const GORJETA_AMORTECEDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AMORTECEDOR)
	comprada = true

static func gorjeta_sede() -> int:
	return GORJETA_AMORTECEDOR if comprada else 0
