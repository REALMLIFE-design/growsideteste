class_name CoadorDeFrutasDoBar
extends RefCounted

## Fatia 3907: Coador de Frutas do Bar, O coador de frutas do bar preparava sucos para a visita..

const PRECO_FRUTAS_BAR := 9570
const GORJETA_FRUTAS_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FRUTAS_BAR)
	comprada = true

static func gorjeta_frutas_bar() -> int:
	return GORJETA_FRUTAS_BAR if comprada else 0
