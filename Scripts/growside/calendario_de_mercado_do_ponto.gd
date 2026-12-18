class_name CalendarioDeMercadoDoPonto
extends RefCounted

## Fatia 2572: O calendario de mercado do ponto, de pagina grande e foto de cachorro, que nunca esta na data certa.

const PRECO_calmercado := 6565
const GORJETA_calmercado := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_calmercado)
	comprada = true

static func gorjeta_calmercado() -> int:
	return GORJETA_calmercado if comprada else 0
