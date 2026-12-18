class_name ChaveiroDoPonto
extends RefCounted

## Fatia 2347: chaveiro do ponto guardava a chave da casa da vó e cada visita rendia prata

const PRECO_CHAVEIRO := 5890
const GORJETA_CHAVEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHAVEIRO)
	comprada = true

static func gorjeta_chaveiro() -> int:
	return GORJETA_CHAVEIRO if comprada else 0
