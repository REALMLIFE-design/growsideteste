class_name TanqueDeEnsaboarDoQuintal
extends RefCounted

## Fatia 3455: Tanque de ensaboar, o tanque de ensaboar no quintal lavava a roupa da casa e molhava a varada.

const PRECO_ENSABOAR := 9118
const GORJETA_ENSABOAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ENSABOAR)
	comprada = true

static func gorjeta_ensaboar() -> int:
	return GORJETA_ENSABOAR if comprada else 0
