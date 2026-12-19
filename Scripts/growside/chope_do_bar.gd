class_name ChopeDoBar
extends RefCounted

## Fatia 1698: o chope do bar descia gelado da torneira da parede e o fregues que pedia o chope do bar levantava a rodada da noite e cada visita rendia prata

const PRECO_chope := 3943
const GORJETA_chope := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chope)
	comprada = true

static func gorjeta_chope() -> int:
	return GORJETA_chope if comprada else 0
