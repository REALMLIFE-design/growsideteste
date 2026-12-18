class_name FunilDaTalhaDoAdego
extends RefCounted

## Fatia 3070: o funil da talha do adego de lata furada enchia a talha sem perder uma gota do vinho e a visita que segurou o funil da talha encheu o barril até a marca da casa e cada visita rendia prata

const PRECO_FUNILATALHA := 8059
const GORJETA_FUNILATALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FUNILATALHA)
	comprada = true

static func gorjeta_funilatalha() -> int:
	return GORJETA_FUNILATALHA if comprada else 0
