class_name PapagaioDaEsquina
extends RefCounted

## Fatia 1779: o papagaio da esquina repetia o recado da janela pro quarteirão e a visita que ouvia o papagaio da esquina ria e ficava mais tempo na rua e cada visita rendia prata

const PRECO_papagaio := 4186
const GORJETA_papagaio := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_papagaio)
	comprada = true

static func gorjeta_papagaio() -> int:
	return GORJETA_papagaio if comprada else 0
