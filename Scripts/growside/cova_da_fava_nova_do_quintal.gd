class_name CovaDaFavaNovaDoQuintal
extends RefCounted

## Fatia 3096: a cova da fava nova do quintal subiu a rama no varal do canteiro da semana e a visita que debulhou a fava nova da cova levou a panela cheia da janta e cada visita rendia prata

const PRECO_COVAFAVANOVA := 8137
const GORJETA_COVAFAVANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAFAVANOVA)
	comprada = true

static func gorjeta_covafavanova() -> int:
	return GORJETA_COVAFAVANOVA if comprada else 0
