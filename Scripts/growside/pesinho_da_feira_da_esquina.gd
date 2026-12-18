class_name PesinhoDaFeiraDaEsquina
extends RefCounted

## Fatia 2844: o pesinho da feira da esquina guardava a fruta comprada da semana no caixote do feirante e a visita que deixava o pesinho da feira voltava com a fruta separada e cada visita rendia prata

const PRECO_PESINHOFEIRA := 7381
const GORJETA_PESINHOFEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PESINHOFEIRA)
	comprada = true

static func gorjeta_pesinhofeira() -> int:
	return GORJETA_PESINHOFEIRA if comprada else 0
