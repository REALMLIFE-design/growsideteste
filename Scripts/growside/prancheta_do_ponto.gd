class_name PranchetaDoPonto
extends RefCounted

## Fatia 2197: a prancheta do ponto anotava a encomenda no bloco de sempre e cada visita rendia prata

const PRECO_PRANCHETA := 5440
const GORJETA_PRANCHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRANCHETA)
	comprada = true

static func gorjeta_prancheta() -> int:
	return GORJETA_PRANCHETA if comprada else 0
