class_name SinoDaPortaDoPonto
extends RefCounted

## Fatia 2247: sino da porta que avisava chegada de fregues e cada visita rendia prata

const PRECO_SINOPORTA := 5590
const GORJETA_SINOPORTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SINOPORTA)
	comprada = true

static func gorjeta_sinoporta() -> int:
	return GORJETA_SINOPORTA if comprada else 0
