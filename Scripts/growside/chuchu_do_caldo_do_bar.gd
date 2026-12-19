class_name ChuchuDoCaldoDoBar
extends RefCounted

## Fatia 3373: Chuchu em cubo no caldo do bar, humilde que absorve o sabor de tudo que cozinha junto.

const PRECO_CHUCHUCALDO := 8968
const GORJETA_CHUCHUCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHUCHUCALDO)
	comprada = true

static func gorjeta_chuchucaldo() -> int:
	return GORJETA_CHUCHUCALDO if comprada else 0
