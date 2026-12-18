class_name CovaDaNesperaDoQuintal
extends RefCounted

## Fatia 3326: Cova da nespereira no quintal, fruta doce de casca pelada que as criancas colhem do chao.

const PRECO_COVANESPERA := 8827
const GORJETA_COVANESPERA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVANESPERA)
	comprada = true

static func gorjeta_covanespera() -> int:
	return GORJETA_COVANESPERA if comprada else 0
