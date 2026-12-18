class_name BaseDoGarrafaoDoAdego
extends RefCounted

## Fatia 3365: A base de lata do garrafa-o do adego, pratinho que recebe a gota teimosa que escorre.

const PRECO_BASEGARRAFAO := 8944
const GORJETA_BASEGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BASEGARRAFAO)
	comprada = true

static func gorjeta_basegarrafao() -> int:
	return GORJETA_BASEGARRAFAO if comprada else 0
