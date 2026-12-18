class_name CovaDaBatataDoceDoQuintal
extends RefCounted

## Fatia 2941: a cova da batata doce do quintal espalhava o rama no canto da horta e a visita que desenterrrou a batata doce da cova levou o assado do sabado e cada visita rendia prata

const PRECO_COVABATATADOCE := 7672
const GORJETA_COVABATATADOCE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVABATATADOCE)
	comprada = true

static func gorjeta_covabatatadoce() -> int:
	return GORJETA_COVABATATADOCE if comprada else 0
