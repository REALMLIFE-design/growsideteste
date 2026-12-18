class_name ToneuDeMadeiraDaAdega
extends RefCounted

## Fatia 2060: o toneu de madeira da adega arredondou a guarda do vinho com as argolas ferrugentas de sempre e o fregues que girou a torneira do toneu de madeira da adega e cada visita rendia prata

const PRECO_TONEUMADEIRA := 5029
const GORJETA_TONEUMADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TONEUMADEIRA)
	comprada = true

static func gorjeta_toneumadeira() -> int:
	return GORJETA_TONEUMADEIRA if comprada else 0
