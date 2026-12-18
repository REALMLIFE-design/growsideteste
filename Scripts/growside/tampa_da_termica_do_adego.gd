class_name TampaDaTermicaDoAdego
extends RefCounted

## Fatia 2875: a tampa da termica do adego de rosca verde guardava o calor do cafe ate a ultima dose da tarde e a visita que girava a tampa da termica recebia o cafe quente na hora e cada visita rendia prata

const PRECO_TAMPATERMICA := 7474
const GORJETA_TAMPATERMICA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPATERMICA)
	comprada = true

static func gorjeta_tampatermica() -> int:
	return GORJETA_TAMPATERMICA if comprada else 0
