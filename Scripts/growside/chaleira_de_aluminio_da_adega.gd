class_name ChaleiraDeAlumínioDaAdega
extends RefCounted

## Fatia 1585: a chaleira de alumínio da adega apitava o chá da tarde do balcão e o fregues que ouvia o apito da chaleira pedia a dose com o chá e cada visita rendia prata

const PRECO_chaleira := 3604
const GORJETA_chaleira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chaleira)
	comprada = true

static func gorjeta_chaleira() -> int:
	return GORJETA_chaleira if comprada else 0
