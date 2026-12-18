class_name CovaDaPitangaDoQuintal
extends RefCounted

## Fatia 3226: pitanga do quintal que a criançada colhe antes de amanhecer

const PRECO_COVAPITANGA := 8527
const GORJETA_COVAPITANGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAPITANGA)
	comprada = true

static func gorjeta_covapitanga() -> int:
	return GORJETA_COVAPITANGA if comprada else 0
