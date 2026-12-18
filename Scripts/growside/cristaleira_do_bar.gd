class_name CristaleiraDoBar
extends RefCounted

## Fatia 2268: cristaleira do bar que brilhava no fundo e cada visita rendia prata

const PRECO_CRISTAL := 5653
const GORJETA_CRISTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CRISTAL)
	comprada = true

static func gorjeta_cristal() -> int:
	return GORJETA_CRISTAL if comprada else 0
