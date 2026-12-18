class_name LajotaDaEsquina
extends RefCounted

## Fatia 2594: pedra portuguesa solta que a vizinhanca conserta junto

const PRECO_LAJOTA := 6631
const GORJETA_LAJOTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAJOTA)
	comprada = true

static func gorjeta_lajota() -> int:
	return GORJETA_LAJOTA if comprada else 0
