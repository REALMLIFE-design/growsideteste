class_name AlambiqueDeMesaDaAdega
extends RefCounted

## Fatia 1925: o alambique de mesa da adega destilava a amostra da cana nova em dose pequena e o fregues que provava do alambique de mesa da adega aprovava o lote com um aceno e cada visita rendia prata

const PRECO_alambiquemesa := 4624
const GORJETA_alambiquemesa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_alambiquemesa)
	comprada = true

static func gorjeta_alambiquemesa() -> int:
	return GORJETA_alambiquemesa if comprada else 0
