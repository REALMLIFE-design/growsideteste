class_name EscorredorDoBar
extends RefCounted

## Fatia 2668: o escorredor do bar de lata furadinha, deitado no balcao a secar os copos do fim de expediente

const PRECO_ESCORREDOR := 6853
const GORJETA_ESCORREDOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESCORREDOR)
	comprada = true

static func gorjeta_escorredor() -> int:
	return GORJETA_ESCORREDOR if comprada else 0
