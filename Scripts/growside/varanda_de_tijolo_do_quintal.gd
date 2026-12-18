class_name VarandaDeTijoloDoQuintal
extends RefCounted

## Fatia 2391: Varanda de tijolo aparente no quintal e cada visita rendia prata

const PRECO_varandatij := 6022
const GORJETA_varandatij := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_varandatij)
	comprada = true

static func gorjeta_varandatij() -> int:
	return GORJETA_varandatij if comprada else 0
