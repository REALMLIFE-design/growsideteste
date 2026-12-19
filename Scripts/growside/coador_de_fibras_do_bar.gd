class_name CoadorDeFibrasDoBar
extends RefCounted

## Fatia 3987: Coador de Fibras do Bar, O coador de fibras do bar preparava a bebida da visita..

const PRECO_COADOR_FIBRAS := 9650
const GORJETA_COADOR_FIBRAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_FIBRAS)
	comprada = true

static func gorjeta_coador_fibras() -> int:
	return GORJETA_COADOR_FIBRAS if comprada else 0
