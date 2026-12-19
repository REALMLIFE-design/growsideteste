class_name ComedouroDoQuintal
extends RefCounted

## Fatia 1281: o comedouro de barro no quintal alimentava o cachorro da vila e a visita chegava e era recebida com rabo abanando e sorriso e cada visita rendia prata

const PRECO_COMEDOURO := 2692
const GORJETA_COMEDOURO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COMEDOURO)
	comprada = true

static func gorjeta_comedouro() -> int:
	return GORJETA_COMEDOURO if comprada else 0
