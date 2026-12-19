class_name AlambiqueDeVoDaAdega
extends RefCounted

## Fatia 2025: o alambique da vo da adega borbulhou na cozinha do fundo com o cobre enegrecido de sempre e o fregues que provou o destilado do alambique da vo da adega e cada visita rendia prata

const PRECO_ALAMBIQUEVO := 4924
const GORJETA_ALAMBIQUEVO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ALAMBIQUEVO)
	comprada = true

static func gorjeta_alambiquevo() -> int:
	return GORJETA_ALAMBIQUEVO if comprada else 0
