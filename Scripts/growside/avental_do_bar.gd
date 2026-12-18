class_name AventalDoBar
extends RefCounted

## Fatia 1598: o avental do bar carregava a mancha da dose derramada do balcão e o fregues que via o avental sujo sabia que a noite foi boa e cada visita rendia prata

const PRECO_avental := 3643
const GORJETA_avental := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_avental)
	comprada = true

static func gorjeta_avental() -> int:
	return GORJETA_avental if comprada else 0
