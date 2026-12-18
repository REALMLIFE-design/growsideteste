class_name CovaDaErvilhaDoQuintal
extends RefCounted

## Fatia 2911: a cova da ervilha do quintal trepava na estaca do feijao vizinho e a visita que colheu a ervilha da cova levou a sopa verde da noite e cada visita rendia prata

const PRECO_COVAERVILHA := 7582
const GORJETA_COVAERVILHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAERVILHA)
	comprada = true

static func gorjeta_covaervilha() -> int:
	return GORJETA_COVAERVILHA if comprada else 0
