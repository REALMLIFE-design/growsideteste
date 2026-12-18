class_name PesinhoDaFilaDaEsquina
extends RefCounted

## Fatia 2819: o pesinho da fila da esquina guardava o lugar do amigo que foi buscar o pão e a visita que guardava o pesinho da fila devolvia o lugar com o causo do dia e cada visita rendia prata

const PRECO_PESINHO := 7306
const GORJETA_PESINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PESINHO)
	comprada = true

static func gorjeta_pesinho() -> int:
	return GORJETA_PESINHO if comprada else 0
