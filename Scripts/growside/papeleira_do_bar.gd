class_name PapeleiraDoBar
extends RefCounted

## Fatia 2263: papeleira do bar que guardava os blocos de conta e cada visita rendia prata

const PRECO_PAPELEIRA := 5638
const GORJETA_PAPELEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PAPELEIRA)
	comprada = true

static func gorjeta_papeleira() -> int:
	return GORJETA_PAPELEIRA if comprada else 0
