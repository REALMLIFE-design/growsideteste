class_name JogoDeVelhaDoBar
extends RefCounted

## Fatia 2553: O jogo de velha do bar, riscado na tampo de madeira, que ja decidiu mais parada de truco que baralho nenhum.

const PRECO_jvelha := 6508
const GORJETA_jvelha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_jvelha)
	comprada = true

static func gorjeta_jvelha() -> int:
	return GORJETA_jvelha if comprada else 0
