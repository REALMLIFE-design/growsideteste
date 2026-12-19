class_name CadernetaDeDividaDoPonto
extends RefCounted

## Fatia 3439: Caderneta de divida, a caderneta de divida no ponto anotava o fiado da vila e lembara de cobrar no fim do mes.

const PRECO_DIVIDA := 9102
const GORJETA_DIVIDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DIVIDA)
	comprada = true

static func gorjeta_divida() -> int:
	return GORJETA_DIVIDA if comprada else 0
