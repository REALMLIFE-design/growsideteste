class_name PastelDoBar
extends RefCounted

## Fatia 1778: o pastel do bar fritava crocante na hora no fundo do balcão e o fregues que mordia o pastel do bar pedia logo o par e cada visita rendia prata

const PRECO_pastel := 4183
const GORJETA_pastel := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pastel)
	comprada = true

static func gorjeta_pastel() -> int:
	return GORJETA_pastel if comprada else 0
