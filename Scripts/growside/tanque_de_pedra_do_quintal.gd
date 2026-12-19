class_name TanqueDePedraDoQuintal
extends RefCounted

## Fatia 2081: o tanque de pedra do quintal guardou a água da lavadeira com a borda musgosa de sempre e a visita que lavou no tanque de pedra do quintal e cada visita rendia prata

const PRECO_TANQUEPEDRA := 5092
const GORJETA_TANQUEPEDRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TANQUEPEDRA)
	comprada = true

static func gorjeta_tanquepedra() -> int:
	return GORJETA_TANQUEPEDRA if comprada else 0
