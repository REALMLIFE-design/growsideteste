class_name OfertaDoDiaDoPonto
extends RefCounted

## Fatia 2232: cartaz de oferta do dia que enchia a porta de gente e cada visita rendia prata

const PRECO_OFERTADIA := 5545
const GORJETA_OFERTADIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_OFERTADIA)
	comprada = true

static func gorjeta_ofertadia() -> int:
	return GORJETA_OFERTADIA if comprada else 0
