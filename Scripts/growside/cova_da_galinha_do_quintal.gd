class_name CovaDaGalinhaDoQuintal
extends RefCounted

## Fatia 2716: a cova da galinha no quintal rendia o ovo do almoço e a visita que recolhia o ovo fresco levava o mimo da dona e cada visita rendia prata

const PRECO_COVAGALINHA := 6997
const GORJETA_COVAGALINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAGALINHA)
	comprada = true

static func gorjeta_covagalinha() -> int:
	return GORJETA_COVAGALINHA if comprada else 0
