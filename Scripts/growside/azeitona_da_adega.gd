class_name AzeitonaDaAdega
extends RefCounted

## Fatia 1775: a azeitona da adega chegava no potinho junto da dose e o fregues que beliscava a azeitona da adega alongava a conversa no balcão e cada visita rendia prata

const PRECO_azeitona := 4174
const GORJETA_azeitona := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_azeitona)
	comprada = true

static func gorjeta_azeitona() -> int:
	return GORJETA_azeitona if comprada else 0
