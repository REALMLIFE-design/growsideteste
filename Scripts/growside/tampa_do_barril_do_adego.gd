class_name TampaDoBarrilDoAdego
extends RefCounted

## Fatia 2770: a tampa do barril do adego era a tampa de madeira com a argola de ferro e a visita que espiava dentro do barril levava o cheiro do vinho da casa e cada visita rendia prata

const PRECO_TAMPABARRIL := 7159
const GORJETA_TAMPABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPABARRIL)
	comprada = true

static func gorjeta_tampabarril() -> int:
	return GORJETA_TAMPABARRIL if comprada else 0
