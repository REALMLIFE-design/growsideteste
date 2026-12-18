class_name BocaDoFornoDaAdega
extends RefCounted

## Fatia 2570: A boca do forno da adega, de tijolo calor, que assa pao de minas e espalha cheiro de manha boa.

const PRECO_bocaforno := 6559
const GORJETA_bocaforno := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bocaforno)
	comprada = true

static func gorjeta_bocaforno() -> int:
	return GORJETA_bocaforno if comprada else 0
