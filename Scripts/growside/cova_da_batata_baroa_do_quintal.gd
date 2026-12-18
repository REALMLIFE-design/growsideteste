class_name CovaDaBatataBaroaDoQuintal
extends RefCounted

## Fatia 2981: a cova da batata baroa do quintal soltava a folha perfumada no canto da horta e a visita que colheu a batata baroa da cova levou o caldo do domingo e cada visita rendia prata

const PRECO_COVABATATABAROA := 7792
const GORJETA_COVABATATABAROA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVABATATABAROA)
	comprada = true

static func gorjeta_covabatatabaroa() -> int:
	return GORJETA_COVABATATABAROA if comprada else 0
