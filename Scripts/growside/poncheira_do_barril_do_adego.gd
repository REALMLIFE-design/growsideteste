class_name PoncheiraDoBarrilDoAdego
extends RefCounted

## Fatia 3235: poncheira antiga que enche os copos pro brinde de fim de linha

const PRECO_PONCHEIRABARRIL := 8554
const GORJETA_PONCHEIRABARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PONCHEIRABARRIL)
	comprada = true

static func gorjeta_poncheirabarril() -> int:
	return GORJETA_PONCHEIRABARRIL if comprada else 0
