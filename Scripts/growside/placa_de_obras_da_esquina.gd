class_name PlacaDeObrasDaEsquina
extends RefCounted

## Fatia 2294: placa de obras que avisava do buraco e cada visita rendia prata

const PRECO_PLACAOBRAS := 5731
const GORJETA_PLACAOBRAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PLACAOBRAS)
	comprada = true

static func gorjeta_placaobras() -> int:
	return GORJETA_PLACAOBRAS if comprada else 0
