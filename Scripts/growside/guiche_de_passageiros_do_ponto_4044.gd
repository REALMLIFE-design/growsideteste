class_name GuicheDePassageirosDoPontoLote4044
extends RefCounted

## Fatia 4044: Guiche de Passageiros do Ponto, O guiche de passageiros do ponto organizava as passagens da linha..

const PRECO_GUICHE_PASSAGEIROS_4044 := 9707
const GORJETA_GUICHE_PASSAGEIROS_4044 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_PASSAGEIROS_4044)
	comprada = true

static func gorjeta_guiche_passageiros_4044() -> int:
	return GORJETA_GUICHE_PASSAGEIROS_4044 if comprada else 0
