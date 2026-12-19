class_name CaixoteDaAdega
extends RefCounted

## Fatia 2230: caixote da adega que servia de banco e de mesa e cada visita rendia prata

const PRECO_CAIXOTE := 5539
const GORJETA_CAIXOTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTE)
	comprada = true

static func gorjeta_caixote() -> int:
	return GORJETA_CAIXOTE if comprada else 0
