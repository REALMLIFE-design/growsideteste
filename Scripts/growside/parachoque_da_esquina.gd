class_name ParachoqueDaEsquina
extends RefCounted

## Fatia 2514: O parachoque abandonado da esquina, que virou banco de esperar onibus e mesa de jogo de carta do fim de tarde.

const PRECO_parachoque := 6391
const GORJETA_parachoque := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_parachoque)
	comprada = true

static func gorjeta_parachoque() -> int:
	return GORJETA_parachoque if comprada else 0
