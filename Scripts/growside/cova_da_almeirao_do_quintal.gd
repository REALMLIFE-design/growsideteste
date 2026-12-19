class_name CovaDaAlmeiraoDoQuintal
extends RefCounted

## Fatia 2891: a cova do almeirao do quintal amarga bom na salada da tarde e a visita que colhia o almeirao da cova levava a receita do refogado da vovo e cada visita rendia prata

const PRECO_COVAALMEIRAO := 7522
const GORJETA_COVAALMEIRAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAALMEIRAO)
	comprada = true

static func gorjeta_covaalmeirao() -> int:
	return GORJETA_COVAALMEIRAO if comprada else 0
