class_name CovaDoUmbuDoQuintal
extends RefCounted

## Fatia 3386: Cova do umbuzeiro no quintal, fruta azedinha que o Nino chupa com sal no calor de novembro.

const PRECO_COVAUMBU := 9007
const GORJETA_COVAUMBU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAUMBU)
	comprada = true

static func gorjeta_covaumbu() -> int:
	return GORJETA_COVAUMBU if comprada else 0
