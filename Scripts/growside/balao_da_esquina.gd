class_name BalaoDaEsquina
extends RefCounted

## Fatia 1794: o balão da esquina subia colorido no fim da tarde e a criança que soltava o balão da esquina arrancava olé do quarteirão e cada visita rendia prata

const PRECO_balao := 4231
const GORJETA_balao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balao)
	comprada = true

static func gorjeta_balao() -> int:
	return GORJETA_balao if comprada else 0
