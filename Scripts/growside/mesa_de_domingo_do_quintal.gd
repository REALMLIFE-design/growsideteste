class_name MesaDeDomingoDoQuintal
extends RefCounted

## Fatia 2521: A mesa de domingo do quintal, estendida com toalha de renda, onde a familia cabe sempre em mais um lugar.

const PRECO_mesdomingo := 6412
const GORJETA_mesdomingo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_mesdomingo)
	comprada = true

static func gorjeta_mesdomingo() -> int:
	return GORJETA_mesdomingo if comprada else 0
