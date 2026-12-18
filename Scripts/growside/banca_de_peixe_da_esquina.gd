class_name BancaDePeixeDaEsquina
extends RefCounted

## Fatia 2489: A banca de peixe da esquina, montada de madrugada pelo pescador da rua e vazia antes do meio-dia de sexta-feira.

const PRECO_bancpeixe := 6316
const GORJETA_bancpeixe := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bancpeixe)
	comprada = true

static func gorjeta_bancpeixe() -> int:
	return GORJETA_bancpeixe if comprada else 0
