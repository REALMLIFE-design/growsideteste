class_name FloreiraDaEsquina
extends RefCounted

## Fatia 1269: a floreira de cimento no canto da esquina dava cor com os cravos da vizinha e a visita parava pra cheirar e começava o papo e cada visita rendia prata

const PRECO_FLOREIRA := 2656
const GORJETA_FLOREIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FLOREIRA)
	comprada = true

static func gorjeta_floreira() -> int:
	return GORJETA_FLOREIRA if comprada else 0
