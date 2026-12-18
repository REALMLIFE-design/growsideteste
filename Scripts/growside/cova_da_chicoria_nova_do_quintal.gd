class_name CovaDaChicoriaNovaDoQuintal
extends RefCounted

## Fatia 3031: a cova da chicoria nova do quintal rebrotou sozinha na beira do canteiro e a visita que colheu a chicoria nova da cova levou o amarguinho certo da salada e cada visita rendia prata

const PRECO_COVACHICORIANOVA := 7942
const GORJETA_COVACHICORIANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACHICORIANOVA)
	comprada = true

static func gorjeta_covachicorianova() -> int:
	return GORJETA_COVACHICORIANOVA if comprada else 0
