class_name GoiabadaDaAdega
extends RefCounted

## Fatia 1805: a goiabada da adega vinha com o queijo na tábua do balcão e o fregues que provava a goiabada da adega lembrava da casa da avó e cada visita rendia prata

const PRECO_goiabada := 4264
const GORJETA_goiabada := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_goiabada)
	comprada = true

static func gorjeta_goiabada() -> int:
	return GORJETA_goiabada if comprada else 0
