class_name CovaDaCerejaDoQuintal
extends RefCounted

## Fatia 3246: cerejeira miudinha do quintal que dá punhado, não saco

const PRECO_COVACEREJA := 8587
const GORJETA_COVACEREJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACEREJA)
	comprada = true

static func gorjeta_covacereja() -> int:
	return GORJETA_COVACEREJA if comprada else 0
