class_name BuzinaDeCarroDaEsquina
extends RefCounted

## Fatia 2509: A buzina de carro da esquina, que sauda o dia, reclama do onibus e avisa que o pastel esta saindo.

const PRECO_buzcarro := 6376
const GORJETA_buzcarro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_buzcarro)
	comprada = true

static func gorjeta_buzcarro() -> int:
	return GORJETA_buzcarro if comprada else 0
