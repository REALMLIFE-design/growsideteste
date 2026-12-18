class_name PedraDoMeioDaEsquina
extends RefCounted

## Fatia 2054: a pedra do meio da esquina marcou a posição do gol com a superfície gasta de sempre e a molecada que respeitou a pedra do meio da esquina e cada visita rendia prata

const PRECO_PEDRAMEIO := 5011
const GORJETA_PEDRAMEIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PEDRAMEIO)
	comprada = true

static func gorjeta_pedrameio() -> int:
	return GORJETA_PEDRAMEIO if comprada else 0
