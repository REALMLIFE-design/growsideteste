class_name CigarreiraDeLataDoPonto
extends RefCounted

## Fatia 2557: A cigarreira de lata do ponto, de desenho gasto, que abre com estalo e fecha o papo de quem fala demais.

const PRECO_ciglata := 6520
const GORJETA_ciglata := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ciglata)
	comprada = true

static func gorjeta_ciglata() -> int:
	return GORJETA_ciglata if comprada else 0
