class_name BalancaDeFiarDaAdega
extends RefCounted

## Fatia 2495: A balanca de fiar da adega, de ponteiro trêmulo, que pesa de tudo um pouco e erra sempre pra menos no dia de pagamento.

const PRECO_balfiar := 6334
const GORJETA_balfiar := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balfiar)
	comprada = true

static func gorjeta_balfiar() -> int:
	return GORJETA_balfiar if comprada else 0
