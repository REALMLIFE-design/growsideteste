class_name JornalDoPonto
extends RefCounted

## Fatia 1732: o jornal do ponto abria a conversa da fila na banca da entrada e a visita que folheava o jornal do ponto chegava sabendo o preço do café e cada visita rendia prata

const PRECO_jornal := 4045
const GORJETA_jornal := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_jornal)
	comprada = true

static func gorjeta_jornal() -> int:
	return GORJETA_jornal if comprada else 0
