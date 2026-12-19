class_name GuicheDePassagensDoPonto
extends RefCounted

## Fatia 3859: Guiche de Passagens do Ponto, O guiche de passagens do ponto vendia as saidas da linha..

const PRECO_PASSAGENS := 9522
const GORJETA_PASSAGENS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PASSAGENS)
	comprada = true

static func gorjeta_passagens() -> int:
	return GORJETA_PASSAGENS if comprada else 0
