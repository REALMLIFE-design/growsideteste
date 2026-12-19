class_name CovaDoDamascoDoQuintal
extends RefCounted

## Fatia 3321: Cova do damasqueiro no quintal, caroco que veio de longe e brotou teimoso na terra vermelha.

const PRECO_COVADAMASCO := 8812
const GORJETA_COVADAMASCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVADAMASCO)
	comprada = true

static func gorjeta_covadamasco() -> int:
	return GORJETA_COVADAMASCO if comprada else 0
