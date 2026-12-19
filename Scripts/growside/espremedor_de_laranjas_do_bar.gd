class_name EspremedorDeLaranjasDoBar
extends RefCounted

## Fatia 3867: Espremedor de Laranjas do Bar, O espremedor de laranjas do bar espremia suco para a visita..

const PRECO_LARANJAS_BAR := 9530
const GORJETA_LARANJAS_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LARANJAS_BAR)
	comprada = true

static func gorjeta_laranjas_bar() -> int:
	return GORJETA_LARANJAS_BAR if comprada else 0
