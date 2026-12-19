class_name CaixoteDoFrioDaEsquina
extends RefCounted

## Fatia 3449: Caixote do frio, o caixote de frio na esquina guardava a bebida gelada e chamava a roda da tarde.

const PRECO_CAIXOTE := 9112
const GORJETA_CAIXOTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXOTE)
	comprada = true

static func gorjeta_caixote() -> int:
	return GORJETA_CAIXOTE if comprada else 0
