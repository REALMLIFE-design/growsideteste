class_name CovaDaCouveDoQuintal
extends RefCounted

## Fatia 2871: a cova da couve do quintal medra na terra adubada do inverno e a visita que colhia a folha da couve da cova levava o caldo verde da sopa de domingo e cada visita rendia prata

const PRECO_COVACOUVE := 7462
const GORJETA_COVACOUVE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACOUVE)
	comprada = true

static func gorjeta_covacouve() -> int:
	return GORJETA_COVACOUVE if comprada else 0
