class_name ColchaDoBancoDoAdego
extends RefCounted

## Fatia 2960: a colcha do banco do adego de retalhos da dona cobria o banco do alpendre e a visita que sentou na colcha do banco cochilou a sesta abençoada e cada visita rendia prata

const PRECO_COLCHABANCO := 7729
const GORJETA_COLCHABANCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLCHABANCO)
	comprada = true

static func gorjeta_colchabanco() -> int:
	return GORJETA_COLCHABANCO if comprada else 0
