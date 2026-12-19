class_name BaldeDeAguaDoBar
extends RefCounted

## Fatia 3496: Balde de agua, o balde de agua no bar enchia o copo d'agua da roda e refrescava a conversa.

const PRECO_AGUABAR := 9159
const GORJETA_AGUABAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AGUABAR)
	comprada = true

static func gorjeta_aguabar() -> int:
	return GORJETA_AGUABAR if comprada else 0
