class_name LapeleiraDoVip
extends RefCounted

const PRECO_LAPELEIRA := 1639
const GORJETA_LAPELEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAPELEIRA)
	comprada = true

static func gorjeta_lapeleira() -> int:
	return GORJETA_LAPELEIRA if comprada else 0
