class_name BalcãoDeFriosDoPonto
extends RefCounted

## Fatia 1632: o balcão de frios do ponto guardava o queijo e a presunto da vidraça gelada e a visita que pedia a fatia do balcão levava o lanche da merenda e cada visita rendia prata

const PRECO_frios := 3745
const GORJETA_frios := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_frios)
	comprada = true

static func gorjeta_frios() -> int:
	return GORJETA_frios if comprada else 0
