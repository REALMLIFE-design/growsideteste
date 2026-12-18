class_name ColherDoArrozDoBar
extends RefCounted

## Fatia 3028: a colher do arroz do bar de cabo curto servia a cumbuca sem bagunçar o prato e a visita que serviu com a colher do arroz ganhou o monte cheio da casa e cada visita rendia prata

const PRECO_COLHERARROZ := 7933
const GORJETA_COLHERARROZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLHERARROZ)
	comprada = true

static func gorjeta_colherarroz() -> int:
	return GORJETA_COLHERARROZ if comprada else 0
