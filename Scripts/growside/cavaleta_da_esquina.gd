class_name CavaletaDaEsquina
extends RefCounted

## Fatia 2569: A cavaleta da esquina, listrada de amarelo, que sai do nada pra obra e nunca mais sai da vida da rua.

const PRECO_cavaleta := 6556
const GORJETA_cavaleta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cavaleta)
	comprada = true

static func gorjeta_cavaleta() -> int:
	return GORJETA_cavaleta if comprada else 0
