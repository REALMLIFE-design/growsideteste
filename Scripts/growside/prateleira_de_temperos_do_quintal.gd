class_name PrateleiraDeTemperosDoQuintal
extends RefCounted

## Fatia 2286: prateleira de temperos que cheirava a horta da casa e cada visita rendia prata

const PRECO_PRATEMP := 5707
const GORJETA_PRATEMP := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATEMP)
	comprada = true

static func gorjeta_pratemp() -> int:
	return GORJETA_PRATEMP if comprada else 0
