class_name CovaDaRuculaDoQuintal
extends RefCounted

## Fatia 2841: a cova da rucula do quintal germia em dez dias na terra quente e a visita que colhia a folha da rucula levava o amarguinho bom do tempero da salada e cada visita rendia prata

const PRECO_COVARUCULA := 7372
const GORJETA_COVARUCULA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVARUCULA)
	comprada = true

static func gorjeta_covarucula() -> int:
	return GORJETA_COVARUCULA if comprada else 0
