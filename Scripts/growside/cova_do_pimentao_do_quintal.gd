class_name CovaDoPimentaoDoQuintal
extends RefCounted

## Fatia 2856: a cova do pimentao do quintal se adubava com a cinza do fogão a lenha e a visita que colhia o pimentao vermelho da cova levava o molho do domingo e cada visita rendia prata

const PRECO_COVAPIMENTAO := 7417
const GORJETA_COVAPIMENTAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAPIMENTAO)
	comprada = true

static func gorjeta_covapimentao() -> int:
	return GORJETA_COVAPIMENTAO if comprada else 0
