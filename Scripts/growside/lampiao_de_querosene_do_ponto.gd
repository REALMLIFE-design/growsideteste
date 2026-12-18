class_name LampiaoDeQueroseneDoPonto
extends RefCounted

## Fatia 2457: O lampiao de querosene que o avo do Nino acendia no ponto, guardado como heranca e aceso so quando a luz cai na rua toda.

const PRECO_lampqer := 6220
const GORJETA_lampqer := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_lampqer)
	comprada = true

static func gorjeta_lampqer() -> int:
	return GORJETA_lampqer if comprada else 0
