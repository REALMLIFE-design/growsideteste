class_name PortaTalherDoBar
extends RefCounted

## Fatia 2993: o porta talher do bar de lata de leite guardava o garfo e a faca da porcao e a visita que serviu pelo porta talher do bar montou o prato na hora do rush sem fila e cada visita rendia prata

const PRECO_PORTATALHER := 7828
const GORJETA_PORTATALHER := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTATALHER)
	comprada = true

static func gorjeta_portatalher() -> int:
	return GORJETA_PORTATALHER if comprada else 0
