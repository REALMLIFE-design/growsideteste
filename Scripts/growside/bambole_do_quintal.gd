class_name BamboleDoQuintal
extends RefCounted

## Fatia 2221: o bambole do quintal girou na brincadeira da tarde e cada visita rendia prata

const PRECO_BAMBOLE := 5512
const GORJETA_BAMBOLE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BAMBOLE)
	comprada = true

static func gorjeta_bambole() -> int:
	return GORJETA_BAMBOLE if comprada else 0
