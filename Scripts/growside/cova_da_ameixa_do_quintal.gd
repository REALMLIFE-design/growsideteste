class_name CovaDaAmeixaDoQuintal
extends RefCounted

## Fatia 3221: ameixa do quintal que o dono seca no telhado pra vender no inverno

const PRECO_COVAAMEIXA := 8512
const GORJETA_COVAAMEIXA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAAMEIXA)
	comprada = true

static func gorjeta_covaameixa() -> int:
	return GORJETA_COVAAMEIXA if comprada else 0
