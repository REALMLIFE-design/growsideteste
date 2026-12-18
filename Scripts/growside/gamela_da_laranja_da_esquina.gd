class_name GamelaDaLaranjaDaEsquina
extends RefCounted

## Fatia 3019: a gamela da laranja da esquina de madeira funda recebia a colheita da serra de segunda e a visita que mexeu na gamela da laranja achou a doce do fundo do dia e cada visita rendia prata

const PRECO_GAMELALARANJA := 7906
const GORJETA_GAMELALARANJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAMELALARANJA)
	comprada = true

static func gorjeta_gamelalaranja() -> int:
	return GORJETA_GAMELALARANJA if comprada else 0
