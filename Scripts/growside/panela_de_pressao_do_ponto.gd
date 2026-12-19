class_name PanelaDePressaoDoPonto
extends RefCounted

## Fatia 3445: Panela de pressao, a panela de pressao no ponto cozinhava o feijao rapido e cheirava almoco de domingo.

const PRECO_PRESSAO := 9108
const GORJETA_PRESSAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRESSAO)
	comprada = true

static func gorjeta_pressao() -> int:
	return GORJETA_PRESSAO if comprada else 0
