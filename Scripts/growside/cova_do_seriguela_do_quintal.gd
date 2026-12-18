class_name CovaDoSeriguelaDoQuintal
extends RefCounted

## Fatia 3406: A cova do serigueleiro no quintal, fruta de mermão amarela que o Nino vende no pacotinho na esquina.

const PRECO_COVASERIGUELA := 9067
const GORJETA_COVASERIGUELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVASERIGUELA)
	comprada = true

static func gorjeta_covaseriguela() -> int:
	return GORJETA_COVASERIGUELA if comprada else 0
