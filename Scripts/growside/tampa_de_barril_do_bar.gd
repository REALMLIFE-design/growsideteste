class_name TampaDeBarrilDoBar
extends RefCounted

## Fatia 1388: a tampa de barril pendurada na parede do bar servia de bandeja da rodada e a visita que carregava a tampa cheia não derrubava uma gota e cada visita rendia prata

const PRECO_TAMPABARRIL := 3013
const GORJETA_TAMPABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPABARRIL)
	comprada = true

static func gorjeta_tampabarril() -> int:
	return GORJETA_TAMPABARRIL if comprada else 0
