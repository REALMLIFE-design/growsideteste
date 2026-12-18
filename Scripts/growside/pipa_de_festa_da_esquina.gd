class_name PipaDeFestaDaEsquina
extends RefCounted

## Fatia 1954: a pipa de festa da esquina empinava o papel da quermesse no céu do largo e a molecada que soltava a pipa de festa da esquina disputava o céu inteiro com a linha encerada e cada visita rendia prata

const PRECO_pipafesta := 4711
const GORJETA_pipafesta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pipafesta)
	comprada = true

static func gorjeta_pipafesta() -> int:
	return GORJETA_pipafesta if comprada else 0
