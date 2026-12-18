class_name GiroDaEsquina
extends RefCounted

## Fatia 1699: o giro da esquina era a volta que o guarda dava no quarteirão e a visita que via o giro da esquina chegando endireitava o papo e cada visita rendia prata

const PRECO_giro := 3946
const GORJETA_giro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_giro)
	comprada = true

static func gorjeta_giro() -> int:
	return GORJETA_giro if comprada else 0
