class_name MarmeleiroDoQuintal
extends RefCounted

## Fatia 1531: o marmeleiro do quintal dava a fruta da goiabada cascão e a visita que colhia o marmelo levava o pote da geleia da vó e cada visita rendia prata

const PRECO_marmeleiro := 3442
const GORJETA_marmeleiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_marmeleiro)
	comprada = true

static func gorjeta_marmeleiro() -> int:
	return GORJETA_marmeleiro if comprada else 0
