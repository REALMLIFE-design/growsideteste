class_name CoadorDeNozDoBar
extends RefCounted

## Fatia 3957: Coador de Noz do Bar, O coador de noz do bar preparava a bebida da visita..

const PRECO_COADOR_NOZ := 9620
const GORJETA_COADOR_NOZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_NOZ)
	comprada = true

static func gorjeta_coador_noz() -> int:
	return GORJETA_COADOR_NOZ if comprada else 0
