class_name QueijoDoCaldoDoBar
extends RefCounted

## Fatia 3288: Uma tabua de queijo ralado na hora pra polvilhar por cima do caldo verde do bar, derretendo no vapor.

const PRECO_QUEIJOCALDO := 8713
const GORJETA_QUEIJOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUEIJOCALDO)
	comprada = true

static func gorjeta_gorjeta_queijocaldo() -> int:
	return GORJETA_QUEIJOCALDO if comprada else 0
