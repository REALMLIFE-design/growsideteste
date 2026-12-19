class_name OvosDeGalinhaDoQuintal
extends RefCounted

## Fatia 3458: Ovos da galinha, os ovos da galinha no quintal enchiam o cesto e acordavam o cafe da manha.

const PRECO_OVOS := 9121
const GORJETA_OVOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_OVOS)
	comprada = true

static func gorjeta_ovos() -> int:
	return GORJETA_OVOS if comprada else 0
