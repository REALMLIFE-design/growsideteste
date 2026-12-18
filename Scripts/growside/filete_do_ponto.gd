class_name FileteDoPonto
extends RefCounted

## Fatia 1847: o filete do ponto emoldurava a foto da família atrás do balcão e a visita que elogiava o filete do ponto ouvia a história inteira da foto e cada visita rendia prata

const PRECO_filete := 4390
const GORJETA_filete := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_filete)
	comprada = true

static func gorjeta_filete() -> int:
	return GORJETA_filete if comprada else 0
