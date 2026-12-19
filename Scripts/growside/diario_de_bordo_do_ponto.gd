class_name DiarioDeBordoDoPonto
extends RefCounted

## Fatia 3470: Diario de bordo, o diario de bordo no ponto anotava amovimento da vila e guardava a memoria do ponto.

const PRECO_BORDO := 9133
const GORJETA_BORDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BORDO)
	comprada = true

static func gorjeta_bordo() -> int:
	return GORJETA_BORDO if comprada else 0
