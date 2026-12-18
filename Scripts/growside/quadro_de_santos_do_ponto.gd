class_name QuadroDeSantosDoPonto
extends RefCounted

## Fatia 2452: O quadro de santos na parede do ponto, que todo cliente de primeira viagem olha, pergunta e acaba saindo com promessa feita.

const PRECO_quadsantos := 6205
const GORJETA_quadsantos := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_quadsantos)
	comprada = true

static func gorjeta_quadsantos() -> int:
	return GORJETA_quadsantos if comprada else 0
