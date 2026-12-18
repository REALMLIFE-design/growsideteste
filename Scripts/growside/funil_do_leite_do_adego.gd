class_name FunilDoLeiteDoAdego
extends RefCounted

## Fatia 2935: o funil do leite do adego de lata recortada pescava o leite da jarra pro café e a visita que segurou o funil do leite ajudou o dono na hora do rush e cada visita rendia prata

const PRECO_FUNILLEITE := 7654
const GORJETA_FUNILLEITE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FUNILLEITE)
	comprada = true

static func gorjeta_funilleite() -> int:
	return GORJETA_FUNILLEITE if comprada else 0
