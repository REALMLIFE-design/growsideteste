class_name CestinhaDoFigoDaEsquina
extends RefCounted

## Fatia 3229: cestinha de palha que vende o figo por dose pequena

const PRECO_CESTINHAFIGO := 8536
const GORJETA_CESTINHAFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTINHAFIGO)
	comprada = true

static func gorjeta_cestinhafigo() -> int:
	return GORJETA_CESTINHAFIGO if comprada else 0
