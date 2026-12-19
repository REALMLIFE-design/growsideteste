class_name CavaDoBolaDaEsquina
extends RefCounted

## Fatia 2059: a cava do bola da esquina engoliu o chute forte da partida com a terra batida de sempre e a molecada que cobrou a falta na cava do bola da esquina e cada visita rendia prata

const PRECO_CAVABOLA := 5026
const GORJETA_CAVABOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAVABOLA)
	comprada = true

static func gorjeta_cavabola() -> int:
	return GORJETA_CAVABOLA if comprada else 0
