class_name GirassolDaEsquina
extends RefCounted

## Fatia 1564: o girassol plantado na esquina virava o rosto pro sol da manhã e a visita que parava pra ver o girassol começava o dia com a foto da flor e cada visita rendia prata

const PRECO_girassol := 3541
const GORJETA_girassol := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_girassol)
	comprada = true

static func gorjeta_girassol() -> int:
	return GORJETA_girassol if comprada else 0
