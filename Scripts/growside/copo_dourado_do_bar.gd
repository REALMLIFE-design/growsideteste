class_name CopoDouradoDoBar
extends RefCounted

## Fatia 2563: O copo dourado do bar, de borda gasta, que brilha na luz do balcao e so desce pra cliente de casa.

const PRECO_copouro := 6538
const GORJETA_copouro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_copouro)
	comprada = true

static func gorjeta_copouro() -> int:
	return GORJETA_copouro if comprada else 0
