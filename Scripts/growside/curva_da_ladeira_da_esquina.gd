class_name CurvaDaLadeiraDaEsquina
extends RefCounted

## Fatia 2009: a curva da ladeira da esquina ensinou o pedal da descida para os que desafiam o freio e a molecada que gritou na curva da ladeira da esquina viu o ciclista passar voando e cada visita rendia prata

const PRECO_CURVALADEIRA := 4876
const GORJETA_CURVALADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CURVALADEIRA)
	comprada = true

static func gorjeta_curvaladeira() -> int:
	return GORJETA_CURVALADEIRA if comprada else 0
