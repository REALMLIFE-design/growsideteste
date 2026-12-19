class_name EsteiraDoQuintal
extends RefCounted

## Fatia 2241: esteira do quintal que descansava a tarde e cada visita rendia prata

const PRECO_ESTEIRA := 5572
const GORJETA_ESTEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTEIRA)
	comprada = true

static func gorjeta_esteira() -> int:
	return GORJETA_ESTEIRA if comprada else 0
