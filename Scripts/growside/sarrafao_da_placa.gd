class_name SarrafaoDaPlaca
extends RefCounted

const PRECO_SARRAFAO := 2269
const GORJETA_SARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SARRAFAO)
	comprada = true

static func gorjeta_sarrafao() -> int:
	return GORJETA_SARRAFAO if comprada else 0
