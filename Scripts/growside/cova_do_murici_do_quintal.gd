class_name CovaDoMuriciDoQuintal
extends RefCounted

## Fatia 3381: Cova do murici no quintal, fruta amarela de cheiro forte que doce no fim da tarde de verao.

const PRECO_COVAMURICI := 8992
const GORJETA_COVAMURICI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAMURICI)
	comprada = true

static func gorjeta_covamurici() -> int:
	return GORJETA_COVAMURICI if comprada else 0
