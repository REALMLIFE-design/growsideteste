class_name CovaDaChicoriaDoQuintal
extends RefCounted

## Fatia 2956: a cova da chicoria do quintal amargava certo na salada da panela e a visita que colheu a chicoria da cova levou o tempero do refogado da vovo e cada visita rendia prata

const PRECO_COVACHICORIA := 7717
const GORJETA_COVACHICORIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACHICORIA)
	comprada = true

static func gorjeta_covachicoria() -> int:
	return GORJETA_COVACHICORIA if comprada else 0
