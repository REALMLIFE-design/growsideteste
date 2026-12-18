class_name VeladorDoPonto
extends RefCounted

## Fatia 2662: o velador do ponto de lampada amarela, ficava aceso de madrugada pra quem voltava tarde da feira

const PRECO_VELADOR := 6835
const GORJETA_VELADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VELADOR)
	comprada = true

static func gorjeta_velador() -> int:
	return GORJETA_VELADOR if comprada else 0
