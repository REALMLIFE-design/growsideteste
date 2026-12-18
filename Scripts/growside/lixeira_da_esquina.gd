class_name LixeiraDaEsquina
extends RefCounted

## Fatia 1274: a lixeira pintada de verde no canto da esquina mantinha a calçada limpa da vila e a visita que jogava o papel no lugar certo elogiava a quadra e cada visita rendia prata

const PRECO_LIXEIRA := 2671
const GORJETA_LIXEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIXEIRA)
	comprada = true

static func gorjeta_lixeira() -> int:
	return GORJETA_LIXEIRA if comprada else 0
