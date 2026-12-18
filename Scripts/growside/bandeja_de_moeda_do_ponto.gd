class_name BandejaDeMoedaDoPonto
extends RefCounted

## Fatia 2482: A bandeja de moeda do ponto, onde o troco brilha ao sol da porta e o cliente escolhe a moeda que quer de volta.

const PRECO_bandmoeda := 6295
const GORJETA_bandmoeda := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bandmoeda)
	comprada = true

static func gorjeta_bandmoeda() -> int:
	return GORJETA_bandmoeda if comprada else 0
