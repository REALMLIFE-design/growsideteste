class_name RamaDoFigoDaEsquina
extends RefCounted

## Fatia 3394: A rama baixa do figo, onde o pombinho da esquina faz quartel e vigia o movimento da carroca.

const PRECO_RAMAFIGO := 9031
const GORJETA_RAMAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RAMAFIGO)
	comprada = true

static func gorjeta_ramafigo() -> int:
	return GORJETA_RAMAFIGO if comprada else 0
