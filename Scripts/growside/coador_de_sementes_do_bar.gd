class_name CoadorDeSementesDoBar
extends RefCounted

## Fatia 3977: Coador de Sementes do Bar, O coador de sementes do bar preparava a bebida da visita..

const PRECO_COADOR_SEMENTES := 9640
const GORJETA_COADOR_SEMENTES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_SEMENTES)
	comprada = true

static func gorjeta_coador_sementes() -> int:
	return GORJETA_COADOR_SEMENTES if comprada else 0
