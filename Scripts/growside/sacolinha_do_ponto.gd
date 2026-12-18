class_name SacolinhaDoPonto
extends RefCounted

## Fatia 1672: a sacolinha do ponto carregava o troco do dia até o cofre do caixa e a visita que esperava a sacolinha do ponto conferia o recado na nota e cada visita rendia prata

const PRECO_sacolinha := 3865
const GORJETA_sacolinha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sacolinha)
	comprada = true

static func gorjeta_sacolinha() -> int:
	return GORJETA_sacolinha if comprada else 0
