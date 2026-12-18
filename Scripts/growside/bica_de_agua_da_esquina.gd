class_name BicaDeAguaDaEsquina
extends RefCounted

## Fatia 2554: A bica de agua da esquina, de cano aberto o dia inteiro, onde o guri enche a garrafa e o carro toma banho de radiador.

const PRECO_bicaagua := 6511
const GORJETA_bicaagua := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bicaagua)
	comprada = true

static func gorjeta_bicaagua() -> int:
	return GORJETA_bicaagua if comprada else 0
