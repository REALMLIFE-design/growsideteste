class_name PaleteDoQuintal
extends RefCounted

## Fatia 1676: o palete do quintal virava banco da horta no fim de tarde e a visita que sentava no palete do quintal levava a semente da troca e cada visita rendia prata

const PRECO_palete := 3877
const GORJETA_palete := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_palete)
	comprada = true

static func gorjeta_palete() -> int:
	return GORJETA_palete if comprada else 0
