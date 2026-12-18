class_name BandejaDeAmendoimDoBar
extends RefCounted

## Fatia 1628: a bandeja de amendoim do bar abria a roda da mesa do meio-dia e a visita que descascava o amendoim da bandeja demorava a tarde inteira e cada visita rendia prata

const PRECO_amendoim := 3733
const GORJETA_amendoim := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_amendoim)
	comprada = true

static func gorjeta_amendoim() -> int:
	return GORJETA_amendoim if comprada else 0
