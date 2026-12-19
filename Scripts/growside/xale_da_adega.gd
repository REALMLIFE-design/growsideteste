class_name XaleDaAdega
extends RefCounted

## Fatia 2275: xale da adega que cobria do frio do porao e cada visita rendia prata

const PRECO_XALE := 5674
const GORJETA_XALE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_XALE)
	comprada = true

static func gorjeta_xale() -> int:
	return GORJETA_XALE if comprada else 0
