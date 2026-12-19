class_name CoadorDePapelDoBar
extends RefCounted

## Fatia 3877: Coador de Papel do Bar, O coador de papel do bar filtrava o cha da visita..

const PRECO_COADOR_BAR := 9540
const GORJETA_COADOR_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADOR_BAR)
	comprada = true

static func gorjeta_coador_bar() -> int:
	return GORJETA_COADOR_BAR if comprada else 0
