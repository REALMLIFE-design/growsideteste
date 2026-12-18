class_name ToalhinhaDoFigoDaEsquina
extends RefCounted

## Fatia 3244: toalhinha xadrez que forra a bandeja do figo de sábado

const PRECO_TOALHINHAFIGO := 8581
const GORJETA_TOALHINHAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOALHINHAFIGO)
	comprada = true

static func gorjeta_toalinhafigo() -> int:
	return GORJETA_TOALHINHAFIGO if comprada else 0
