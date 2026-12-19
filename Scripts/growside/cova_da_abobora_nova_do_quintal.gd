class_name CovaDaAboboraNovaDoQuintal
extends RefCounted

## Fatia 3086: a cova da abobora nova do quintal abriu a flor amarela na terra adubada do morro e a visita que ajeitou a abobora nova da cova garantiu a sopa do domingo inteira e cada visita rendia prata

const PRECO_COVAABOBORANOVA := 8107
const GORJETA_COVAABOBORANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAABOBORANOVA)
	comprada = true

static func gorjeta_covaaboboranova() -> int:
	return GORJETA_COVAABOBORANOVA if comprada else 0
