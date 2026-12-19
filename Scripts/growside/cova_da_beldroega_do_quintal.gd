class_name CovaDaBeldroegaDoQuintal
extends RefCounted

## Fatia 3186: beldroega que nasce sozinha e o dono colhe sem plantar

const PRECO_COVABELDROEGA := 8407
const GORJETA_COVABELDROEGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVABELDROEGA)
	comprada = true

static func gorjeta_covabeldroega() -> int:
	return GORJETA_COVABELDROEGA if comprada else 0
