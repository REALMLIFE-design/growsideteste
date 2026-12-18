class_name FunilDeVinhoDaAdega
extends RefCounted

## Fatia 2090: o funil de vinho da adega encheu a garrafa do pedido com o bico amassado de sempre e o fregues que levou o funil de vinho da adega na lata e cada visita rendia prata

const PRECO_FUNILVINHO := 5119
const GORJETA_FUNILVINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FUNILVINHO)
	comprada = true

static func gorjeta_funilvinho() -> int:
	return GORJETA_FUNILVINHO if comprada else 0
