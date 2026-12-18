class_name CovaDaCebolaDoQuintal
extends RefCounted

## Fatia 2826: a cova da cebola do quintal se abria com a enxadinha da linha reta e a visita que plantava a cebola na cova levava a dica da lua de plantio e cada visita rendia prata

const PRECO_COVACEBOLA := 7327
const GORJETA_COVACEBOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACEBOLA)
	comprada = true

static func gorjeta_covacebola() -> int:
	return GORJETA_COVACEBOLA if comprada else 0
