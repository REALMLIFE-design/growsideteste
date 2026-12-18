class_name PocoDePedraDoQuintal
extends RefCounted

## Fatia 1336: o poço de pedra no meio do quintal guardava a água limpa da nascente e a visita que puxava o balde com a corda levava o café da manhã com a água da casa e cada visita rendia prata

const PRECO_POCO := 2857
const GORJETA_POCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POCO)
	comprada = true

static func gorjeta_poco() -> int:
	return GORJETA_POCO if comprada else 0
