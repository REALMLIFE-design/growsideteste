class_name CovaDaCebolaBrancaDoQuintal
extends RefCounted

## Fatia 2895: a cova da cebola branca do quintal se semeava na lua cheia da parceria do vizinho e a visita que colhia a cebola branca da cova levava o tempero do refogado e cada visita rendia prata

const PRECO_COVACEBOLABRANCA := 7534
const GORJETA_COVACEBOLABRANCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACEBOLABRANCA)
	comprada = true

static func gorjeta_covacebolabranca() -> int:
	return GORJETA_COVACEBOLABRANCA if comprada else 0
