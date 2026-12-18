class_name TamboreteDeBalcãoDaAdega
extends RefCounted

## Fatia 1570: o tamborete de balcão da adega esperava o freguês do copo cheio e o fregues que sentava no tamborete virava cliente de balcão e cada visita rendia prata

const PRECO_tamborete := 3559
const GORJETA_tamborete := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tamborete)
	comprada = true

static func gorjeta_tamborete() -> int:
	return GORJETA_tamborete if comprada else 0
