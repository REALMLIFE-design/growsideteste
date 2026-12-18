class_name GavetaDeTrocoDoPonto
extends RefCounted

## Fatia 1587: a gaveta de troco do ponto guardava a moeda do dia de feira e a visita que ouvia a gaveta abrir fechava a compra na hora e cada visita rendia prata

const PRECO_gaveta := 3610
const GORJETA_gaveta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gaveta)
	comprada = true

static func gorjeta_gaveta() -> int:
	return GORJETA_gaveta if comprada else 0
