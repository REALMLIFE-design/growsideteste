class_name CovaDaCouveNovaDoQuintal
extends RefCounted

## Fatia 3066: a cova da couve nova do quintal abriu a folha lisa na sombra do muro da casa e a visita que colheu a couve nova da cova levou o refogado verde da janta e cada visita rendia prata

const PRECO_COVACOUVENOVA := 8047
const GORJETA_COVACOUVENOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACOUVENOVA)
	comprada = true

static func gorjeta_covacouvenova() -> int:
	return GORJETA_COVACOUVENOVA if comprada else 0
