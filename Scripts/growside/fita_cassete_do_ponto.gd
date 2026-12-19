class_name FitaCasseteDoPonto
extends RefCounted

## Fatia 2402: Fita cassete enrolada no ponto e cada visita rendia prata

const PRECO_fitacas := 6055
const GORJETA_fitacas := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fitacas)
	comprada = true

static func gorjeta_fitacas() -> int:
	return GORJETA_fitacas if comprada else 0
