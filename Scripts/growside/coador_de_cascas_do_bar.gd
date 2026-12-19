class_name CoadorDeCascasDoBar
extends RefCounted

## Fatia 3967: Coador de Cascas do Bar, O coador de cascas do bar preparava a bebida da visita..

const PRECO_COADOR_CASCAS := 9630
const GORJETA_COADOR_CASCAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_CASCAS)
	comprada = true

static func gorjeta_coador_cascas() -> int:
	return GORJETA_COADOR_CASCAS if comprada else 0
