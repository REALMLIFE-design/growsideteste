class_name TarecoDaAdega
extends RefCounted

## Fatia 1525: o tareco de barro no fogão da adega esquentava o café da tarde e o fregues que cheirava o café do tareco sentava pra esperar e cada visita rendia prata

const PRECO_tareco := 3424
const GORJETA_tareco := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tareco)
	comprada = true

static func gorjeta_tareco() -> int:
	return GORJETA_tareco if comprada else 0
