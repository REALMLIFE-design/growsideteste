class_name GuicheDeRetornoDoPonto
extends RefCounted

## Fatia 3964: Guiche de Retorno do Ponto, O guiche de retorno do ponto organizava as passagens de volta..

const PRECO_GUICHE_RETORNO := 9627
const GORJETA_GUICHE_RETORNO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_RETORNO)
	comprada = true

static func gorjeta_guiche_retorno() -> int:
	return GORJETA_GUICHE_RETORNO if comprada else 0
