class_name DecanterDoAdega
extends RefCounted

## Fatia 3651: Decanter da Adega, O decanter da adega arejava o vinho especial antes de servir a visita..

const PRECO_DECANTER := 9314
const GORJETA_DECANTER := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DECANTER)
	comprada = true

static func gorjeta_decanter() -> int:
	return GORJETA_DECANTER if comprada else 0
