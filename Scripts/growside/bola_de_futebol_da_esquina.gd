class_name BolaDeFutebolDaEsquina
extends RefCounted

## Fatia 2029: a bola de futebol da esquina rodou na partida da tarde com os gomos remendados de sempre e a molecada que disputou a bola de futebol da esquina e cada visita rendia prata

const PRECO_BOLAFUTEBOL := 4936
const GORJETA_BOLAFUTEBOL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOLAFUTEBOL)
	comprada = true

static func gorjeta_bolafutebol() -> int:
	return GORJETA_BOLAFUTEBOL if comprada else 0
