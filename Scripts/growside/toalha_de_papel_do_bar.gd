class_name ToalhaDePapelDoBar
extends RefCounted

## Fatia 2358: toalha de papel limpava a mesa na hora e cada visita rendia prata

const PRECO_TOALPAPEL := 5923
const GORJETA_TOALPAPEL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOALPAPEL)
	comprada = true

static func gorjeta_toalpapel() -> int:
	return GORJETA_TOALPAPEL if comprada else 0
