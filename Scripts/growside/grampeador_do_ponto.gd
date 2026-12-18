class_name GrampeadorDoPonto
extends RefCounted

## Fatia 2392: Grampeador velho na gaveta do ponto e cada visita rendia prata

const PRECO_grampeador := 6025
const GORJETA_grampeador := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_grampeador)
	comprada = true

static func gorjeta_grampeador() -> int:
	return GORJETA_grampeador if comprada else 0
