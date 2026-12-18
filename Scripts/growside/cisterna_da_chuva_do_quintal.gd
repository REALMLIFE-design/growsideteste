class_name CisternaDaChuvaDoQuintal
extends RefCounted

## Fatia 2096: a cisterna da chuva do quintal juntou a água do temporal com a calha gemendo de sempre e a visita que encheu o balde na cisterna da chuva do quintal e cada visita rendia prata

const PRECO_CISTERNACHUVA := 5137
const GORJETA_CISTERNACHUVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CISTERNACHUVA)
	comprada = true

static func gorjeta_cisternachuva() -> int:
	return GORJETA_CISTERNACHUVA if comprada else 0
