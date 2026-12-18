class_name CovaDaErvilhaNovaDoQuintal
extends RefCounted

## Fatia 3021: a cova da ervilha nova do quintal trepou na estaca nova da horta e a visita que colheu a ervilha nova da cova levou a sopa clara da noite e cada visita rendia prata

const PRECO_COVAERVILHANOVA := 7912
const GORJETA_COVAERVILHANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAERVILHANOVA)
	comprada = true

static func gorjeta_covaervilhanova() -> int:
	return GORJETA_COVAERVILHANOVA if comprada else 0
