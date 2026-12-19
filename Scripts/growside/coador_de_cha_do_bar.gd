class_name CoadorDeChaDoBar
extends RefCounted

## Fatia 3917: Coador de Cha do Bar, O coador de cha do bar preparava a bebida da visita..

const PRECO_CHA_COADOR := 9580
const GORJETA_CHA_COADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHA_COADOR)
	comprada = true

static func gorjeta_cha_coador() -> int:
	return GORJETA_CHA_COADOR if comprada else 0
