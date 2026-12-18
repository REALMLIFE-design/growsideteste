class_name CovaDoMaxixeDoQuintal
extends RefCounted

## Fatia 3191: maxixe espinhoso que se vende enfiado no palito de madeira

const PRECO_COVAMAXIXE := 8422
const GORJETA_COVAMAXIXE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAMAXIXE)
	comprada = true

static func gorjeta_covamaxixe() -> int:
	return GORJETA_COVAMAXIXE if comprada else 0
