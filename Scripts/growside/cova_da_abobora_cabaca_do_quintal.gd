class_name CovaDaAboboraCabacaDoQuintal
extends RefCounted

## Fatia 2991: a cova da abobora cabaca do quintal deitou o gordo no chão do terreiro e a visita que partiu a abobora cabaca da cova levou o doce de panela da semana e cada visita rendia prata

const PRECO_COVAABOBORACABACA := 7822
const GORJETA_COVAABOBORACABACA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAABOBORACABACA)
	comprada = true

static func gorjeta_covaaboboracabaca() -> int:
	return GORJETA_COVAABOBORACABACA if comprada else 0
