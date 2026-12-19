class_name PrensaDeFrutaDoPonto
extends RefCounted

## Fatia 2307: prensa de fruta que espremia o suco do dia e cada visita rendia prata

const PRECO_PRENSAFRUTA := 5770
const GORJETA_PRENSAFRUTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRENSAFRUTA)
	comprada = true

static func gorjeta_prensafruta() -> int:
	return GORJETA_PRENSAFRUTA if comprada else 0
