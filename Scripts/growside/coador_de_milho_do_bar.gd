class_name CoadorDeMilhoDoBar
extends RefCounted

## Fatia 4037: Coador de Milho do Bar, O coador de milho do bar preparava a bebida da visita..

const PRECO_MILHO_COADOR := 9700
const GORJETA_MILHO_COADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MILHO_COADOR)
	comprada = true

static func gorjeta_milho_coador() -> int:
	return GORJETA_MILHO_COADOR if comprada else 0
