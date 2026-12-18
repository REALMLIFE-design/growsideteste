class_name EnxadinhaDeMaoDoQuintal
extends RefCounted

## Fatia 2766: a enxadinha de mao do quintal capinava o canteiro de entrelinhas e a visita que capinava a enxadinha emprestada levava a muda da alface nova e cada visita rendia prata

const PRECO_ENXADINHA := 7147
const GORJETA_ENXADINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ENXADINHA)
	comprada = true

static func gorjeta_enxadinha() -> int:
	return GORJETA_ENXADINHA if comprada else 0
