class_name BrindeDoPonto
extends RefCounted

## Fatia 1767: o brinde do ponto saía de graça na compra da semana e a visita que ganhava o brinde do ponto voltava com a vizinha no outro dia e cada visita rendia prata

const PRECO_brinde := 4150
const GORJETA_brinde := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_brinde)
	comprada = true

static func gorjeta_brinde() -> int:
	return GORJETA_brinde if comprada else 0
