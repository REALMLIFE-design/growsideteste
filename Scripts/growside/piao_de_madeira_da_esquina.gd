class_name PiaoDeMadeiraDaEsquina
extends RefCounted

## Fatia 1959: o piao de madeira da esquina rodava no chao de terra com o chiado da linha e a molecada que girava o piao de madeira da esquina apostava o recreio inteiro no tempo de roda e cada visita rendia prata

const PRECO_PIAOMADEIRA := 4726
const GORJETA_PIAOMADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIAOMADEIRA)
	comprada = true

static func gorjeta_piaomadeira() -> int:
	return GORJETA_PIAOMADEIRA if comprada else 0
