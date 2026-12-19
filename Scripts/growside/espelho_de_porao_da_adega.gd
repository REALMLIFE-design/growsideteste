class_name EspelhoDePoraoDaAdega
extends RefCounted

## Fatia 2245: espelho emporado do porao que enganava o tempo e cada visita rendia prata

const PRECO_ESPPORAO := 5584
const GORJETA_ESPPORAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESPPORAO)
	comprada = true

static func gorjeta_espporao() -> int:
	return GORJETA_ESPPORAO if comprada else 0
