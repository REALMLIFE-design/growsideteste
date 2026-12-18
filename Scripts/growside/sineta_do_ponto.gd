class_name SinetaDoPonto
extends RefCounted

## Fatia 2187: a sineta do ponto chamava o fregues do balcao no toque de sempre e cada visita rendia prata

const PRECO_SINETA := 5410
const GORJETA_SINETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SINETA)
	comprada = true

static func gorjeta_sineta() -> int:
	return GORJETA_SINETA if comprada else 0
