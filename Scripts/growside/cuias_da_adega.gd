class_name CuiasDaAdega
extends RefCounted

## Fatia 2595: cuias enfileiradas servindo caldinho na adega

const PRECO_CUIAS := 6634
const GORJETA_CUIAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUIAS)
	comprada = true

static func gorjeta_cuias() -> int:
	return GORJETA_CUIAS if comprada else 0
