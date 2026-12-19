class_name LousaDePrecosDoBar
extends RefCounted

## Fatia 3628: Lousa de Precos do Bar, A lousa de precos do bar anotava as promocoes do dia com giz colorido..

const PRECO_LOUSA := 9291
const GORJETA_LOUSA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LOUSA)
	comprada = true

static func gorjeta_lousa() -> int:
	return GORJETA_LOUSA if comprada else 0
