class_name CovaDaCagaitaDoQuintal
extends RefCounted

## Fatia 3376: Cova da cagaita no quintal, florzinha amarela de inverno que vira fruta azeda de tarde.

const PRECO_COVACAGAITA := 8977
const GORJETA_COVACAGAITA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACAGAITA)
	comprada = true

static func gorjeta_covacagaita() -> int:
	return GORJETA_COVACAGAITA if comprada else 0
