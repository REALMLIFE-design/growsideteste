class_name EixoDeBarrilDaAdega
extends RefCounted

## Fatia 2685: o eixo de barril da adega que virou atrio da porta, aro de ferro que segurava o tonel deitado

const PRECO_EIXOBARRIL := 6904
const GORJETA_EIXOBARRIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_EIXOBARRIL)
	comprada = true

static func gorjeta_eixobarril() -> int:
	return GORJETA_EIXOBARRIL if comprada else 0
