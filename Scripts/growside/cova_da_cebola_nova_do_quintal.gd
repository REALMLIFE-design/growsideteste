class_name CovaDaCebolaNovaDoQuintal
extends RefCounted

## Fatia 3056: a cova da cebola nova do quintal ergueu o bulbo dourado na terra seca do canteiro e a visita que torceu a cebola nova da cova levou o tempero da semana inteira e cada visita rendia prata

const PRECO_COVACEBOLANOVA := 8017
const GORJETA_COVACEBOLANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACEBOLANOVA)
	comprada = true

static func gorjeta_covacebolanova() -> int:
	return GORJETA_COVACEBOLANOVA if comprada else 0
