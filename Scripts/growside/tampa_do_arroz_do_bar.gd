class_name TampaDoArrozDoBar
extends RefCounted

## Fatia 3108: a tampa do arroz do bar de prato virado cobria a tigela branca na pausa do balcao e a visita que ergueu a tampa do arroz achou a porção inteira guardada e cada visita rendia prata

const PRECO_TAMPAARROZ := 8173
const GORJETA_TAMPAARROZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPAARROZ)
	comprada = true

static func gorjeta_tampaarroz() -> int:
	return GORJETA_TAMPAARROZ if comprada else 0
