class_name MaquinaDeCafeDoPonto
extends RefCounted

## Fatia 2657: a maquina de cafe do ponto de alavanca emperrada, cafe coado que sustentava a madrugada da vila

const PRECO_MAQCAFE := 6820
const GORJETA_MAQCAFE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MAQCAFE)
	comprada = true

static func gorjeta_maqcafe() -> int:
	return GORJETA_MAQCAFE if comprada else 0
