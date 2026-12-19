class_name CoadorDeAveiaDoBar
extends RefCounted

## Fatia 4047: Coador de Aveia do Bar, O coador de aveia do bar preparava a bebida da visita..

const PRECO_AVEIA_COADOR := 9710
const GORJETA_AVEIA_COADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AVEIA_COADOR)
	comprada = true

static func gorjeta_aveia_coador() -> int:
	return GORJETA_AVEIA_COADOR if comprada else 0
