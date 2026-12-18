class_name VasoDeBarroDoQuintal
extends RefCounted

## Fatia 2101: o vaso de barro do quintal criou a muda da horta com a borda lascada de sempre e a visita que molhou o vaso de barro do quintal e cada visita rendia prata

const PRECO_VASOBARRO := 5152
const GORJETA_VASOBARRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VASOBARRO)
	comprada = true

static func gorjeta_vasobarro() -> int:
	return GORJETA_VASOBARRO if comprada else 0
