class_name TanqueDeDetergenteDoBar
extends RefCounted

## Fatia 3475: Tanque de detergente, o tanque de detergente no bar limpava o balcao e deixava o balcao brilhando.

const PRECO_DETERGENTE := 9138
const GORJETA_DETERGENTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DETERGENTE)
	comprada = true

static func gorjeta_detergente() -> int:
	return GORJETA_DETERGENTE if comprada else 0
