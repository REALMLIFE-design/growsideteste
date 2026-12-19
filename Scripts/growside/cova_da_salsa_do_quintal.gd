class_name CovaDaSalsaDoQuintal
extends RefCounted

## Fatia 2951: a cova da salsa do quintal rendia o maço da semana pra janta inteira e a visita que colheu a salsa da cova levou o cheiro do tempero na camisa e cada visita rendia prata

const PRECO_COVASALSA := 7702
const GORJETA_COVASALSA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVASALSA)
	comprada = true

static func gorjeta_covasalsa() -> int:
	return GORJETA_COVASALSA if comprada else 0
