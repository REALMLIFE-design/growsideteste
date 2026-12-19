class_name CovaDaPitayaDoQuintal
extends RefCounted

## Fatia 3316: Cova da pitaya no quintal, flor que abre de noite e fruta rosa que pintarraja a colher de vermelho.

const PRECO_COVAPITAYA := 8797
const GORJETA_COVAPITAYA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAPITAYA)
	comprada = true

static func gorjeta_covapitaya() -> int:
	return GORJETA_COVAPITAYA if comprada else 0
