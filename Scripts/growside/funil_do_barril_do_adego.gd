class_name FunilDoBarrilDoAdego
extends RefCounted

## Fatia 3145: o funil do barril do adego de lata amassada despejou o resto das garrafas no barril da casa sem perder nada e a visita que segurou o funil do barril somou a bebida da semana inteira e cada visita rendia prata

const PRECO_FUNILBARRIL := 8284
const GORJETA_FUNILBARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FUNILBARRIL)
	comprada = true

static func gorjeta_funilbarril() -> int:
	return GORJETA_FUNILBARRIL if comprada else 0
