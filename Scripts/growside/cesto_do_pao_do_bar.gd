class_name CestoDoPaoDoBar
extends RefCounted

## Fatia 2983: o cesto do pao do bar de vime velho chegava na mesa com o pão de sal quente do balcão e a visita que puxou o cesto do pao ofereceu o primeiro pão pro colega e cada visita rendia prata

const PRECO_CESTOPAO := 7798
const GORJETA_CESTOPAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTOPAO)
	comprada = true

static func gorjeta_cestopao() -> int:
	return GORJETA_CESTOPAO if comprada else 0
