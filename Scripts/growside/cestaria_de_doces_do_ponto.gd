class_name CestariaDeDocesDoPonto
extends RefCounted

## Fatia 3546: Cestaria de doces, a cestaria de doces no ponto guardava o docinho da roda e chamava a crianca.

const PRECO_DOCES := 9209
const GORJETA_DOCES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DOCES)
	comprada = true

static func gorjeta_doces() -> int:
	return GORJETA_DOCES if comprada else 0
