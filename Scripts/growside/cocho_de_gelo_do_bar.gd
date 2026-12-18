class_name CochoDeGeloDoBar
extends RefCounted

## Fatia 2253: cocho de gelo que gelava a rodada inteira e cada visita rendia prata

const PRECO_COCHOGELO := 5608
const GORJETA_COCHOGELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COCHOGELO)
	comprada = true

static func gorjeta_cochogelo() -> int:
	return GORJETA_COCHOGELO if comprada else 0
