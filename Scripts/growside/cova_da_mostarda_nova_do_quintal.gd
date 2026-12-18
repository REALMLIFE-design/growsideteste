class_name CovaDaMostardaNovaDoQuintal
extends RefCounted

## Fatia 3121: a cova da mostarda nova do quintal abriu a folha recortada na terra fertil do canteiro e a visita que colheu a mostarda nova da cova apimentou o refogado da janta na medida e cada visita rendia prata

const PRECO_COVAMOSTARDANOVA := 8212
const GORJETA_COVAMOSTARDANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAMOSTARDANOVA)
	comprada = true

static func gorjeta_covamostardanova() -> int:
	return GORJETA_COVAMOSTARDANOVA if comprada else 0
