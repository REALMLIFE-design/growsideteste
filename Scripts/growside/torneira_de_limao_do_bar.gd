class_name TorneiraDeLimaoDoBar
extends RefCounted

## Fatia 3857: Torneira de Limao do Bar, A torneira de limao do bar preparava suco para a visita..

const PRECO_LIMAO_BAR := 9520
const GORJETA_LIMAO_BAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMAO_BAR)
	comprada = true

static func gorjeta_limao_bar() -> int:
	return GORJETA_LIMAO_BAR if comprada else 0
