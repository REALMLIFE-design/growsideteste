class_name GuicheDePassageirosDoPonto
extends RefCounted

## Fatia 3919: Guiche de Passageiros do Ponto, O guiche de passageiros do ponto orientava a fila da linha..

const PRECO_PASSAGEIROS := 9582
const GORJETA_PASSAGEIROS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PASSAGEIROS)
	comprada = true

static func gorjeta_passageiros() -> int:
	return GORJETA_PASSAGEIROS if comprada else 0
