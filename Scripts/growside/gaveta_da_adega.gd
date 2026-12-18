class_name GavetaDaAdega
extends RefCounted

## Fatia 2250: gaveta da adega que guardava o trocado e cada visita rendia prata

const PRECO_GAVETA := 5599
const GORJETA_GAVETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAVETA)
	comprada = true

static func gorjeta_gaveta() -> int:
	return GORJETA_GAVETA if comprada else 0
