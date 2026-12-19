class_name BaldeDeDetergenteDoBar
extends RefCounted

## Fatia 3484: Balde de detergente, o balde de detergente no bar limpava o balcao e deixava a roda com cheiro de limpo.

const PRECO_DETERGENTE := 9147
const GORJETA_DETERGENTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DETERGENTE)
	comprada = true

static func gorjeta_detergente() -> int:
	return GORJETA_DETERGENTE if comprada else 0
