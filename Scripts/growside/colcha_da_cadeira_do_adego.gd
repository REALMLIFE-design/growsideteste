class_name ColchaDaCadeiraDoAdego
extends RefCounted

## Fatia 3015: a colcha da cadeira do adego de trico da dona vestia a cadeira da janela e a visita que sentou na colcha da cadeira leu o jornal da tarde no balcão e cada visita rendia prata

const PRECO_COLCHACADEIRA := 7894
const GORJETA_COLCHACADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLCHACADEIRA)
	comprada = true

static func gorjeta_colchacadeira() -> int:
	return GORJETA_COLCHACADEIRA if comprada else 0
