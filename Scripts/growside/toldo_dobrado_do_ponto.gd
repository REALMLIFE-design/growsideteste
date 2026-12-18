class_name ToldoDobradoDoPonto
extends RefCounted

## Fatia 1697: o toldo dobrado do ponto guardava o fim de tarde fechado junto à porta e a visita que chegava com o toldo dobrado do ponto já sabia que a loja fechava e cada visita rendia prata

const PRECO_toldodobrado := 3940
const GORJETA_toldodobrado := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_toldodobrado)
	comprada = true

static func gorjeta_toldodobrado() -> int:
	return GORJETA_toldodobrado if comprada else 0
