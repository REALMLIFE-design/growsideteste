class_name CovaDaHortelaNovaDoQuintal
extends RefCounted

## Fatia 3126: a cova da hortela nova do quintal tomou o canteiro de cheiro bom na beira do chafariz da casa e a visita que colheu a hortela nova da cova fez o cha da tarde inteiro e cada visita rendia prata

const PRECO_COVAHORTELANOVA := 8227
const GORJETA_COVAHORTELANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAHORTELANOVA)
	comprada = true

static func gorjeta_covahortelanova() -> int:
	return GORJETA_COVAHORTELANOVA if comprada else 0
