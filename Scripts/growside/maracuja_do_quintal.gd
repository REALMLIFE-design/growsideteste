class_name MaracujaDoQuintal
extends RefCounted

## Fatia 1811: o maracujá do quintal trepava na grade do fundo cheio de flor e a visita que colhia o maracujá do quintal levava o suco azedo da tarde e cada visita rendia prata

const PRECO_maracuja := 4282
const GORJETA_maracuja := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_maracuja)
	comprada = true

static func gorjeta_maracuja() -> int:
	return GORJETA_maracuja if comprada else 0
