class_name GuicheDeVoltasDoPonto
extends RefCounted

## Fatia 3924: Guiche de Voltas do Ponto, O guiche de voltas do ponto organizava as passagens de retorno..

const PRECO_VOLTAS := 9587
const GORJETA_VOLTAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VOLTAS)
	comprada = true

static func gorjeta_voltas() -> int:
	return GORJETA_VOLTAS if comprada else 0
