class_name CestoDeVimeDaAdega
extends RefCounted

## Fatia 1280: o cesto de vime no balcão da adega entregava a compra com cheiro de palha boa e a visita levava o cesto pra casa e voltava pra devolver e cada visita rendia prata

const PRECO_CESTO := 2689
const GORJETA_CESTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTO)
	comprada = true

static func gorjeta_cesto() -> int:
	return GORJETA_CESTO if comprada else 0
