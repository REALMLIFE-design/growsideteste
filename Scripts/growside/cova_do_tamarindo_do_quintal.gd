class_name CovaDoTamarindoDoQuintal
extends RefCounted

## Fatia 3201: vagem de tamarindo que adoça o agua do quintal no verao

const PRECO_COVATAMARINDO := 8452
const GORJETA_COVATAMARINDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVATAMARINDO)
	comprada = true

static func gorjeta_covatamarindo() -> int:
	return GORJETA_COVATAMARINDO if comprada else 0
