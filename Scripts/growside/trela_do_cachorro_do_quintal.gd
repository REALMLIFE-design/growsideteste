class_name TrelaDoCachorroDoQuintal
extends RefCounted

## Fatia 1931: a trela do cachorro do quintal roncava no poleiro da corrente da tarde e a molecada que passava pela trela do cachorro do quintal ganhava o abano do rabo já conhecido e cada visita rendia prata

const PRECO_trelacachorro := 4642
const GORJETA_trelacachorro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_trelacachorro)
	comprada = true

static func gorjeta_trelacachorro() -> int:
	return GORJETA_trelacachorro if comprada else 0
