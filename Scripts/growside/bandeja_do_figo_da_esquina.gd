class_name BandejaDoFigoDaEsquina
extends RefCounted

## Fatia 3209: bandeja prateada onde o figo fica em fileira de vitrine

const PRECO_BANDEJAFIGO := 8476
const GORJETA_BANDEJAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEJAFIGO)
	comprada = true

static func gorjeta_bandejafigo() -> int:
	return GORJETA_BANDEJAFIGO if comprada else 0
