class_name PiaoDaEsquina
extends RefCounted

## Fatia 1789: o pião da esquina rodava na calçada com corda de berrante e a molecada que soltava o pião da esquina juntava roda na porta da casa e cada visita rendia prata

const PRECO_piao := 4216
const GORJETA_piao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_piao)
	comprada = true

static func gorjeta_piao() -> int:
	return GORJETA_piao if comprada else 0
