class_name CoadorDeGengibreDoBar
extends RefCounted

## Fatia 3937: Coador de Gengibre do Bar, O coador de gengibre do bar preparava a bebida da visita..

const PRECO_COADOR_GENGIBRE := 9600
const GORJETA_COADOR_GENGIBRE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_GENGIBRE)
	comprada = true

static func gorjeta_coador_gengibre() -> int:
	return GORJETA_COADOR_GENGIBRE if comprada else 0
