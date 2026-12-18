class_name ToneleDaAdega
extends RefCounted

## Fatia 2705: o tonele de carvalho na adega guardava o vinho da casa e a visita que provava a garrafa do tonele ficava para a historinha e cada visita rendia prata

const PRECO_TONELE := 6964
const GORJETA_TONELE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TONELE)
	comprada = true

static func gorjeta_tonele() -> int:
	return GORJETA_TONELE if comprada else 0
