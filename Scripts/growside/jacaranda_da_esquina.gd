class_name JacarandaDaEsquina
extends RefCounted

## Fatia 2384: Jacaranda florido na esquina e cada visita rendia prata

const PRECO_jacaranda := 6001
const GORJETA_jacaranda := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_jacaranda)
	comprada = true

static func gorjeta_jacaranda() -> int:
	return GORJETA_jacaranda if comprada else 0
