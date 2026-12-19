class_name PeneiraDoAcucarDoQuintal
extends RefCounted

## Fatia 3447: Peneira de acucar, a peneira de acucar no quintal polvilhava o bolo da tarde e docia a conversa.

const PRECO_ACUCAR := 9110
const GORJETA_ACUCAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ACUCAR)
	comprada = true

static func gorjeta_acucar() -> int:
	return GORJETA_ACUCAR if comprada else 0
