class_name CoadorDeArrozDoBar
extends RefCounted

## Fatia 4007: Coador de Arroz do Bar, O coador de arroz do bar preparava a bebida da visita..

const PRECO_ARROZ_COADOR := 9670
const GORJETA_ARROZ_COADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARROZ_COADOR)
	comprada = true

static func gorjeta_arroz_coador() -> int:
	return GORJETA_ARROZ_COADOR if comprada else 0
