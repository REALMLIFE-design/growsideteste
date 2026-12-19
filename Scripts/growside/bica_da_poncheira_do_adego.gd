class_name BicaDaPoncheiraDoAdego
extends RefCounted

## Fatia 3290: A bica de bronze da poncheira do adego, polida pelo uso, que enche o copo com respeito.

const PRECO_BICAPONCHEIRA := 8719
const GORJETA_BICAPONCHEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BICAPONCHEIRA)
	comprada = true

static func gorjeta_gorjeta_bicaponcheira() -> int:
	return GORJETA_BICAPONCHEIRA if comprada else 0
