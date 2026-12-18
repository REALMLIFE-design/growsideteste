class_name VinagreDoCaldoDoBar
extends RefCounted

## Fatia 3268: pingos de vinagre que acordam o caldo do tio no fim do dia

const PRECO_VINAGRECALDO := 8653
const GORJETA_VINAGRECALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VINAGRECALDO)
	comprada = true

static func gorjeta_vinagrecaldo() -> int:
	return GORJETA_VINAGRECALDO if comprada else 0
