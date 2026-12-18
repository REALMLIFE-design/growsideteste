class_name BalançaDeFeiraDoPonto
extends RefCounted

## Fatia 1597: a balança de feira do ponto pesava o quilo do quiabo da manhã e a visita que via o ponteiro parado confiava na pesagem da casa e cada visita rendia prata

const PRECO_balanca := 3640
const GORJETA_balanca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balanca)
	comprada = true

static func gorjeta_balanca() -> int:
	return GORJETA_balanca if comprada else 0
