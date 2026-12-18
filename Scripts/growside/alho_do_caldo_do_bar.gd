class_name AlhoDoCaldoDoBar
extends RefCounted

## Fatia 3238: alho descascado na cadeira que da o ponto do caldo do tio

const PRECO_ALHOCALDO := 8563
const GORJETA_ALHOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ALHOCALDO)
	comprada = true

static func gorjeta_alhocaldo() -> int:
	return GORJETA_ALHOCALDO if comprada else 0
