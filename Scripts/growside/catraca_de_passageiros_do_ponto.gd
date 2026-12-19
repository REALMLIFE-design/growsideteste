class_name CatracaDePassageirosDoPonto
extends RefCounted

## Fatia 4009: Catraca de Passageiros do Ponto, A catraca de passageiros do ponto organizava a fila da linha..

const PRECO_CATRACA_PASSAGEIROS := 9672
const GORJETA_CATRACA_PASSAGEIROS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CATRACA_PASSAGEIROS)
	comprada = true

static func gorjeta_catraca_passageiros() -> int:
	return GORJETA_CATRACA_PASSAGEIROS if comprada else 0
