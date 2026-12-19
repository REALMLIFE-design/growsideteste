class_name CestariaDeDocesDoBar
extends RefCounted

## Fatia 3526: Cestaria de doces, a cestaria de doces no bar guardava o docinho da roda e chamava a crianca para o lanche.

const PRECO_DOCES := 9189
const GORJETA_DOCES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DOCES)
	comprada = true

static func gorjeta_doces() -> int:
	return GORJETA_DOCES if comprada else 0
