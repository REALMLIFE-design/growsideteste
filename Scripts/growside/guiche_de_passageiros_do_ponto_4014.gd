class_name GuicheDePassageirosDoPontoLote4014
extends RefCounted

## Fatia 4014: Guiche de Passageiros do Ponto, O guiche de passageiros do ponto organizava as passagens da linha..

const PRECO_GUICHE_PASSAGEIROS := 9677
const GORJETA_GUICHE_PASSAGEIROS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_PASSAGEIROS)
	comprada = true

static func gorjeta_guiche_passageiros() -> int:
	return GORJETA_GUICHE_PASSAGEIROS if comprada else 0
