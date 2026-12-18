class_name CanudoDeAcucarDaAdega
extends RefCounted

## Fatia 2270: canudo de acucar que doce o cafe da casa e cada visita rendia prata

const PRECO_CANUDOACUCAR := 5659
const GORJETA_CANUDOACUCAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANUDOACUCAR)
	comprada = true

static func gorjeta_canudoacucar() -> int:
	return GORJETA_CANUDOACUCAR if comprada else 0
