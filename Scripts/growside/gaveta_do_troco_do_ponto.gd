class_name GavetaDoTrocoDoPonto
extends RefCounted

## Fatia 2827: a gaveta do troco do ponto abria no ding da campainha e a visita que ouvia a gaveta do troco abrir sabia que a cobradora chegava com a moeda boa e cada visita rendia prata

const PRECO_GAVETA := 7330
const GORJETA_GAVETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAVETA)
	comprada = true

static func gorjeta_gaveta() -> int:
	return GORJETA_GAVETA if comprada else 0
