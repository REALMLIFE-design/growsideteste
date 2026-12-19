class_name AroDaGuichetaDoPonto
extends RefCounted

## Fatia 3332: O aro de borracha em volta da guicheta, vedando a janelinha contra o po da estrada.

const PRECO_AROGUICHETA := 8845
const GORJETA_AROGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AROGUICHETA)
	comprada = true

static func gorjeta_aroguicheta() -> int:
	return GORJETA_AROGUICHETA if comprada else 0
