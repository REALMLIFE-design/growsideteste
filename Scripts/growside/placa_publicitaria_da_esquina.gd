class_name PlacaPublicitariaDaEsquina
extends RefCounted

## Fatia 2464: A placa publicitaria da esquina, repintada por cada candidato da regiao e que no fim vira mural de aviso da comunidade.

const PRECO_placapub := 6241
const GORJETA_placapub := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_placapub)
	comprada = true

static func gorjeta_placapub() -> int:
	return GORJETA_placapub if comprada else 0
