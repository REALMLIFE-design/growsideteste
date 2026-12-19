class_name ParreiraDoQuintal
extends RefCounted

## Fatia 1826: a parreira do quintal cobria o alambrado de uvas verdes e a visita que colhia da parreira do quintal levava o cacho pra sobremesa e cada visita rendia prata

const PRECO_parreira := 4327
const GORJETA_parreira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_parreira)
	comprada = true

static func gorjeta_parreira() -> int:
	return GORJETA_parreira if comprada else 0
