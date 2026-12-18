class_name CataVentoDaEsquina
extends RefCounted

## Fatia 1979: o cata vento da esquina girava no poste do corredor com o vento da ladeira e a molecada que contava o cata vento da esquina apostava o turno do vento no recreio e cada visita rendia prata

const PRECO_CATAVENTO := 4786
const GORJETA_CATAVENTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATAVENTO)
	comprada = true

static func gorjeta_catavento() -> int:
	return GORJETA_CATAVENTO if comprada else 0
