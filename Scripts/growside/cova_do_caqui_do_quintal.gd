class_name CovaDoCaquiDoQuintal
extends RefCounted

## Fatia 3216: caqui do quintal que so fica doce depois da primeira geada

const PRECO_COVACAQUI := 8497
const GORJETA_COVACAQUI := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACAQUI)
	comprada = true

static func gorjeta_covacaqui() -> int:
	return GORJETA_COVACAQUI if comprada else 0
