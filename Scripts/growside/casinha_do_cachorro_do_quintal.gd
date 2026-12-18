class_name CasinhaDoCachorroDoQuintal
extends RefCounted

## Fatia 2251: casinha do cachorro que guardava o quintal e cada visita rendia prata

const PRECO_CASINHA := 5602
const GORJETA_CASINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CASINHA)
	comprada = true

static func gorjeta_casinha() -> int:
	return GORJETA_CASINHA if comprada else 0
