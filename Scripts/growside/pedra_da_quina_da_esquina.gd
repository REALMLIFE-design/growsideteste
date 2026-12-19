class_name PedraDaQuinaDaEsquina
extends RefCounted

## Fatia 2479: A pedra da quina da esquina, polida de tanto sentar, que marca o lugar de cada um e ninguem ocupa do outro.

const PRECO_pedquina := 6286
const GORJETA_pedquina := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pedquina)
	comprada = true

static func gorjeta_pedquina() -> int:
	return GORJETA_pedquina if comprada else 0
