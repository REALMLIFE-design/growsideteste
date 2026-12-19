class_name MoedorDaAdega
extends RefCounted

## Fatia 1675: o moedor da adega ralava a canela da receita da casa na hora e o fregues que sentia o moedor da adega moer já sabia que a dose vinha caprichada e cada visita rendia prata

const PRECO_moedor := 3874
const GORJETA_moedor := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_moedor)
	comprada = true

static func gorjeta_moedor() -> int:
	return GORJETA_moedor if comprada else 0
