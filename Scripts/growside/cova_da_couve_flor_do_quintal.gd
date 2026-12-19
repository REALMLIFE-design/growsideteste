class_name CovaDaCouveFlorDoQuintal
extends RefCounted

## Fatia 2896: a cova da couve flor do quintal embrulha a flor no folha pra branquear no sol da tarde e a visita que colhia a couve flor da cova levava o gratinado do almoço e cada visita rendia prata

const PRECO_COVACOUVEFLOR := 7537
const GORJETA_COVACOUVEFLOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACOUVEFLOR)
	comprada = true

static func gorjeta_covacouveflor() -> int:
	return GORJETA_COVACOUVEFLOR if comprada else 0
