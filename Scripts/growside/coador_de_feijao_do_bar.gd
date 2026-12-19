class_name CoadorDeFeijaoDoBar
extends RefCounted

## Fatia 4017: Coador de Feijao do Bar, O coador de feijao do bar preparava a bebida da visita..

const PRECO_FEIJAO_COADOR := 9680
const GORJETA_FEIJAO_COADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FEIJAO_COADOR)
	comprada = true

static func gorjeta_feijao_coador() -> int:
	return GORJETA_FEIJAO_COADOR if comprada else 0
