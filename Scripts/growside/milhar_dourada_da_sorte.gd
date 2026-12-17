class_name MilharDouradaDaSorte
extends RefCounted

const PRECO_MILHAR_DOURADA := 2467
const GORJETA_MILHAR_DOURADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MILHAR_DOURADA)
	comprada = true

static func gorjeta_sorte() -> int:
	return GORJETA_MILHAR_DOURADA if comprada else 0
