class_name CestoDoGarrafaoDoAdego
extends RefCounted

## Fatia 3375: O cesto de palha que carrega o garrafa-o do adego, alca firme pro garcom atravessar o salao.

const PRECO_CESTOGARRAFAO := 8974
const GORJETA_CESTOGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTOGARRAFAO)
	comprada = true

static func gorjeta_cestogarrafao() -> int:
	return GORJETA_CESTOGARRAFAO if comprada else 0
