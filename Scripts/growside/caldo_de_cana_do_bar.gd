class_name CaldoDeCanaDoBar
extends RefCounted

## Fatia 1883: o caldo de cana do bar escorria da moenda na esquina do balcão e o fregues que tomava o caldo de cana do bar pedia gelo e limão pra gelar a tarde e cada visita rendia prata

const PRECO_caldocana := 4498
const GORJETA_caldocana := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caldocana)
	comprada = true

static func gorjeta_caldocana() -> int:
	return GORJETA_caldocana if comprada else 0
