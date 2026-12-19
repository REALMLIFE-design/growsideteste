class_name GuicheDePassagemDoPonto
extends RefCounted

## Fatia 3899: Guiche de Passagem do Ponto, O guiche de passagem do ponto vendia os bilhetes da linha..

const PRECO_PASSAGEM_GUICHE := 9562
const GORJETA_PASSAGEM_GUICHE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PASSAGEM_GUICHE)
	comprada = true

static func gorjeta_passagem_guiche() -> int:
	return GORJETA_PASSAGEM_GUICHE if comprada else 0
