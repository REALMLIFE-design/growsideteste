class_name CovaDoMamaoDoQuintal
extends RefCounted

## Fatia 3401: A cova do mamoeiro no quintal, de crescer rapido, que dá mamão papa pro café da manhã da vila.

const PRECO_COVAMAMAO := 9052
const GORJETA_COVAMAMAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAMAMAO)
	comprada = true

static func gorjeta_covamamao() -> int:
	return GORJETA_COVAMAMAO if comprada else 0
