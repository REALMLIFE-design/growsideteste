class_name CovaDaHortelaDoQuintal
extends RefCounted

## Fatia 2961: a cova da hortela do quintal tomava o canto do pio cheia de mato bom e a visita que colheu a hortela da cova levou o chá da barriga da tarde e cada visita rendia prata

const PRECO_COVAHORTELA := 7732
const GORJETA_COVAHORTELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAHORTELA)
	comprada = true

static func gorjeta_covahortela() -> int:
	return GORJETA_COVAHORTELA if comprada else 0
