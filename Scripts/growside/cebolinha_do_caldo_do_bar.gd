class_name CebolinhaDoCaldoDoBar
extends RefCounted

## Fatia 3228: cebolinha picada que finaliza o caldo do tio na hora de servir

const PRECO_CEBOLINHACALDO := 8533
const GORJETA_CEBOLINHACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CEBOLINHACALDO)
	comprada = true

static func gorjeta_cebolinhacaldo() -> int:
	return GORJETA_CEBOLINHACALDO if comprada else 0
