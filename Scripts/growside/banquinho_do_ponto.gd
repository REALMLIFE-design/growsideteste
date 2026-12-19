class_name BanquinhoDoPonto
extends RefCounted

## Fatia 2727: o banquinho de plástico no ponto era o trono do fila de sempre e a visita que sentava no banquinho ficava ate passar o busao e cada visita rendia prata

const PRECO_BANQUINHO := 7030
const GORJETA_BANQUINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANQUINHO)
	comprada = true

static func gorjeta_banquinho() -> int:
	return GORJETA_BANQUINHO if comprada else 0
