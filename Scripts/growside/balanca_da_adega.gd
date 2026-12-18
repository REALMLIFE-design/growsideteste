class_name BalancaDaAdega
extends RefCounted

## Fatia 1251: a balanca da adega pesava a compra na frente do fregues e a visita via que nada era caixinha de surpresa e voltava sempre e cada visita rendia prata

const PRECO_BALANCA := 2614
const GORJETA_BALANCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALANCA)
	comprada = true

static func gorjeta_balanca() -> int:
	return GORJETA_BALANCA if comprada else 0
