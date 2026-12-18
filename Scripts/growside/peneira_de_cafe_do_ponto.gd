class_name PeneiraDeCafeDoPonto
extends RefCounted

## Fatia 1367: a peneira de pano na borda da caneca do ponto peneirava o pó do café da casa e a visita que tomava o café peneirado nunca mais aceitou café de máquina e cada visita rendia prata

const PRECO_PENEIRA := 2950
const GORJETA_PENEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRA)
	comprada = true

static func gorjeta_peneira() -> int:
	return GORJETA_PENEIRA if comprada else 0
