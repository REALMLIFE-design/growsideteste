class_name CovaDoPessegoDoQuintal
extends RefCounted

## Fatia 3301: Cova de pessego no quintal do Levi, caroco plantado na esperanca de pomar no fundo do quintal.

const PRECO_COVAPESSEGO := 8752
const GORJETA_COVAPESSEGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAPESSEGO)
	comprada = true

static func gorjeta_covapessego() -> int:
	return GORJETA_COVAPESSEGO if comprada else 0
