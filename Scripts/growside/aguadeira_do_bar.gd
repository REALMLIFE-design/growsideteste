class_name AguadeiraDoBar
extends RefCounted

## Fatia 2258: aguadeira do bar que servia o companheiro e cada visita rendia prata

const PRECO_AGUADEIRA := 5623
const GORJETA_AGUADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AGUADEIRA)
	comprada = true

static func gorjeta_aguadeira() -> int:
	return GORJETA_AGUADEIRA if comprada else 0
