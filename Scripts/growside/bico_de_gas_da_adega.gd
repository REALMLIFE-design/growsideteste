class_name BicoDeGasDaAdega
extends RefCounted

## Fatia 2295: bico de gas que esquentava o cafe e cada visita rendia prata

const PRECO_BICOGAS := 5734
const GORJETA_BICOGAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BICOGAS)
	comprada = true

static func gorjeta_bicogas() -> int:
	return GORJETA_BICOGAS if comprada else 0
