class_name CoadorDeTrigoDoBar
extends RefCounted

## Fatia 4027: Coador de Trigo do Bar, O coador de trigo do bar preparava a bebida da visita..

const PRECO_TRIGO_COADOR := 9690
const GORJETA_TRIGO_COADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRIGO_COADOR)
	comprada = true

static func gorjeta_trigo_coador() -> int:
	return GORJETA_TRIGO_COADOR if comprada else 0
