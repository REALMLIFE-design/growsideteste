class_name CovaDaJacaNovaDoQuintal
extends RefCounted

## Fatia 3206: muda de jaca que o dono jura que da fruta no ano que vem

const PRECO_COVAJACANOVA := 8467
const GORJETA_COVAJACANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAJACANOVA)
	comprada = true

static func gorjeta_covajacanova() -> int:
	return GORJETA_COVAJACANOVA if comprada else 0
