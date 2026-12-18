class_name TesouraDePodarDoQuintal
extends RefCounted

## Fatia 2551: A tesoura de podar do quintal, emprestada de vizinho a mais de dez anos, que poda roseira e resolve briga.

const PRECO_tesoura := 6502
const GORJETA_tesoura := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tesoura)
	comprada = true

static func gorjeta_tesoura() -> int:
	return GORJETA_tesoura if comprada else 0
